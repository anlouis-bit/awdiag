-- 🗄️ **Phase 6: System Config Table V2 - AutoWriter Configuration & Feature Management**
-- Alternative version with different constraint names to avoid conflicts

-- ========================================
-- TABLE CREATION
-- ========================================

-- Drop existing table and dependencies
DROP TABLE IF EXISTS system_config CASCADE;

-- Create the system_config table with renamed constraints
CREATE TABLE system_config (
    -- Primary identification
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    
    -- Configuration metadata
    config_key VARCHAR(255) NOT NULL UNIQUE,
    config_name VARCHAR(255) NOT NULL,
    config_description TEXT,
    config_category VARCHAR(100) NOT NULL CONSTRAINT system_config_category_v2_check CHECK (config_category IN (
        'feature_flags', 'system_settings', 'environment_config', 'security_policies',
        'performance_tuning', 'integration_config', 'billing_config', 'user_experience',
        'monitoring_config', 'backup_config', 'notification_config', 'custom'
    )),
    
    -- Configuration values
    config_value TEXT,
    config_value_json JSONB DEFAULT '{}',
    config_value_type VARCHAR(50) NOT NULL CONSTRAINT system_config_value_v2_check CHECK (config_value_type IN (
        'string', 'integer', 'boolean', 'decimal', 'json', 'array', 'timestamp', 'file_path'
    )),
    
    -- Configuration management
    is_active BOOLEAN DEFAULT true,
    is_encrypted BOOLEAN DEFAULT false,
    is_sensitive BOOLEAN DEFAULT false,
    requires_restart BOOLEAN DEFAULT false,
    
    -- Environment and deployment
    environment VARCHAR(50) DEFAULT 'production' CONSTRAINT system_config_env_v2_check CHECK (environment IN ('development', 'staging', 'production', 'all')),
    deployment_region VARCHAR(100),
    service_name VARCHAR(100) DEFAULT 'autowriter',
    
    -- Access control
    access_level VARCHAR(50) DEFAULT 'admin' CONSTRAINT system_config_access_v2_check CHECK (access_level IN ('public', 'user', 'moderator', 'admin', 'system')),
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
    schedule_type VARCHAR(50) CONSTRAINT system_config_schedule_v2_check CHECK (schedule_type IN ('cron', 'interval', 'event_based')),
    schedule_config JSONB DEFAULT '{}',
    next_update_at TIMESTAMP WITH TIME ZONE,
    
    -- Dependencies and relationships
    depends_on_config TEXT[],
    affects_services TEXT[],
    config_group VARCHAR(100),
    priority INTEGER DEFAULT 5 CONSTRAINT system_config_priority_v2_check CHECK (priority BETWEEN 1 AND 10),
    
    -- Monitoring and health
    health_check_enabled BOOLEAN DEFAULT false,
    health_check_interval_minutes INTEGER DEFAULT 60,
    last_health_check TIMESTAMP WITH TIME ZONE,
    health_status VARCHAR(50) DEFAULT 'unknown' CONSTRAINT system_config_health_v2_check CHECK (health_status IN ('healthy', 'warning', 'error', 'unknown')),
    
    -- Timestamps
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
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
CREATE OR REPLACE FUNCTION update_system_config_updated_at_v2()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Function to validate configuration values
CREATE OR REPLACE FUNCTION validate_system_config_value_v2()
RETURNS TRIGGER AS $$
BEGIN
    -- Validate based on config_value_type
    CASE NEW.config_value_type
        WHEN 'string' THEN
            -- String values are always valid
            NULL;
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
            -- JSON values are validated by the JSONB column constraint
            NULL;
        WHEN 'array' THEN
            -- Array values are validated by the TEXT column constraint
            NULL;
        WHEN 'timestamp' THEN
            IF NEW.config_value !~ '^\d{4}-\d{2}-\d{2}' THEN
                RAISE EXCEPTION 'Timestamp config values must be valid dates';
            END IF;
        WHEN 'file_path' THEN
            -- File path values are always valid
            NULL;
        ELSE
            RAISE EXCEPTION 'Unknown config_value_type: %', NEW.config_value_type;
    END CASE;
    
    RETURN NEW;
EXCEPTION
    WHEN OTHERS THEN
        RAISE EXCEPTION 'Validation error: %', SQLERRM;
END;
$$ LANGUAGE plpgsql;

-- Function to track configuration changes
CREATE OR REPLACE FUNCTION track_system_config_changes_v2()
RETURNS TRIGGER AS $$
BEGIN
    -- Store previous values for rollback
    IF TG_OP = 'UPDATE' THEN
        NEW.previous_value = OLD.config_value;
        NEW.previous_value_json = OLD.config_value_json;
        NEW.version = OLD.version + 1;
        NEW.rollback_available = true;
    END IF;
    
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- ========================================
-- TRIGGERS
-- ========================================

-- Trigger for updated_at timestamp
CREATE TRIGGER trigger_system_config_updated_at_v2
    BEFORE UPDATE ON system_config
    FOR EACH ROW
    EXECUTE FUNCTION update_system_config_updated_at_v2();

-- Trigger for value validation
CREATE TRIGGER trigger_system_config_validation_v2
    BEFORE INSERT OR UPDATE ON system_config
    FOR EACH ROW
    EXECUTE FUNCTION validate_system_config_value_v2();

-- Trigger for change tracking
CREATE TRIGGER trigger_system_config_changes_v2
    BEFORE UPDATE ON system_config
    FOR EACH ROW
    EXECUTE FUNCTION track_system_config_changes_v2();

-- ========================================
-- HELPER FUNCTIONS
-- ========================================

-- Function to get config value
CREATE OR REPLACE FUNCTION get_config_value_v2(config_key_param VARCHAR)
RETURNS TEXT AS $$
DECLARE
    result TEXT;
BEGIN
    SELECT config_value INTO result
    FROM system_config
    WHERE config_key = config_key_param
    AND is_active = true
    AND (environment = 'all' OR environment = current_setting('app.environment', true) OR environment = 'production');
    
    RETURN COALESCE(result, '');
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Function to get JSON config
CREATE OR REPLACE FUNCTION get_config_json_v2(config_key_param VARCHAR, default_value JSONB DEFAULT '{}'::jsonb)
RETURNS JSONB AS $$
DECLARE
    result JSONB;
BEGIN
    SELECT config_value_json INTO result
    FROM system_config
    WHERE config_key = config_key_param
    AND is_active = true
    AND (environment = 'all' OR environment = current_setting('app.environment', true) OR environment = 'production');
    
    RETURN COALESCE(result, default_value);
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Function to check if feature is enabled
CREATE OR REPLACE FUNCTION is_feature_enabled_v2(feature_name VARCHAR)
RETURNS BOOLEAN AS $$
DECLARE
    result BOOLEAN;
BEGIN
    SELECT (config_value = 'true') INTO result
    FROM system_config
    WHERE config_key = 'feature.' || feature_name
    AND is_active = true
    AND config_value_type = 'boolean'
    AND (environment = 'all' OR environment = current_setting('app.environment', true) OR environment = 'production');
    
    RETURN COALESCE(result, false);
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Function to get configs by category
CREATE OR REPLACE FUNCTION get_config_by_category_v2(category_param VARCHAR, env_param VARCHAR DEFAULT 'production')
RETURNS TABLE(
    config_key VARCHAR,
    config_name VARCHAR,
    config_value TEXT,
    config_value_type VARCHAR,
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
    WHERE sc.config_category = category_param
    AND sc.is_active = true
    AND (sc.environment = 'all' OR sc.environment = env_param);
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Function to update config with audit trail
CREATE OR REPLACE FUNCTION update_config_with_audit_v2(
    config_key_param VARCHAR,
    new_value TEXT,
    user_id UUID,
    change_reason_param TEXT DEFAULT NULL,
    ticket_param VARCHAR DEFAULT NULL
)
RETURNS BOOLEAN AS $$
DECLARE
    affected_count INTEGER;
BEGIN
    UPDATE system_config
    SET 
        config_value = new_value,
        updated_by = user_id,
        change_reason = change_reason_param,
        change_ticket = ticket_param,
        updated_at = NOW()
    WHERE config_key = config_key_param
    AND is_active = true;
    
    GET DIAGNOSTICS affected_count = ROW_COUNT;
    
    RETURN affected_count > 0;
EXCEPTION
    WHEN OTHERS THEN
        RAISE EXCEPTION 'Error updating config: %', SQLERRM;
        RETURN false;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- ========================================
-- SAMPLE DATA
-- ========================================

-- Insert sample configuration data
INSERT INTO system_config (config_key, config_name, config_description, config_category, config_value, config_value_type, environment, access_level, priority, allowed_roles, depends_on_config, affects_services) VALUES
-- Feature Flags
('feature.ai_generation', 'AI Content Generation', 'Enable AI-powered content generation', 'feature_flags', 'true', 'boolean', 'production', 'public', 1, ARRAY['admin']::TEXT[], ARRAY[]::TEXT[], ARRAY[]::TEXT[]),
('feature.templates', 'Template System', 'Enable template-based content creation', 'feature_flags', 'true', 'boolean', 'production', 'public', 1, ARRAY['admin']::TEXT[], ARRAY[]::TEXT[], ARRAY[]::TEXT[]),
('feature.analytics', 'Analytics Dashboard', 'Enable user analytics and reporting', 'feature_flags', 'true', 'boolean', 'production', 'user', 2, ARRAY['admin']::TEXT[], ARRAY[]::TEXT[], ARRAY[]::TEXT[]),
('feature.api_access', 'API Access', 'Enable API access for integrations', 'feature_flags', 'false', 'boolean', 'production', 'admin', 3, ARRAY['admin']::TEXT[], ARRAY[]::TEXT[], ARRAY[]::TEXT[]),

-- System Settings
('system.max_file_size', 'Maximum File Size', 'Maximum file upload size in MB', 'system_settings', '10', 'integer', 'production', 'admin', 1, ARRAY['admin']::TEXT[], ARRAY[]::TEXT[], ARRAY[]::TEXT[]),
('system.session_timeout', 'Session Timeout', 'User session timeout in minutes', 'system_settings', '1440', 'integer', 'production', 'admin', 1, ARRAY['admin']::TEXT[], ARRAY[]::TEXT[], ARRAY[]::TEXT[]),
('system.maintenance_mode', 'Maintenance Mode', 'Enable maintenance mode for system updates', 'system_settings', 'false', 'boolean', 'production', 'admin', 1, ARRAY['admin']::TEXT[], ARRAY[]::TEXT[], ARRAY[]::TEXT[]),

-- Environment Configuration
('env.database_pool_size', 'Database Pool Size', 'Number of database connections in pool', 'environment_config', '20', 'integer', 'production', 'admin', 2, ARRAY['admin']::TEXT[], ARRAY[]::TEXT[], ARRAY[]::TEXT[]),
('env.cache_ttl', 'Cache TTL', 'Cache time-to-live in seconds', 'environment_config', '3600', 'integer', 'production', 'admin', 2, ARRAY['admin']::TEXT[], ARRAY[]::TEXT[], ARRAY[]::TEXT[]),
('env.log_level', 'Log Level', 'Application logging level', 'environment_config', 'info', 'string', 'production', 'admin', 2, ARRAY['admin']::TEXT[], ARRAY[]::TEXT[], ARRAY[]::TEXT[]),

-- Security Policies
('security.password_min_length', 'Password Minimum Length', 'Minimum password length requirement', 'security_policies', '8', 'integer', 'production', 'admin', 1, ARRAY['admin']::TEXT[], ARRAY[]::TEXT[], ARRAY[]::TEXT[]),
('security.session_encryption', 'Session Encryption', 'Enable session data encryption', 'security_policies', 'true', 'boolean', 'production', 'admin', 1, ARRAY['admin']::TEXT[], ARRAY[]::TEXT[], ARRAY[]::TEXT[]),
('security.rate_limit_requests', 'Rate Limit Requests', 'Maximum requests per minute per user', 'security_policies', '100', 'integer', 'production', 'admin', 2, ARRAY['admin']::TEXT[], ARRAY[]::TEXT[], ARRAY[]::TEXT[]),

-- Performance Tuning
('performance.max_concurrent_generations', 'Max Concurrent Generations', 'Maximum number of concurrent AI generations', 'performance_tuning', '5', 'integer', 'production', 'admin', 2, ARRAY['admin']::TEXT[], ARRAY[]::TEXT[], ARRAY[]::TEXT[]),
('performance.cache_enabled', 'Cache Enabled', 'Enable response caching for performance', 'performance_tuning', 'true', 'boolean', 'production', 'admin', 2, ARRAY['admin']::TEXT[], ARRAY[]::TEXT[], ARRAY[]::TEXT[]),
('performance.batch_size', 'Batch Processing Size', 'Number of items processed in batch operations', 'performance_tuning', '50', 'integer', 'production', 'admin', 3, ARRAY['admin']::TEXT[], ARRAY[]::TEXT[], ARRAY[]::TEXT[]),

-- Integration Configuration
('integration.openai_api_key', 'OpenAI API Key', 'OpenAI API key for AI generation', 'integration_config', '', 'string', 'production', 'admin', 1, ARRAY['admin']::TEXT[], ARRAY[]::TEXT[], ARRAY[]::TEXT[]),
('integration.stripe_webhook_secret', 'Stripe Webhook Secret', 'Stripe webhook verification secret', 'integration_config', '', 'string', 'production', 'admin', 1, ARRAY['admin']::TEXT[], ARRAY[]::TEXT[], ARRAY[]::TEXT[]),
('integration.smtp_settings', 'SMTP Settings', 'Email server configuration', 'integration_config', '{"host": "smtp.gmail.com", "port": 587}', 'json', 'production', 'admin', 2, ARRAY['admin']::TEXT[], ARRAY[]::TEXT[], ARRAY[]::TEXT[]),

-- Billing Configuration
('billing.currency', 'Billing Currency', 'Default currency for billing', 'billing_config', 'USD', 'string', 'production', 'admin', 1, ARRAY['admin']::TEXT[], ARRAY[]::TEXT[], ARRAY[]::TEXT[]),
('billing.tax_rate', 'Tax Rate', 'Default tax rate percentage', 'billing_config', '0.00', 'decimal', 'production', 'admin', 2, ARRAY['admin']::TEXT[], ARRAY[]::TEXT[], ARRAY[]::TEXT[]),
('billing.grace_period_days', 'Grace Period Days', 'Days after billing failure before suspension', 'billing_config', '7', 'integer', 'production', 'admin', 2, ARRAY['admin']::TEXT[], ARRAY[]::TEXT[], ARRAY[]::TEXT[]),

-- User Experience
('ux.default_theme', 'Default Theme', 'Default user interface theme', 'user_experience', 'light', 'string', 'production', 'admin', 2, ARRAY['admin']::TEXT[], ARRAY[]::TEXT[], ARRAY[]::TEXT[]),
('ux.show_tutorials', 'Show Tutorials', 'Display tutorial tooltips for new users', 'user_experience', 'true', 'boolean', 'production', 'admin', 3, ARRAY['admin']::TEXT[], ARRAY[]::TEXT[], ARRAY[]::TEXT[]),
('ux.auto_save_interval', 'Auto-save Interval', 'Auto-save content every N seconds', 'user_experience', '30', 'integer', 'production', 'admin', 2, ARRAY['admin']::TEXT[], ARRAY[]::TEXT[], ARRAY[]::TEXT[]),

-- Monitoring Configuration
('monitoring.health_check_interval', 'Health Check Interval', 'System health check frequency in minutes', 'monitoring_config', '5', 'integer', 'production', 'admin', 1, ARRAY['admin']::TEXT[], ARRAY[]::TEXT[], ARRAY[]::TEXT[]),
('monitoring.alert_threshold', 'Alert Threshold', 'Performance threshold for alerts', 'monitoring_config', '80', 'integer', 'production', 'admin', 2, ARRAY['admin']::TEXT[], ARRAY[]::TEXT[], ARRAY[]::TEXT[]),
('monitoring.log_retention_days', 'Log Retention Days', 'Number of days to retain log files', 'monitoring_config', '30', 'integer', 'production', 'admin', 2, ARRAY['admin']::TEXT[], ARRAY[]::TEXT[], ARRAY[]::TEXT[]);

-- ========================================
-- VERIFICATION
-- ========================================

-- Verify table creation
SELECT 
    '✅ System Config Table Created Successfully' as status,
    COUNT(*) as total_configs,
    COUNT(CASE WHEN is_active = true THEN 1 END) as active_configs
FROM system_config;
