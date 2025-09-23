-- 🗄️ **Phase 5: Audit Logs Table - AutoWriter Security & Compliance System**
-- This table provides comprehensive system audit trail, user actions, and security logging

-- ========================================
-- TABLE CREATION
-- ========================================

-- Drop existing table and dependencies
DROP TABLE IF EXISTS audit_logs CASCADE;

-- Create the audit_logs table
CREATE TABLE audit_logs (
    -- Primary identification
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    
    -- Audit event metadata
    event_type VARCHAR(100) NOT NULL CHECK (event_type IN (
        'user_login', 'user_logout', 'user_registration', 'user_deletion',
        'content_creation', 'content_modification', 'content_deletion',
        'billing_change', 'subscription_change', 'payment_processed',
        'admin_action', 'system_event', 'security_event', 'data_export',
        'api_access', 'file_upload', 'file_download', 'permission_change',
        'integration_connect', 'integration_disconnect', 'report_generated',
        'token_usage', 'quota_exceeded', 'error_occurred', 'backup_created'
    )),
    event_category VARCHAR(100) NOT NULL CHECK (event_category IN (
        'authentication', 'authorization', 'content_management', 'billing',
        'administration', 'system_operations', 'security', 'compliance',
        'data_operations', 'integration', 'reporting', 'performance'
    )),
    event_severity VARCHAR(50) NOT NULL DEFAULT 'info' CHECK (event_severity IN ('debug', 'info', 'warning', 'error', 'critical')),
    
    -- User and session information
    user_id UUID REFERENCES auth.users(id) ON DELETE SET NULL,
    session_id VARCHAR(255),
    user_email VARCHAR(255),
    user_role VARCHAR(100),
    ip_address INET,
    user_agent TEXT,
    location_data JSONB DEFAULT '{}',
    
    -- Event details
    event_description TEXT NOT NULL,
    event_details JSONB DEFAULT '{}',
    affected_resource_type VARCHAR(100),
    affected_resource_id UUID,
    affected_resource_name VARCHAR(255),
    
    -- System context
    application_version VARCHAR(50),
    environment VARCHAR(50) DEFAULT 'production' CHECK (environment IN ('development', 'staging', 'production')),
    module VARCHAR(100),
    function_name VARCHAR(255),
    stack_trace TEXT,
    
    -- Performance and timing
    execution_time_ms INTEGER,
    memory_usage_mb NUMERIC(10,2),
    cpu_usage_percent NUMERIC(5,2),
    
    -- Security and compliance
    security_level VARCHAR(50) DEFAULT 'standard' CHECK (security_level IN ('public', 'internal', 'confidential', 'restricted')),
    compliance_tags TEXT[] DEFAULT '{}',
    retention_period_days INTEGER DEFAULT 2555, -- 7 years default
    is_sensitive BOOLEAN DEFAULT false,
    
    -- Data changes tracking
    old_values JSONB DEFAULT '{}',
    new_values JSONB DEFAULT '{}',
    change_summary TEXT,
    
    -- Related events and correlation
    parent_event_id UUID REFERENCES audit_logs(id),
    correlation_id VARCHAR(255),
    transaction_id VARCHAR(255),
    
    -- Status and processing
    processing_status VARCHAR(50) DEFAULT 'pending' CHECK (processing_status IN ('pending', 'processed', 'failed', 'archived')),
    processing_notes TEXT,
    processed_at TIMESTAMP WITH TIME ZONE,
    
    -- Timestamps
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    
    -- Constraints
    CONSTRAINT audit_logs_severity_check CHECK (
        (event_severity = 'debug' AND event_category IN ('system_operations', 'performance')) OR
        (event_severity IN ('info', 'warning', 'error', 'critical'))
    ),
    CONSTRAINT audit_logs_retention_check CHECK (retention_period_days >= 30 AND retention_period_days <= 3650)
);

-- ========================================
-- INDEXES FOR PERFORMANCE
-- ========================================

-- Primary lookup indexes
CREATE INDEX idx_audit_logs_user_id ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_event_type ON audit_logs(event_type);
CREATE INDEX idx_audit_logs_event_category ON audit_logs(event_category);
CREATE INDEX idx_audit_logs_event_severity ON audit_logs(event_severity);
CREATE INDEX idx_audit_logs_created_at ON audit_logs(created_at);

-- Security and compliance indexes
CREATE INDEX idx_audit_logs_security_level ON audit_logs(security_level);
CREATE INDEX idx_audit_logs_compliance_tags ON audit_logs USING GIN(compliance_tags);
CREATE INDEX idx_audit_logs_is_sensitive ON audit_logs(is_sensitive);

-- Resource tracking indexes
CREATE INDEX idx_audit_logs_resource_type_id ON audit_logs(affected_resource_type, affected_resource_id);
CREATE INDEX idx_audit_logs_resource_name ON audit_logs(affected_resource_name);

-- Session and correlation indexes
CREATE INDEX idx_audit_logs_session_id ON audit_logs(session_id);
CREATE INDEX idx_audit_logs_correlation_id ON audit_logs(correlation_id);
CREATE INDEX idx_audit_logs_transaction_id ON audit_logs(transaction_id);
CREATE INDEX idx_audit_logs_parent_event ON audit_logs(parent_event_id);

-- Performance and monitoring indexes
CREATE INDEX idx_audit_logs_execution_time ON audit_logs(execution_time_ms);
CREATE INDEX idx_audit_logs_memory_usage ON audit_logs(memory_usage_mb);
CREATE INDEX idx_audit_logs_processing_status ON audit_logs(processing_status);

-- Search and filtering indexes
CREATE INDEX idx_audit_logs_description_search ON audit_logs USING GIN(to_tsvector('english', event_description));
CREATE INDEX idx_audit_logs_details_search ON audit_logs USING GIN(event_details);
CREATE INDEX idx_audit_logs_old_values_search ON audit_logs USING GIN(old_values);
CREATE INDEX idx_audit_logs_new_values_search ON audit_logs USING GIN(new_values);

-- Composite indexes for common queries
CREATE INDEX idx_audit_logs_user_type_time ON audit_logs(user_id, event_type, created_at);
CREATE INDEX idx_audit_logs_category_severity_time ON audit_logs(event_category, event_severity, created_at);
CREATE INDEX idx_audit_logs_resource_type_time ON audit_logs(affected_resource_type, created_at);
CREATE INDEX idx_audit_logs_security_time ON audit_logs(security_level, created_at);

-- Note: Time-based partitioning indexes with NOW() are not allowed in PostgreSQL
-- Use regular indexes instead for performance

-- ========================================
-- ROW LEVEL SECURITY (RLS)
-- ========================================

-- Enable RLS
ALTER TABLE audit_logs ENABLE ROW LEVEL SECURITY;

-- Policy 1: Users can view their own audit logs
CREATE POLICY "Users can view own audit logs" ON audit_logs
    FOR SELECT USING (
        auth.uid() = user_id OR
        (SELECT email FROM auth.users WHERE id = auth.uid()) = 'anlouis4@gmail.com'
    );

-- Policy 2: Only system/service role can insert audit logs
CREATE POLICY "System can insert audit logs" ON audit_logs
    FOR INSERT WITH CHECK (
        auth.role() = 'service_role' OR
        (SELECT email FROM auth.users WHERE id = auth.uid()) = 'anlouis4@gmail.com'
    );

-- Policy 3: Only admins can update audit logs
CREATE POLICY "Admins can update audit logs" ON audit_logs
    FOR UPDATE USING (
        (SELECT email FROM auth.users WHERE id = auth.uid()) = 'anlouis4@gmail.com'
    );

-- Policy 4: Only admins can delete audit logs
CREATE POLICY "Admins can delete audit logs" ON audit_logs
    FOR DELETE USING (
        (SELECT email FROM auth.users WHERE id = auth.uid()) = 'anlouis4@gmail.com'
    );

-- ========================================
-- TRIGGER FUNCTIONS
-- ========================================

-- Function to update updated_at timestamp
CREATE OR REPLACE FUNCTION update_audit_logs_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Function to validate audit log data
CREATE OR REPLACE FUNCTION validate_audit_log_data()
RETURNS TRIGGER AS $$
BEGIN
    -- Ensure sensitive events have appropriate security level
    IF NEW.event_type IN ('user_deletion', 'admin_action', 'security_event', 'data_export') THEN
        IF NEW.security_level NOT IN ('confidential', 'restricted') THEN
            NEW.security_level := 'confidential';
        END IF;
        NEW.is_sensitive := true;
    END IF;
    
    -- Ensure critical events have appropriate severity
    IF NEW.event_type IN ('security_event', 'user_deletion', 'admin_action') THEN
        IF NEW.event_severity NOT IN ('error', 'critical') THEN
            NEW.event_severity := 'error';
        END IF;
    END IF;
    
    -- Set default compliance tags for certain events
    IF NEW.event_type IN ('user_login', 'user_logout', 'user_registration') THEN
        NEW.compliance_tags := ARRAY['gdpr', 'sox', 'pci'];
    END IF;
    
    -- Set default retention for sensitive events
    IF NEW.is_sensitive = true THEN
        NEW.retention_period_days := 3650; -- 10 years for sensitive data
    END IF;
    
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Function to auto-cleanup expired audit logs
CREATE OR REPLACE FUNCTION cleanup_expired_audit_logs()
RETURNS INTEGER AS $$
DECLARE
    deleted_count INTEGER;
    cutoff_date TIMESTAMP WITH TIME ZONE;
BEGIN
    -- Calculate cutoff date based on retention periods
    cutoff_date := NOW() - INTERVAL '1 day';
    
    -- Delete expired logs (this would typically be run by a scheduled job)
    DELETE FROM audit_logs 
    WHERE created_at < cutoff_date 
    AND retention_period_days < EXTRACT(EPOCH FROM (NOW() - created_at))/86400;
    
    GET DIAGNOSTICS deleted_count = ROW_COUNT;
    
    RETURN deleted_count;
END;
$$ LANGUAGE plpgsql;

-- ========================================
-- TRIGGERS
-- ========================================

-- Trigger for updated_at
CREATE TRIGGER trigger_audit_logs_updated_at
    BEFORE UPDATE ON audit_logs
    FOR EACH ROW
    EXECUTE FUNCTION update_audit_logs_updated_at();

-- Trigger for data validation
CREATE TRIGGER trigger_audit_logs_validation
    BEFORE INSERT OR UPDATE ON audit_logs
    FOR EACH ROW
    EXECUTE FUNCTION validate_audit_log_data();

-- ========================================
-- HELPER FUNCTIONS
-- ========================================

-- Function to log user authentication events
CREATE OR REPLACE FUNCTION log_user_auth_event(
    p_event_type VARCHAR(100),
    p_user_id UUID,
    p_event_description TEXT,
    p_ip_address INET DEFAULT NULL,
    p_user_agent TEXT DEFAULT NULL,
    p_event_details JSONB DEFAULT '{}'
)
RETURNS UUID AS $$
DECLARE
    log_id UUID;
    user_email VARCHAR(255);
    user_role VARCHAR(100);
BEGIN
    -- Get user details
    SELECT email, role INTO user_email, user_role
    FROM auth.users
    WHERE id = p_user_id;
    
    -- Insert audit log
    INSERT INTO audit_logs (
        event_type,
        event_category,
        event_severity,
        user_id,
        user_email,
        user_role,
        ip_address,
        user_agent,
        event_description,
        event_details,
        compliance_tags,
        security_level
    ) VALUES (
        p_event_type,
        'authentication',
        'info',
        p_user_id,
        user_email,
        user_role,
        p_ip_address,
        p_user_agent,
        p_event_description,
        p_event_details,
        ARRAY['gdpr', 'sox', 'pci'],
        'confidential'
    ) RETURNING id INTO log_id;
    
    RETURN log_id;
END;
$$ LANGUAGE plpgsql;

-- Function to log content management events
CREATE OR REPLACE FUNCTION log_content_event(
    p_event_type VARCHAR(100),
    p_user_id UUID,
    p_resource_type VARCHAR(100),
    p_resource_id UUID,
    p_resource_name VARCHAR(255),
    p_event_description TEXT,
    p_old_values JSONB DEFAULT '{}',
    p_new_values JSONB DEFAULT '{}',
    p_change_summary TEXT DEFAULT NULL
)
RETURNS UUID AS $$
DECLARE
    log_id UUID;
BEGIN
    INSERT INTO audit_logs (
        event_type,
        event_category,
        event_severity,
        user_id,
        affected_resource_type,
        affected_resource_id,
        affected_resource_name,
        event_description,
        old_values,
        new_values,
        change_summary,
        compliance_tags,
        security_level
    ) VALUES (
        p_event_type,
        'content_management',
        'info',
        p_user_id,
        p_resource_type,
        p_resource_id,
        p_resource_name,
        p_event_description,
        p_old_values,
        p_new_values,
        p_change_summary,
        ARRAY['gdpr', 'content_audit'],
        'internal'
    ) RETURNING id INTO log_id;
    
    RETURN log_id;
END;
$$ LANGUAGE plpgsql;

-- Function to log security events
CREATE OR REPLACE FUNCTION log_security_event(
    p_event_type VARCHAR(100),
    p_event_description TEXT,
    p_event_severity VARCHAR(50) DEFAULT 'warning',
    p_user_id UUID DEFAULT NULL,
    p_ip_address INET DEFAULT NULL,
    p_event_details JSONB DEFAULT '{}',
    p_stack_trace TEXT DEFAULT NULL
)
RETURNS UUID AS $$
DECLARE
    log_id UUID;
BEGIN
    INSERT INTO audit_logs (
        event_type,
        event_category,
        event_severity,
        user_id,
        ip_address,
        event_description,
        event_details,
        stack_trace,
        compliance_tags,
        security_level,
        is_sensitive
    ) VALUES (
        p_event_type,
        'security',
        p_event_severity,
        p_user_id,
        p_ip_address,
        p_event_description,
        p_event_details,
        p_stack_trace,
        ARRAY['security', 'compliance', 'incident'],
        'restricted',
        true
    ) RETURNING id INTO log_id;
    
    RETURN log_id;
END;
$$ LANGUAGE plpgsql;

-- Function to get audit trail for a resource
CREATE OR REPLACE FUNCTION get_resource_audit_trail(
    p_resource_type VARCHAR(100),
    p_resource_id UUID,
    p_start_date TIMESTAMP WITH TIME ZONE DEFAULT NULL,
    p_end_date TIMESTAMP WITH TIME ZONE DEFAULT NULL
)
RETURNS TABLE (
    event_type VARCHAR(100),
    event_description TEXT,
    user_email VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE,
    old_values JSONB,
    new_values JSONB,
    change_summary TEXT
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        al.event_type,
        al.event_description,
        al.user_email,
        al.created_at,
        al.old_values,
        al.new_values,
        al.change_summary
    FROM audit_logs al
    WHERE al.affected_resource_type = p_resource_type
    AND al.affected_resource_id = p_resource_id
    AND (p_start_date IS NULL OR al.created_at >= p_start_date)
    AND (p_end_date IS NULL OR al.created_at <= p_end_date)
    ORDER BY al.created_at DESC;
END;
$$ LANGUAGE plpgsql;

-- Function to get user activity summary
CREATE OR REPLACE FUNCTION get_user_activity_summary(
    p_user_id UUID,
    p_days INTEGER DEFAULT 30
)
RETURNS TABLE (
    event_category VARCHAR(100),
    event_count BIGINT,
    last_activity TIMESTAMP WITH TIME ZONE,
    security_events BIGINT
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        al.event_category,
        COUNT(*) as event_count,
        MAX(al.created_at) as last_activity,
        COUNT(*) FILTER (WHERE al.event_severity IN ('warning', 'error', 'critical')) as security_events
    FROM audit_logs al
    WHERE al.user_id = p_user_id
    AND al.created_at >= NOW() - (p_days || ' days')::INTERVAL
    GROUP BY al.event_category
    ORDER BY event_count DESC;
END;
$$ LANGUAGE plpgsql;

-- ========================================
-- SAMPLE DATA
-- ========================================

-- Insert sample audit logs for admin user
INSERT INTO audit_logs (
    event_type,
    event_category,
    event_severity,
    user_id,
    user_email,
    user_role,
    ip_address,
    user_agent,
    event_description,
    event_details,
    affected_resource_type,
    affected_resource_name,
    compliance_tags,
    security_level,
    is_sensitive
) VALUES 
(
    'user_login',
    'authentication',
    'info',
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    'anlouis4@gmail.com',
    'admin',
    '192.168.1.100',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36',
    'Admin user logged in successfully',
    '{"login_method": "email_password", "session_duration": 3600}'::jsonb,
    'user_session',
    'Admin Login Session',
    ARRAY['gdpr', 'sox', 'pci'],
    'confidential',
    true
),
(
    'content_creation',
    'content_management',
    'info',
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    'anlouis4@gmail.com',
    'admin',
    '192.168.1.100',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36',
    'New blog post created',
    '{"content_type": "blog_post", "word_count": 1500, "tokens_used": 750}'::jsonb,
    'content',
    'AI Writing Guide Blog Post',
    ARRAY['gdpr', 'content_audit'],
    'internal',
    false
),
(
    'admin_action',
    'administration',
    'warning',
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    'anlouis4@gmail.com',
    'admin',
    '192.168.1.100',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36',
    'User role modified',
    '{"action": "role_change", "target_user": "user123", "old_role": "user", "new_role": "moderator"}'::jsonb,
    'user',
    'User Role Modification',
    ARRAY['admin_audit', 'user_management'],
    'restricted',
    true
),
(
    'billing_change',
    'billing',
    'info',
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    'anlouis4@gmail.com',
    'admin',
    '192.168.1.100',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36',
    'Subscription plan upgraded',
    '{"old_plan": "Launch", "new_plan": "Grow", "price_change": 89.99}'::jsonb,
    'subscription',
    'Plan Upgrade: Launch to Grow',
    ARRAY['billing_audit', 'subscription_change'],
    'internal',
    false
),
(
    'system_event',
    'system_operations',
    'info',
    NULL,
    NULL,
    NULL,
    '127.0.0.1',
    'AutoWriter System Service',
    'Daily backup completed successfully',
    '{"backup_type": "full", "size_gb": 2.5, "duration_minutes": 15}'::jsonb,
    'system',
    'Daily Backup Process',
    ARRAY['system_audit', 'backup_verification'],
    'internal',
    false
),
(
    'security_event',
    'security',
    'error',
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    'anlouis4@gmail.com',
    'admin',
    '203.0.113.45',
    'Unknown User Agent',
    'Failed login attempt from suspicious IP',
    '{"failed_attempts": 5, "ip_blacklisted": true, "threat_level": "high"}'::jsonb,
    'security',
    'Suspicious Login Attempt',
    ARRAY['security', 'compliance', 'incident'],
    'restricted',
    true
);

-- ========================================
-- GRANTS AND PERMISSIONS
-- ========================================

-- Grant permissions to authenticated users
GRANT SELECT ON audit_logs TO authenticated;
GRANT ALL ON audit_logs TO service_role;

-- Grant permissions on sequences
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO authenticated;

-- ========================================
-- FINAL VERIFICATION
-- ========================================

-- Verify table creation
SELECT '✅ Audit logs table created successfully!' as status;

-- Verify sample data
SELECT 
    'Sample data inserted:' as info,
    COUNT(*) as audit_log_count
FROM audit_logs;

-- Verify RLS policies
SELECT 
    'RLS policies created:' as info,
    COUNT(*) as policy_count
FROM pg_policies 
WHERE tablename = 'audit_logs';

-- Verify triggers
SELECT 
    'Triggers created:' as info,
    COUNT(*) as trigger_count
FROM information_schema.triggers 
WHERE event_object_table = 'audit_logs';

-- Verify functions
SELECT 
    'Helper functions created:' as info,
    COUNT(*) as function_count
FROM information_schema.routines 
WHERE routine_name LIKE '%audit%';

-- ========================================
-- USAGE EXAMPLES
-- ========================================

-- Example 1: Log a user login event
-- SELECT log_user_auth_event('user_login', 'user-uuid', 'User logged in successfully', '192.168.1.100', 'Mozilla/5.0...');

-- Example 2: Log a content modification
-- SELECT log_content_event('content_modification', 'user-uuid', 'blog_post', 'post-uuid', 'My Blog Post', 'Blog post updated', '{"old_title": "Old Title"}'::jsonb, '{"new_title": "New Title"}'::jsonb, 'Title changed from "Old Title" to "New Title"');

-- Example 3: Log a security event
-- SELECT log_security_event('security_event', 'Multiple failed login attempts detected', 'warning', 'user-uuid', '203.0.113.45');

-- Example 4: Get audit trail for a resource
-- SELECT * FROM get_resource_audit_trail('blog_post', 'post-uuid');

-- Example 5: Get user activity summary
-- SELECT * FROM get_user_activity_summary('user-uuid', 30);

-- Example 6: Cleanup expired audit logs
-- SELECT cleanup_expired_audit_logs();
