-- 🗄️ **Phase 5: Reports Table - AutoWriter Analytics & Reporting System**
-- This table manages analytics reports, scheduled reports, and export functionality

-- ========================================
-- TABLE CREATION
-- ========================================

-- Drop existing table and dependencies
DROP TABLE IF EXISTS reports CASCADE;

-- Create the reports table
CREATE TABLE reports (
    -- Primary identification
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    
    -- Report metadata
    report_name VARCHAR(255) NOT NULL,
    report_type VARCHAR(100) NOT NULL CHECK (report_type IN ('analytics', 'usage', 'billing', 'content', 'performance', 'custom')),
    report_category VARCHAR(100) NOT NULL,
    description TEXT,
    
    -- User and ownership
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
    created_by UUID REFERENCES auth.users(id) ON DELETE CASCADE,
    
    -- Report configuration
    report_config JSONB NOT NULL DEFAULT '{}',
    filters JSONB DEFAULT '{}',
    date_range JSONB DEFAULT '{}',
    export_format VARCHAR(50) DEFAULT 'pdf' CHECK (export_format IN ('pdf', 'csv', 'excel', 'json', 'html')),
    
    -- Scheduling and automation
    is_scheduled BOOLEAN DEFAULT false,
    schedule_frequency VARCHAR(50) CHECK (schedule_frequency IN ('daily', 'weekly', 'monthly', 'quarterly', 'yearly')),
    schedule_config JSONB DEFAULT '{}',
    next_run_at TIMESTAMP WITH TIME ZONE,
    last_run_at TIMESTAMP WITH TIME ZONE,
    
    -- Report generation
    generation_status VARCHAR(50) DEFAULT 'pending' CHECK (generation_status IN ('pending', 'generating', 'completed', 'failed', 'cancelled')),
    generation_started_at TIMESTAMP WITH TIME ZONE,
    generation_completed_at TIMESTAMP WITH TIME ZONE,
    generation_duration_ms INTEGER,
    
    -- Report content and storage
    report_data JSONB DEFAULT '{}',
    report_summary TEXT,
    file_path VARCHAR(500),
    file_size_bytes BIGINT,
    download_count INTEGER DEFAULT 0,
    
    -- Sharing and permissions
    is_public BOOLEAN DEFAULT false,
    shared_with UUID[] DEFAULT '{}',
    access_level VARCHAR(50) DEFAULT 'private' CHECK (access_level IN ('private', 'shared', 'public', 'admin')),
    
    -- Report quality and validation
    data_freshness_hours INTEGER DEFAULT 24,
    last_data_update TIMESTAMP WITH TIME ZONE,
    data_source VARCHAR(255),
    validation_status VARCHAR(50) DEFAULT 'pending' CHECK (validation_status IN ('pending', 'validated', 'failed', 'outdated')),
    
    -- Performance metrics
    generation_time_ms INTEGER,
    data_points_count INTEGER,
    chart_count INTEGER,
    table_count INTEGER,
    
    -- Timestamps
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    
    -- Constraints
    CONSTRAINT reports_name_user_unique UNIQUE (report_name, user_id),
    CONSTRAINT reports_schedule_check CHECK (
        (is_scheduled = false) OR 
        (is_scheduled = true AND schedule_frequency IS NOT NULL AND next_run_at IS NOT NULL)
    ),
    CONSTRAINT reports_generation_check CHECK (
        (generation_status = 'pending') OR
        (generation_status IN ('generating', 'completed', 'failed', 'cancelled') AND generation_started_at IS NOT NULL)
    )
);

-- ========================================
-- INDEXES FOR PERFORMANCE
-- ========================================

-- Primary lookup indexes
CREATE INDEX idx_reports_user_id ON reports(user_id);
CREATE INDEX idx_reports_created_by ON reports(created_by);
CREATE INDEX idx_reports_type_category ON reports(report_type, report_category);
CREATE INDEX idx_reports_status ON reports(generation_status);

-- Scheduling and automation indexes
CREATE INDEX idx_reports_scheduled ON reports(is_scheduled, next_run_at) WHERE is_scheduled = true;
CREATE INDEX idx_reports_schedule_frequency ON reports(schedule_frequency, next_run_at);
CREATE INDEX idx_reports_last_run ON reports(last_run_at);

-- Search and filtering indexes
CREATE INDEX idx_reports_name_search ON reports USING GIN(to_tsvector('english', report_name));
CREATE INDEX idx_reports_description_search ON reports USING GIN(to_tsvector('english', description));
CREATE INDEX idx_reports_config_search ON reports USING GIN(report_config);
CREATE INDEX idx_reports_filters_search ON reports USING GIN(filters);

-- Performance and analytics indexes
CREATE INDEX idx_reports_created_at ON reports(created_at);
CREATE INDEX idx_reports_updated_at ON reports(updated_at);
CREATE INDEX idx_reports_generation_time ON reports(generation_time_ms);
CREATE INDEX idx_reports_data_freshness ON reports(data_freshness_hours, last_data_update);

-- Sharing and access indexes
CREATE INDEX idx_reports_access_level ON reports(access_level);
CREATE INDEX idx_reports_shared_with ON reports USING GIN(shared_with);
CREATE INDEX idx_reports_public ON reports(is_public) WHERE is_public = true;

-- Composite indexes for common queries
CREATE INDEX idx_reports_user_type_status ON reports(user_id, report_type, generation_status);
CREATE INDEX idx_reports_user_category_status ON reports(user_id, report_category, generation_status);
CREATE INDEX idx_reports_scheduled_status ON reports(is_scheduled, generation_status, next_run_at);

-- ========================================
-- ROW LEVEL SECURITY (RLS)
-- ========================================

-- Enable RLS
ALTER TABLE reports ENABLE ROW LEVEL SECURITY;

-- Policy 1: Users can view their own reports
CREATE POLICY "Users can view own reports" ON reports
    FOR SELECT USING (
        auth.uid() = user_id OR 
        auth.uid() = created_by OR
        auth.uid() = ANY(shared_with) OR
        is_public = true OR
        (SELECT email FROM auth.users WHERE id = auth.uid()) = 'anlouis4@gmail.com'
    );

-- Policy 2: Users can create reports
CREATE POLICY "Users can create reports" ON reports
    FOR INSERT WITH CHECK (
        auth.uid() = user_id OR
        (SELECT email FROM auth.users WHERE id = auth.uid()) = 'anlouis4@gmail.com'
    );

-- Policy 3: Users can update their own reports
CREATE POLICY "Users can update own reports" ON reports
    FOR UPDATE USING (
        auth.uid() = user_id OR 
        auth.uid() = created_by OR
        (SELECT email FROM auth.users WHERE id = auth.uid()) = 'anlouis4@gmail.com'
    );

-- Policy 4: Users can delete their own reports
CREATE POLICY "Users can delete own reports" ON reports
    FOR DELETE USING (
        auth.uid() = user_id OR 
        auth.uid() = created_by OR
        (SELECT email FROM auth.users WHERE id = auth.uid()) = 'anlouis4@gmail.com'
    );

-- ========================================
-- TRIGGER FUNCTIONS
-- ========================================

-- Function to update updated_at timestamp
CREATE OR REPLACE FUNCTION update_reports_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Function to calculate generation duration
CREATE OR REPLACE FUNCTION calculate_report_generation_duration()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.generation_status = 'completed' AND NEW.generation_started_at IS NOT NULL THEN
        NEW.generation_duration_ms = EXTRACT(EPOCH FROM (NEW.generation_completed_at - NEW.generation_started_at)) * 1000;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Function to validate report schedule
CREATE OR REPLACE FUNCTION validate_report_schedule()
RETURNS TRIGGER AS $$
BEGIN
    -- If scheduling is enabled, ensure required fields are set
    IF NEW.is_scheduled = true THEN
        IF NEW.schedule_frequency IS NULL THEN
            RAISE EXCEPTION 'Schedule frequency is required when scheduling is enabled';
        END IF;
        IF NEW.next_run_at IS NULL THEN
            RAISE EXCEPTION 'Next run time is required when scheduling is enabled';
        END IF;
    END IF;
    
    -- If scheduling is disabled, clear schedule-related fields
    IF NEW.is_scheduled = false THEN
        NEW.schedule_frequency = NULL;
        NEW.schedule_config = NULL;
        NEW.next_run_at = NULL;
    END IF;
    
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Function to increment download count
CREATE OR REPLACE FUNCTION increment_report_download_count()
RETURNS TRIGGER AS $$
BEGIN
    IF TG_OP = 'UPDATE' AND OLD.download_count IS DISTINCT FROM NEW.download_count THEN
        NEW.download_count = COALESCE(OLD.download_count, 0) + 1;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- ========================================
-- TRIGGERS
-- ========================================

-- Trigger for updated_at
CREATE TRIGGER trigger_reports_updated_at
    BEFORE UPDATE ON reports
    FOR EACH ROW
    EXECUTE FUNCTION update_reports_updated_at();

-- Trigger for generation duration calculation
CREATE TRIGGER trigger_reports_generation_duration
    BEFORE UPDATE ON reports
    FOR EACH ROW
    EXECUTE FUNCTION calculate_report_generation_duration();

-- Trigger for schedule validation
CREATE TRIGGER trigger_reports_schedule_validation
    BEFORE INSERT OR UPDATE ON reports
    FOR EACH ROW
    EXECUTE FUNCTION validate_report_schedule();

-- Trigger for download count
CREATE TRIGGER trigger_reports_download_count
    BEFORE UPDATE ON reports
    FOR EACH ROW
    EXECUTE FUNCTION increment_report_download_count();

-- ========================================
-- HELPER FUNCTIONS
-- ========================================

-- Function to get next scheduled run time
CREATE OR REPLACE FUNCTION get_next_report_run_time(
    p_frequency VARCHAR(50),
    p_last_run TIMESTAMP WITH TIME ZONE DEFAULT NULL
)
RETURNS TIMESTAMP WITH TIME ZONE AS $$
DECLARE
    next_run TIMESTAMP WITH TIME ZONE;
    base_time TIMESTAMP WITH TIME ZONE;
BEGIN
    -- Use current time if no last run
    base_time := COALESCE(p_last_run, NOW());
    
    CASE p_frequency
        WHEN 'daily' THEN
            next_run := base_time + INTERVAL '1 day';
        WHEN 'weekly' THEN
            next_run := base_time + INTERVAL '1 week';
        WHEN 'monthly' THEN
            next_run := base_time + INTERVAL '1 month';
        WHEN 'quarterly' THEN
            next_run := base_time + INTERVAL '3 months';
        WHEN 'yearly' THEN
            next_run := base_time + INTERVAL '1 year';
        ELSE
            RAISE EXCEPTION 'Invalid frequency: %', p_frequency;
    END CASE;
    
    RETURN next_run;
END;
$$ LANGUAGE plpgsql;

-- Function to get reports due for generation
CREATE OR REPLACE FUNCTION get_reports_due_for_generation()
RETURNS TABLE (
    report_id UUID,
    report_name VARCHAR(255),
    user_id UUID,
    schedule_frequency VARCHAR(50),
    next_run_at TIMESTAMP WITH TIME ZONE
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        r.id,
        r.report_name,
        r.user_id,
        r.schedule_frequency,
        r.next_run_at
    FROM reports r
    WHERE r.is_scheduled = true
    AND r.generation_status IN ('completed', 'failed', 'cancelled')
    AND r.next_run_at <= NOW()
    ORDER BY r.next_run_at ASC;
END;
$$ LANGUAGE plpgsql;

-- Function to get report statistics
CREATE OR REPLACE FUNCTION get_report_statistics(p_user_id UUID DEFAULT NULL)
RETURNS TABLE (
    total_reports BIGINT,
    scheduled_reports BIGINT,
    completed_reports BIGINT,
    failed_reports BIGINT,
    avg_generation_time_ms NUMERIC,
    total_downloads BIGINT
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        COUNT(*) as total_reports,
        COUNT(*) FILTER (WHERE is_scheduled = true) as scheduled_reports,
        COUNT(*) FILTER (WHERE generation_status = 'completed') as completed_reports,
        COUNT(*) FILTER (WHERE generation_status = 'failed') as failed_reports,
        AVG(generation_duration_ms) as avg_generation_time_ms,
        COALESCE(SUM(download_count), 0) as total_downloads
    FROM reports
    WHERE (p_user_id IS NULL OR user_id = p_user_id);
END;
$$ LANGUAGE plpgsql;

-- ========================================
-- SAMPLE DATA
-- ========================================

-- Insert sample reports for admin user
INSERT INTO reports (
    report_name,
    report_type,
    report_category,
    description,
    user_id,
    created_by,
    report_config,
    filters,
    date_range,
    export_format,
    is_scheduled,
    schedule_frequency,
    schedule_config,
    next_run_at,
    generation_status,
    generation_started_at,
    generation_completed_at,
    report_data,
    report_summary,
    access_level,
    data_source
) VALUES 
(
    'Monthly Content Performance Report',
    'analytics',
    'performance',
    'Comprehensive monthly analysis of content performance, engagement metrics, and ROI tracking',
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    '{"charts": ["line", "bar", "pie"], "metrics": ["views", "engagement", "conversion"], "timeframe": "monthly"}'::jsonb,
    '{"content_type": ["blog", "newsletter"], "status": "published"}'::jsonb,
    '{"start_date": "2024-01-01", "end_date": "2024-01-31"}'::jsonb,
    'pdf',
    true,
    'monthly',
    '{"day_of_month": 1, "time": "09:00"}'::jsonb,
    get_next_report_run_time('monthly'),
    'completed',
    NOW() - INTERVAL '2 hours',
    NOW() - INTERVAL '1 hour',
    '{"total_content": 45, "avg_engagement": 78.5, "top_performer": "AI Writing Guide"}'::jsonb,
    'Generated 45 pieces of content with 78.5% average engagement rate',
    'admin',
    'content_analytics'
),
(
    'Weekly Token Usage Summary',
    'usage',
    'billing',
    'Weekly overview of token consumption, remaining balance, and cost analysis',
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    '{"charts": ["bar", "line"], "metrics": ["tokens_used", "cost", "balance"], "timeframe": "weekly"}'::jsonb,
    '{"plan_type": ["Launch", "Grow", "Dominate"]}'::jsonb,
    '{"start_date": "2024-01-22", "end_date": "2024-01-28"}'::jsonb,
    'csv',
    true,
    'weekly',
    '{"day_of_month": "monday", "time": "08:00"}'::jsonb,
    get_next_report_run_time('weekly'),
    'completed',
    NOW() - INTERVAL '4 hours',
    NOW() - INTERVAL '3 hours',
    '{"tokens_used": 8500, "cost": 42.50, "balance": 3500}'::jsonb,
    'Used 8,500 tokens this week, cost $42.50, 3,500 tokens remaining',
    'admin',
    'usage_tracking'
),
(
    'Content Quality Analysis',
    'analytics',
    'content',
    'Deep dive into content quality scores, improvement areas, and optimization recommendations',
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    '{"charts": ["radar", "heatmap"], "metrics": ["quality_score", "readability", "seo_score"], "timeframe": "quarterly"}'::jsonb,
    '{"min_quality_score": 7.0, "content_length": "1000+"}'::jsonb,
    '{"start_date": "2024-01-01", "end_date": "2024-03-31"}'::jsonb,
    'excel',
    false,
    NULL,
    NULL,
    NULL,
    'pending',
    NULL,
    NULL,
    '{}'::jsonb,
    'Quarterly content quality analysis report',
    'admin',
    'quality_metrics'
),
(
    'User Engagement Dashboard',
    'analytics',
    'performance',
    'Real-time dashboard showing user engagement patterns and feature usage',
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    '{"charts": ["gauge", "funnel", "timeline"], "metrics": ["active_users", "session_duration", "feature_adoption"], "timeframe": "realtime"}'::jsonb,
    '{"user_segment": ["new", "returning", "power"], "platform": ["web", "mobile"]}'::jsonb,
    '{"start_date": "2024-01-01", "end_date": "2024-12-31"}'::jsonb,
    'html',
    true,
    'daily',
    '{"time": "00:00"}'::jsonb,
    get_next_report_run_time('daily'),
    'generating',
    NOW() - INTERVAL '30 minutes',
    NULL,
    '{"active_users": 1247, "avg_session": "12m 34s"}'::jsonb,
    'Daily user engagement snapshot with 1,247 active users',
    'admin',
    'user_analytics'
),
(
    'Billing Period Summary',
    'billing',
    'billing',
    'Comprehensive billing period analysis with cost breakdown and subscription insights',
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    '{"charts": ["pie", "stacked_bar"], "metrics": ["subscription_cost", "overage_charges", "savings"], "timeframe": "billing_period"}'::jsonb,
    '{"billing_period": "current", "include_overages": true}'::jsonb,
    '{"start_date": "2024-01-01", "end_date": "2024-01-31"}'::jsonb,
    'pdf',
    true,
    'monthly',
    '{"day_of_month": 28, "time": "17:00"}'::jsonb,
    get_next_report_run_time('monthly'),
    'completed',
    NOW() - INTERVAL '6 hours',
    NOW() - INTERVAL '5 hours',
    '{"subscription_cost": 99.99, "overage_charges": 15.50, "total_cost": 115.49}'::jsonb,
    'Monthly billing summary: $99.99 base + $15.50 overages = $115.49 total',
    'admin',
    'billing_system'
);

-- ========================================
-- GRANTS AND PERMISSIONS
-- ========================================

-- Grant permissions to authenticated users
GRANT SELECT, INSERT, UPDATE, DELETE ON reports TO authenticated;
GRANT ALL ON reports TO service_role;

-- Grant permissions on sequences
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO authenticated;

-- ========================================
-- FINAL VERIFICATION
-- ========================================

-- Verify table creation
SELECT '✅ Reports table created successfully!' as status;

-- Verify sample data
SELECT 
    'Sample data inserted:' as info,
    COUNT(*) as report_count
FROM reports;

-- Verify RLS policies
SELECT 
    'RLS policies created:' as info,
    COUNT(*) as policy_count
FROM pg_policies 
WHERE tablename = 'reports';

-- Verify triggers
SELECT 
    'Triggers created:' as info,
    COUNT(*) as trigger_count
FROM information_schema.triggers 
WHERE event_object_table = 'reports';

-- Verify functions
SELECT 
    'Helper functions created:' as info,
    COUNT(*) as function_count
FROM information_schema.routines 
WHERE routine_name LIKE '%report%';

-- ========================================
-- USAGE EXAMPLES
-- ========================================

-- Example 1: Get all scheduled reports for a user
-- SELECT * FROM reports WHERE user_id = 'user-uuid' AND is_scheduled = true;

-- Example 2: Get reports due for generation
-- SELECT * FROM get_reports_due_for_generation();

-- Example 3: Get report statistics for a user
-- SELECT * FROM get_report_statistics('user-uuid');

-- Example 4: Schedule a new report
-- INSERT INTO reports (report_name, report_type, user_id, is_scheduled, schedule_frequency, next_run_at)
-- VALUES ('My Report', 'analytics', 'user-uuid', true, 'weekly', get_next_report_run_time('weekly'));

-- Example 5: Update report status
-- UPDATE reports SET generation_status = 'generating', generation_started_at = NOW() WHERE id = 'report-uuid';
