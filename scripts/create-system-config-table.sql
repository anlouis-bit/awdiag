-- 🗄️ **Phase 6: System Config Table - AutoWriter Configuration & Feature Management**
-- This table manages application-wide configuration, feature flags, and system settings

-- ========================================
-- TABLE CREATION
-- ========================================

-- Drop existing table and dependencies
DROP TABLE IF EXISTS system_config CASCADE;

-- Force cleanup of any remaining objects
DO $$
BEGIN
    -- Drop any remaining policies
    DROP POLICY IF EXISTS "Public configs viewable by all" ON system_config;
    DROP POLICY IF EXISTS "User configs require authentication" ON system_config;
    DROP POLICY IF EXISTS "Admin configs require admin role" ON system_config;
    
    -- Drop any remaining triggers
    DROP TRIGGER IF EXISTS trigger_system_config_updated_at ON system_config;
    DROP TRIGGER IF EXISTS trigger_system_config_validation ON system_config;
    DROP TRIGGER IF EXISTS trigger_system_config_changes ON system_config;
    
    -- Drop any remaining functions (they will be recreated)
    DROP FUNCTION IF EXISTS update_system_config_updated_at() CASCADE;
    DROP FUNCTION IF EXISTS validate_system_config_value() CASCADE;
    DROP FUNCTION IF EXISTS track_system_config_changes() CASCADE;
    DROP FUNCTION IF EXISTS get_config_value(VARCHAR) CASCADE;
    DROP FUNCTION IF EXISTS get_config_json(VARCHAR, JSONB) CASCADE;
    DROP FUNCTION IF EXISTS is_feature_enabled(VARCHAR) CASCADE;
    DROP FUNCTION IF EXISTS get_config_by_category(VARCHAR, VARCHAR) CASCADE;
    DROP FUNCTION IF EXISTS update_config_with_audit(VARCHAR, TEXT, UUID, TEXT, VARCHAR) CASCADE;
    
EXCEPTION
    WHEN OTHERS THEN
        -- Ignore errors during cleanup
        NULL;
END $$;

-- Create the system_config table
CREATE TABLE system_config (
    -- Primary identification
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    
    -- Configuration metadata
    config_key VARCHAR(255) NOT NULL UNIQUE,
    config_name VARCHAR(255) NOT NULL,
    config_description TEXT,
    config_category VARCHAR(100) NOT NULL CHECK (config_category IN (
        'feature_flags', 'system_settings', 'environment_config', 'security_policies',
        'performance_tuning', 'integration_config', 'billing_config', 'user_experience',
        'monitoring_config', 'backup_config', 'notification_config', 'custom'
    )),
    
    -- Configuration values
    config_value TEXT,
    config_value_json JSONB DEFAULT '{}',
    config_value_type VARCHAR(50) NOT NULL CHECK (config_value_type IN (
        'string', 'integer', 'boolean', 'decimal', 'json', 'array', 'timestamp', 'file_path'
    )),
    
    -- Configuration management
    is_active BOOLEAN DEFAULT true,
    is_encrypted BOOLEAN DEFAULT false,
    is_sensitive BOOLEAN DEFAULT false,
    requires_restart BOOLEAN DEFAULT false,
    
    -- Environment and deployment
    environment VARCHAR(50) DEFAULT 'production' CHECK (environment IN ('development', 'staging', 'production', 'all')),
    deployment_region VARCHAR(100),
    service_name VARCHAR(100) DEFAULT 'autowriter',
    
    -- Access control
    access_level VARCHAR(50) DEFAULT 'admin' CHECK (access_level IN ('public', 'user', 'moderator', 'admin', 'system')),
    allowed_roles TEXT[] DEFAULT ARRAY['admin'],
    requires_authentication BOOLEAN DEFAULT true,
    
    -- Validation and constraints
    validation_regex VARCHAR(500),
    min_value NUMERIC,
    max_value NUMERIC,
    allowed_values TEXT[],
    default_value TEXT,
    
    -- Change tracking
    created_by UUID REFERENCES auth.users(id) ON DELETE SET NULL,
    updated_by UUID REFERENCES auth.users(id) ON DELETE SET NULL,
    change_reason TEXT,
    change_ticket VARCHAR(100),
    
    -- Versioning and rollback
    version INTEGER DEFAULT 1,
    previous_value TEXT,
    previous_value_json JSONB,
    rollback_available BOOLEAN DEFAULT false,
    
    -- Scheduling and automation
    is_scheduled BOOLEAN DEFAULT false,
    schedule_type VARCHAR(50) CHECK (schedule_type IN ('cron', 'interval', 'event_based')),
    schedule_config JSONB DEFAULT '{}',
    next_update_at TIMESTAMP WITH TIME ZONE,
    
    -- Dependencies and relationships
    depends_on_config TEXT[],
    affects_services TEXT[],
    config_group VARCHAR(100),
    priority INTEGER DEFAULT 5 CHECK (priority BETWEEN 1 AND 10),
    
    -- Monitoring and health
    health_check_enabled BOOLEAN DEFAULT false,
    health_check_interval_minutes INTEGER DEFAULT 60,
    last_health_check TIMESTAMP WITH TIME ZONE,
    health_status VARCHAR(50) DEFAULT 'unknown' CHECK (health_status IN ('healthy', 'warning', 'error', 'unknown')),
    
    -- Timestamps
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    
    -- Constraints
    CONSTRAINT system_config_value_check CHECK (
        (config_value_type = 'string' AND config_value IS NOT NULL) OR
        (config_value_type = 'integer' AND config_value ~ '^[0-9]+$') OR
        (config_value_type = 'boolean' AND config_value IN ('true', 'false')) OR
        (config_value_type = 'decimal' AND config_value ~ '^[0-9]+(\.[0-9]+)?$') OR
        (config_value_type = 'json' AND config_value_json IS NOT NULL) OR
        (config_value_type = 'array' AND config_value ~ '^\[.*\]$') OR
        (config_value_type = 'timestamp' AND config_value ~ '^\d{4}-\d{2}-\d{2}') OR
        (config_value_type = 'file_path' AND config_value IS NOT NULL)
    ),
    CONSTRAINT system_config_environment_check CHECK (
        environment IN ('development', 'staging', 'production', 'all')
    ),
    CONSTRAINT system_config_priority_check CHECK (
        priority BETWEEN 1 AND 10
    )
);

-- ========================================
-- INDEXES FOR PERFORMANCE
-- ========================================

-- Primary lookup indexes
CREATE INDEX idx_system_config_key ON system_config(config_key);
CREATE INDEX idx_system_config_category ON system_config(config_category);
CREATE INDEX idx_system_config_environment ON system_config(environment);
CREATE INDEX idx_system_config_active ON system_config(is_active);

-- Search and filtering indexes
CREATE INDEX idx_system_config_name_search ON system_config USING GIN(to_tsvector('english', config_name));
CREATE INDEX idx_system_config_description_search ON system_config USING GIN(to_tsvector('english', config_description));
CREATE INDEX idx_system_config_value_search ON system_config USING GIN(config_value_json);

-- Access control indexes
CREATE INDEX idx_system_config_access_level ON system_config(access_level);
CREATE INDEX idx_system_config_allowed_roles ON system_config USING GIN(allowed_roles);
CREATE INDEX idx_system_config_authentication ON system_config(requires_authentication);

-- Management and monitoring indexes
CREATE INDEX idx_system_config_scheduled ON system_config(is_scheduled, next_update_at) WHERE is_scheduled = true;
CREATE INDEX idx_system_config_health ON system_config(health_status, last_health_check);
CREATE INDEX idx_system_config_priority ON system_config(priority, config_category);

-- Composite indexes for common queries
CREATE INDEX idx_system_config_env_category ON system_config(environment, config_category, is_active);
CREATE INDEX idx_system_config_service_env ON system_config(service_name, environment, is_active);
CREATE INDEX idx_system_config_access_env ON system_config(access_level, environment, is_active);

-- ========================================
-- ROW LEVEL SECURITY (RLS)
-- ========================================

-- Enable RLS
ALTER TABLE system_config ENABLE ROW LEVEL SECURITY;

-- Policy 1: Public configs can be viewed by anyone
CREATE POLICY "Public configs viewable by all" ON system_config
    FOR SELECT USING (
        access_level = 'public' OR
        (SELECT email FROM auth.users WHERE id = auth.uid()) = 'anlouis4@gmail.com'
    );

-- Policy 2: User-level configs require authentication
CREATE POLICY "User configs require authentication" ON system_config
    FOR SELECT USING (
        access_level = 'user' AND auth.uid() IS NOT NULL OR
        (SELECT email FROM auth.users WHERE id = auth.uid()) = 'anlouis4@gmail.com'
    );

-- Policy 3: Admin configs require admin role
CREATE POLICY "Admin configs require admin role" ON system_config
    FOR ALL USING (
        (SELECT email FROM auth.users WHERE id = auth.uid()) = 'anlouis4@gmail.com'
    );

-- ========================================
-- TRIGGER FUNCTIONS
-- ========================================

-- Function to update updated_at timestamp
CREATE OR REPLACE FUNCTION update_system_config_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Function to validate configuration values
CREATE OR REPLACE FUNCTION validate_system_config_value()
RETURNS TRIGGER AS $$
BEGIN
    -- Validate based on config_value_type
    CASE NEW.config_value_type
        WHEN 'boolean' THEN
            IF NEW.config_value NOT IN ('true', 'false') THEN
                RAISE EXCEPTION 'Boolean config values must be "true" or "false"';
            END IF;
        WHEN 'integer' THEN
            IF NEW.config_value !~ '^[0-9]+$' THEN
                RAISE EXCEPTION 'Integer config values must contain only digits';
            END IF;
        WHEN 'decimal' THEN
            IF NEW.config_value !~ '^[0-9]+(\.[0-9]+)?$' THEN
                RAISE EXCEPTION 'Decimal config values must be valid numbers';
            END IF;
        WHEN 'json' THEN
            IF NEW.config_value_json IS NULL THEN
                RAISE EXCEPTION 'JSON config values must have config_value_json set';
            END IF;
    END CASE;
    
    -- Validate min/max constraints
    IF NEW.min_value IS NOT NULL AND NEW.max_value IS NOT NULL THEN
        IF NEW.min_value > NEW.max_value THEN
            RAISE EXCEPTION 'min_value cannot be greater than max_value';
        END IF;
    END IF;
    
    -- Validate allowed values
    IF NEW.allowed_values IS NOT NULL AND array_length(NEW.allowed_values, 1) > 0 THEN
        IF NEW.config_value NOT IN (SELECT unnest(NEW.allowed_values)) THEN
            RAISE EXCEPTION 'config_value must be one of the allowed_values';
        END IF;
    END IF;
    
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Function to track configuration changes
CREATE OR REPLACE FUNCTION track_system_config_changes()
RETURNS TRIGGER AS $$
BEGIN
    -- Store previous value for rollback
    IF TG_OP = 'UPDATE' THEN
        NEW.previous_value := OLD.config_value;
        NEW.previous_value_json := OLD.config_value_json;
        NEW.version := OLD.version + 1;
        NEW.rollback_available := true;
    END IF;
    
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- ========================================
-- TRIGGERS
-- ========================================

-- Trigger for updated_at
CREATE TRIGGER trigger_system_config_updated_at
    BEFORE UPDATE ON system_config
    FOR EACH ROW
    EXECUTE FUNCTION update_system_config_updated_at();

-- Trigger for value validation
CREATE TRIGGER trigger_system_config_validation
    BEFORE INSERT OR UPDATE ON system_config
    FOR EACH ROW
    EXECUTE FUNCTION validate_system_config_value();

-- Trigger for change tracking
CREATE TRIGGER trigger_system_config_changes
    BEFORE UPDATE ON system_config
    FOR EACH ROW
    EXECUTE FUNCTION track_system_config_changes();

-- ========================================
-- HELPER FUNCTIONS
-- ========================================

-- Function to get configuration value with fallback
CREATE OR REPLACE FUNCTION get_config_value(
    p_config_key VARCHAR(255),
    p_default_value TEXT DEFAULT NULL
)
RETURNS TEXT AS $$
DECLARE
    config_val TEXT;
BEGIN
    SELECT config_value INTO config_val
    FROM system_config
    WHERE config_key = p_config_key
    AND is_active = true
    AND (environment = 'all' OR environment = current_setting('app.environment', true) OR current_setting('app.environment', true) IS NULL);
    
    RETURN COALESCE(config_val, p_default_value);
END;
$$ LANGUAGE plpgsql;

-- Function to get JSON configuration
CREATE OR REPLACE FUNCTION get_config_json(
    p_config_key VARCHAR(255),
    p_default_json JSONB DEFAULT '{}'::jsonb
)
RETURNS JSONB AS $$
DECLARE
    config_json JSONB;
BEGIN
    SELECT config_value_json INTO config_json
    FROM system_config
    WHERE config_key = p_config_key
    AND config_value_type = 'json'
    AND is_active = true
    AND (environment = 'all' OR environment = current_setting('app.environment', true) OR current_setting('app.environment', true) IS NULL);
    
    RETURN COALESCE(config_json, p_default_json);
END;
$$ LANGUAGE plpgsql;

-- Function to check if feature flag is enabled
CREATE OR REPLACE FUNCTION is_feature_enabled(
    p_feature_key VARCHAR(255)
)
RETURNS BOOLEAN AS $$
DECLARE
    feature_enabled BOOLEAN;
BEGIN
    SELECT (config_value = 'true') INTO feature_enabled
    FROM system_config
    WHERE config_key = p_feature_key
    AND config_category = 'feature_flags'
    AND is_active = true
    AND (environment = 'all' OR environment = current_setting('app.environment', true) OR current_setting('app.environment', true) IS NULL);
    
    RETURN COALESCE(feature_enabled, false);
END;
$$ LANGUAGE plpgsql;

-- Function to get configuration by category
CREATE OR REPLACE FUNCTION get_config_by_category(
    p_category VARCHAR(100),
    p_environment VARCHAR(50) DEFAULT NULL
)
RETURNS TABLE (
    config_key VARCHAR(255),
    config_name VARCHAR(255),
    config_value TEXT,
    config_value_type VARCHAR(50),
    is_active BOOLEAN
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        sc.config_key,
        sc.config_name,
        sc.config_value,
        sc.config_value_type,
        sc.is_active
    FROM system_config sc
    WHERE sc.config_category = p_category
    AND sc.is_active = true
    AND (p_environment IS NULL OR sc.environment = p_environment OR sc.environment = 'all');
END;
$$ LANGUAGE plpgsql;

-- Function to update configuration with audit trail
CREATE OR REPLACE FUNCTION update_config_with_audit(
    p_config_key VARCHAR(255),
    p_new_value TEXT,
    p_updated_by UUID,
    p_change_reason TEXT DEFAULT NULL,
    p_change_ticket VARCHAR(100) DEFAULT NULL
)
RETURNS BOOLEAN AS $$
DECLARE
    update_success BOOLEAN;
BEGIN
    UPDATE system_config 
    SET 
        config_value = p_new_value,
        updated_by = p_updated_by,
        change_reason = p_change_reason,
        change_ticket = p_change_ticket,
        updated_at = NOW()
    WHERE config_key = p_config_key;
    
    GET DIAGNOSTICS update_success = ROW_COUNT;
    
    RETURN update_success > 0;
END;
$$ LANGUAGE plpgsql;

-- ========================================
-- SAMPLE DATA
-- ========================================

-- Insert sample system configurations
INSERT INTO system_config (
    config_key,
    config_name,
    config_description,
    config_category,
    config_value,
    config_value_type,
    is_active,
    environment,
    access_level,
    allowed_roles,
    requires_authentication,
    default_value,
    priority,
    config_group
) VALUES 
(
    'app.feature_flags.ai_content_generation',
    'AI Content Generation',
    'Enable or disable AI-powered content generation feature',
    'feature_flags',
    'true',
    'boolean',
    true,
    'all',
    'admin',
    ARRAY['admin'],
    true,
    'true',
    1,
    'core_features'
),
(
    'app.feature_flags.advanced_analytics',
    'Advanced Analytics',
    'Enable advanced analytics and reporting features',
    'feature_flags',
    'true',
    'boolean',
    true,
    'production',
    'admin',
    ARRAY['admin'],
    true,
    'false',
    2,
    'analytics'
),
(
    'app.feature_flags.beta_features',
    'Beta Features',
    'Enable experimental and beta features for testing',
    'feature_flags',
    'false',
    'boolean',
    true,
    'development',
    'admin',
    ARRAY['admin'],
    true,
    'false',
    3,
    'experimental'
),
(
    'app.system.max_file_upload_size_mb',
    'Max File Upload Size',
    'Maximum allowed file upload size in megabytes',
    'system_settings',
    '50',
    'integer',
    true,
    'all',
    'admin',
    ARRAY['admin'],
    true,
    '25',
    4,
    'file_management'
),
(
    'app.system.session_timeout_minutes',
    'Session Timeout',
    'User session timeout in minutes',
    'system_settings',
    '1440',
    'integer',
    true,
    'all',
    'admin',
    ARRAY['admin'],
    true,
    '1440',
    5,
    'security'
),
(
    'app.security.max_login_attempts',
    'Max Login Attempts',
    'Maximum failed login attempts before account lockout',
    'security_policies',
    '5',
    'integer',
    true,
    'all',
    'admin',
    ARRAY['admin'],
    true,
    '3',
    6,
    'security'
),
(
    'app.performance.cache_ttl_seconds',
    'Cache TTL',
    'Cache time-to-live in seconds for performance optimization',
    'performance_tuning',
    '3600',
    'integer',
    true,
    'all',
    'admin',
    ARRAY['admin'],
    true,
    '1800',
    7,
    'performance'
),
(
    'app.integrations.openai_api_key',
    'OpenAI API Key',
    'API key for OpenAI integration (encrypted)',
    'integration_config',
    'encrypted_key_placeholder',
    'string',
    true,
    'production',
    'system',
    ARRAY['system'],
    true,
    NULL,
    8,
    'integrations'
),
(
    'app.billing.stripe_webhook_secret',
    'Stripe Webhook Secret',
    'Secret key for Stripe webhook verification',
    'billing_config',
    'whsec_placeholder',
    'string',
    true,
    'production',
    'system',
    ARRAY['system'],
    true,
    NULL,
    9,
    'billing'
),
(
    'app.monitoring.health_check_interval',
    'Health Check Interval',
    'Interval in minutes between system health checks',
    'monitoring_config',
    '15',
    'integer',
    true,
    'all',
    'admin',
    ARRAY['admin'],
    true,
    '30',
    10,
    'monitoring'
);

-- ========================================
-- GRANTS AND PERMISSIONS
-- ========================================

-- Grant permissions to authenticated users
GRANT SELECT ON system_config TO authenticated;
GRANT ALL ON system_config TO service_role;

-- Grant permissions on sequences
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO authenticated;

-- ========================================
-- FINAL VERIFICATION
-- ========================================

-- Verify table creation
SELECT '✅ System config table created successfully!' as status;

-- Verify sample data
SELECT 
    'Sample data inserted:' as info,
    COUNT(*) as config_count
FROM system_config;

-- Verify RLS policies
SELECT 
    'RLS policies created:' as info,
    COUNT(*) as policy_count
FROM pg_policies 
WHERE tablename = 'system_config';

-- Verify triggers
SELECT 
    'Triggers created:' as info,
    COUNT(*) as trigger_count
FROM information_schema.triggers 
WHERE event_object_table = 'system_config';

-- Verify functions
SELECT 
    'Helper functions created:' as info,
    COUNT(*) as function_count
FROM information_schema.routines 
WHERE routine_name LIKE '%config%';

-- ========================================
-- USAGE EXAMPLES
-- ========================================

-- Example 1: Get a configuration value
-- SELECT get_config_value('app.feature_flags.ai_content_generation', 'false');

-- Example 2: Check if a feature is enabled
-- SELECT is_feature_enabled('app.feature_flags.advanced_analytics');

-- Example 3: Get all feature flags
-- SELECT * FROM get_config_by_category('feature_flags');

-- Example 4: Update configuration with audit
-- SELECT update_config_with_audit('app.system.max_file_upload_size_mb', '100', 'user-uuid', 'Increased for large file support', 'TICKET-123');

-- Example 5: Get JSON configuration
-- SELECT get_config_json('app.integrations.openai_config', '{"model": "gpt-4"}'::jsonb);
