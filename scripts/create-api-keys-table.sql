-- 🗄️ **Phase 6: API Keys Table - AutoWriter API Management & Access Control**
-- This table manages API keys, rate limiting, and access control for external integrations

-- ========================================
-- TABLE CREATION
-- ========================================

-- Drop existing table and dependencies
DROP TABLE IF EXISTS api_keys CASCADE;

-- Create the api_keys table
CREATE TABLE api_keys (
    -- Primary identification
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    
    -- API key metadata
    key_name VARCHAR(255) NOT NULL,
    key_description TEXT,
    key_type VARCHAR(100) NOT NULL CHECK (key_type IN (
        'user_api', 'service_account', 'webhook', 'integration', 'admin', 'temporary', 'test'
    )),
    key_category VARCHAR(100) NOT NULL CHECK (key_category IN (
        'content_generation', 'analytics', 'billing', 'user_management', 'system_admin', 'third_party', 'custom'
    )),
    
    -- Key generation and management
    api_key_hash VARCHAR(255) NOT NULL UNIQUE,
    api_key_prefix VARCHAR(16) NOT NULL,
    key_secret_hash VARCHAR(255),
    key_salt VARCHAR(255),
    
    -- User and ownership
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
    created_by UUID REFERENCES auth.users(id) ON DELETE CASCADE,
    owned_by_organization VARCHAR(255),
    
    -- Access control and permissions
    permissions JSONB DEFAULT '{}',
    allowed_ips INET[],
    allowed_domains TEXT[],
    allowed_user_agents TEXT[],
    access_level VARCHAR(50) DEFAULT 'standard' CHECK (access_level IN (
        'readonly', 'standard', 'elevated', 'admin', 'system'
    )),
    
    -- Rate limiting and quotas
    rate_limit_per_minute INTEGER DEFAULT 100,
    rate_limit_per_hour INTEGER DEFAULT 1000,
    rate_limit_per_day INTEGER DEFAULT 10000,
    quota_monthly_requests INTEGER DEFAULT 100000,
    quota_monthly_tokens INTEGER DEFAULT 1000000,
    
    -- Usage tracking
    total_requests BIGINT DEFAULT 0,
    total_tokens_used BIGINT DEFAULT 0,
    requests_this_month INTEGER DEFAULT 0,
    tokens_used_this_month INTEGER DEFAULT 0,
    last_request_at TIMESTAMP WITH TIME ZONE,
    last_token_usage_at TIMESTAMP WITH TIME ZONE,
    
    -- Security and monitoring
    is_active BOOLEAN DEFAULT true,
    is_revoked BOOLEAN DEFAULT false,
    revoked_at TIMESTAMP WITH TIME ZONE,
    revoked_reason TEXT,
    revoked_by UUID REFERENCES auth.users(id) ON DELETE SET NULL,
    
    -- Expiration and rotation
    expires_at TIMESTAMP WITH TIME ZONE,
    rotation_enabled BOOLEAN DEFAULT false,
    rotation_interval_days INTEGER DEFAULT 90,
    last_rotated_at TIMESTAMP WITH TIME ZONE,
    next_rotation_at TIMESTAMP WITH TIME ZONE,
    
    -- Audit and compliance
    audit_enabled BOOLEAN DEFAULT true,
    compliance_tags TEXT[] DEFAULT '{}',
    data_classification VARCHAR(50) DEFAULT 'internal' CHECK (data_classification IN (
        'public', 'internal', 'confidential', 'restricted'
    )),
    
    -- Integration and webhook settings
    webhook_url VARCHAR(500),
    webhook_secret VARCHAR(255),
    webhook_events TEXT[],
    integration_config JSONB DEFAULT '{}',
    
    -- Performance and monitoring
    response_time_threshold_ms INTEGER DEFAULT 5000,
    error_rate_threshold DECIMAL(5,2) DEFAULT 5.0,
    health_check_enabled BOOLEAN DEFAULT false,
    health_check_interval_minutes INTEGER DEFAULT 15,
    last_health_check TIMESTAMP WITH TIME ZONE,
    health_status VARCHAR(50) DEFAULT 'unknown' CHECK (health_status IN ('healthy', 'warning', 'error', 'unknown')),
    
    -- Billing and cost tracking
    cost_per_request DECIMAL(10,6) DEFAULT 0.001,
    cost_per_token DECIMAL(10,6) DEFAULT 0.000001,
    monthly_cost_limit DECIMAL(10,2),
    billing_account_id VARCHAR(255),
    
    -- Timestamps
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    
    -- Constraints
    CONSTRAINT api_keys_rate_limit_check CHECK (
        rate_limit_per_minute > 0 AND
        rate_limit_per_hour > 0 AND
        rate_limit_per_day > 0
    ),
    CONSTRAINT api_keys_quota_check CHECK (
        quota_monthly_requests > 0 AND
        quota_monthly_tokens > 0
    ),
    CONSTRAINT api_keys_expiration_check CHECK (
        expires_at IS NULL OR expires_at > created_at
    ),
    CONSTRAINT api_keys_rotation_check CHECK (
        rotation_interval_days >= 1 AND rotation_interval_days <= 365
    )
);

-- ========================================
-- INDEXES FOR PERFORMANCE
-- ========================================

-- Primary lookup indexes
CREATE INDEX idx_api_keys_user_id ON api_keys(user_id);
CREATE INDEX idx_api_keys_created_by ON api_keys(created_by);
CREATE INDEX idx_api_keys_key_type ON api_keys(key_type);
CREATE INDEX idx_api_keys_key_category ON api_keys(key_category);
CREATE INDEX idx_api_keys_active ON api_keys(is_active);

-- Security and access indexes
CREATE INDEX idx_api_keys_hash ON api_keys(api_key_hash);
CREATE INDEX idx_api_keys_prefix ON api_keys(api_key_prefix);
CREATE INDEX idx_api_keys_access_level ON api_keys(access_level);
CREATE INDEX idx_api_keys_allowed_ips ON api_keys USING GIN(allowed_ips);

-- Rate limiting and quota indexes
CREATE INDEX idx_api_keys_rate_limit ON api_keys(rate_limit_per_minute, rate_limit_per_hour, rate_limit_per_day);
CREATE INDEX idx_api_keys_quota ON api_keys(quota_monthly_requests, quota_monthly_tokens);
CREATE INDEX idx_api_keys_usage ON api_keys(total_requests, total_tokens_used);

-- Monitoring and health indexes
CREATE INDEX idx_api_keys_health ON api_keys(health_status, last_health_check);
CREATE INDEX idx_api_keys_last_request ON api_keys(last_request_at);
CREATE INDEX idx_api_keys_expiration ON api_keys(expires_at);

-- Search and filtering indexes
CREATE INDEX idx_api_keys_name_search ON api_keys USING GIN(to_tsvector('english', key_name));
CREATE INDEX idx_api_keys_description_search ON api_keys USING GIN(to_tsvector('english', key_description));
CREATE INDEX idx_api_keys_permissions_search ON api_keys USING GIN(permissions);
CREATE INDEX idx_api_keys_compliance_search ON api_keys USING GIN(compliance_tags);

-- Composite indexes for common queries
CREATE INDEX idx_api_keys_user_type ON api_keys(user_id, key_type, is_active);
CREATE INDEX idx_api_keys_category_active ON api_keys(key_category, is_active, access_level);
CREATE INDEX idx_api_keys_usage_monitoring ON api_keys(requests_this_month, tokens_used_this_month, quota_monthly_requests);

-- ========================================
-- ROW LEVEL SECURITY (RLS)
-- ========================================

-- Enable RLS
ALTER TABLE api_keys ENABLE ROW LEVEL SECURITY;

-- Policy 1: Users can view their own API keys
CREATE POLICY "Users can view own API keys" ON api_keys
    FOR SELECT USING (
        auth.uid() = user_id OR
        auth.uid() = created_by OR
        (SELECT email FROM auth.users WHERE id = auth.uid()) = 'anlouis4@gmail.com'
    );

-- Policy 2: Users can create API keys for themselves
CREATE POLICY "Users can create own API keys" ON api_keys
    FOR INSERT WITH CHECK (
        auth.uid() = user_id OR
        (SELECT email FROM auth.users WHERE id = auth.uid()) = 'anlouis4@gmail.com'
    );

-- Policy 3: Users can update their own API keys
CREATE POLICY "Users can update own API keys" ON api_keys
    FOR UPDATE USING (
        auth.uid() = user_id OR
        auth.uid() = created_by OR
        (SELECT email FROM auth.users WHERE id = auth.uid()) = 'anlouis4@gmail.com'
    );

-- Policy 4: Users can delete their own API keys
CREATE POLICY "Users can delete own API keys" ON api_keys
    FOR DELETE USING (
        auth.uid() = user_id OR
        auth.uid() = created_by OR
        (SELECT email FROM auth.users WHERE id = auth.uid()) = 'anlouis4@gmail.com'
    );

-- ========================================
-- TRIGGER FUNCTIONS
-- ========================================

-- Function to update updated_at timestamp
CREATE OR REPLACE FUNCTION update_api_keys_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Function to validate API key permissions
CREATE OR REPLACE FUNCTION validate_api_key_permissions()
RETURNS TRIGGER AS $$
BEGIN
    -- Ensure permissions are valid JSON
    IF NEW.permissions IS NOT NULL AND jsonb_typeof(NEW.permissions) != 'object' THEN
        RAISE EXCEPTION 'Permissions must be a valid JSON object';
    END IF;
    
    -- Validate access level permissions
    IF NEW.access_level = 'readonly' THEN
        IF NEW.permissions ? 'write' OR NEW.permissions ? 'delete' THEN
            RAISE EXCEPTION 'Readonly keys cannot have write or delete permissions';
        END IF;
    END IF;
    
    -- Validate rate limits
    IF NEW.rate_limit_per_minute > NEW.rate_limit_per_hour THEN
        RAISE EXCEPTION 'Rate limit per minute cannot exceed rate limit per hour';
    END IF;
    
    IF NEW.rate_limit_per_hour > NEW.rate_limit_per_day THEN
        RAISE EXCEPTION 'Rate limit per hour cannot exceed rate limit per day';
    END IF;
    
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Function to calculate next rotation date
CREATE OR REPLACE FUNCTION calculate_next_rotation_date()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.rotation_enabled = true AND NEW.rotation_interval_days IS NOT NULL THEN
        NEW.next_rotation_at := COALESCE(NEW.last_rotated_at, NEW.created_at) + 
                               (NEW.rotation_interval_days || ' days')::INTERVAL;
    ELSE
        NEW.next_rotation_at := NULL;
    END IF;
    
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Function to reset monthly usage counters
CREATE OR REPLACE FUNCTION reset_monthly_api_usage()
RETURNS INTEGER AS $$
DECLARE
    reset_count INTEGER;
BEGIN
    UPDATE api_keys 
    SET 
        requests_this_month = 0,
        tokens_used_this_month = 0,
        updated_at = NOW()
    WHERE is_active = true;
    
    GET DIAGNOSTICS reset_count = ROW_COUNT;
    
    RETURN reset_count;
END;
$$ LANGUAGE plpgsql;

-- ========================================
-- TRIGGERS
-- ========================================

-- Trigger for updated_at
CREATE TRIGGER trigger_api_keys_updated_at
    BEFORE UPDATE ON api_keys
    FOR EACH ROW
    EXECUTE FUNCTION update_api_keys_updated_at();

-- Trigger for permission validation
CREATE TRIGGER trigger_api_keys_permissions
    BEFORE INSERT OR UPDATE ON api_keys
    FOR EACH ROW
    EXECUTE FUNCTION validate_api_key_permissions();

-- Trigger for rotation date calculation
CREATE TRIGGER trigger_api_keys_rotation
    BEFORE INSERT OR UPDATE ON api_keys
    FOR EACH ROW
    EXECUTE FUNCTION calculate_next_rotation_date();

-- ========================================
-- HELPER FUNCTIONS
-- ========================================

-- Function to generate API key hash
CREATE OR REPLACE FUNCTION generate_api_key_hash(
    p_api_key TEXT,
    p_salt TEXT DEFAULT NULL
)
RETURNS TEXT AS $$
DECLARE
    key_salt TEXT;
    key_hash TEXT;
BEGIN
    -- Generate salt if not provided
    key_salt := COALESCE(p_salt, encode(gen_random_bytes(32), 'hex'));
    
    -- Generate hash (in production, use proper cryptographic hashing)
    key_hash := encode(hmac(p_api_key, key_salt, 'sha256'), 'hex');
    
    RETURN key_hash;
END;
$$ LANGUAGE plpgsql;

-- Function to validate API key
CREATE OR REPLACE FUNCTION validate_api_key(
    p_api_key_hash TEXT,
    p_allowed_ips INET[] DEFAULT NULL,
    p_client_ip INET DEFAULT NULL
)
RETURNS TABLE (
    is_valid BOOLEAN,
    key_id UUID,
    user_id UUID,
    permissions JSONB,
    access_level VARCHAR(50),
    rate_limit_per_minute INTEGER,
    rate_limit_per_hour INTEGER,
    rate_limit_per_day INTEGER
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        ak.is_active AND NOT ak.is_revoked AND (ak.expires_at IS NULL OR ak.expires_at > NOW()) as is_valid,
        ak.id,
        ak.user_id,
        ak.permissions,
        ak.access_level,
        ak.rate_limit_per_minute,
        ak.rate_limit_per_hour,
        ak.rate_limit_per_day
    FROM api_keys ak
    WHERE ak.api_key_hash = p_api_key_hash
    AND (p_allowed_ips IS NULL OR p_client_ip = ANY(ak.allowed_ips) OR array_length(ak.allowed_ips, 1) IS NULL);
END;
$$ LANGUAGE plpgsql;

-- Function to check rate limit
CREATE OR REPLACE FUNCTION check_api_rate_limit(
    p_key_id UUID,
    p_request_type VARCHAR(50) DEFAULT 'standard'
)
RETURNS BOOLEAN AS $$
DECLARE
    current_requests INTEGER;
    rate_limit INTEGER;
    can_proceed BOOLEAN;
BEGIN
    -- Get current request count for this minute
    SELECT COUNT(*) INTO current_requests
    FROM audit_logs
    WHERE affected_resource_type = 'api_key'
    AND affected_resource_id = p_key_id
    AND event_type = 'api_access'
    AND created_at > NOW() - INTERVAL '1 minute';
    
    -- Get rate limit based on request type
    SELECT 
        CASE p_request_type
            WHEN 'standard' THEN rate_limit_per_minute
            WHEN 'heavy' THEN rate_limit_per_minute / 2
            ELSE rate_limit_per_minute
        END INTO rate_limit
    FROM api_keys
    WHERE id = p_key_id;
    
    can_proceed := current_requests < rate_limit;
    
    RETURN can_proceed;
END;
$$ LANGUAGE plpgsql;

-- Function to increment API usage
CREATE OR REPLACE FUNCTION increment_api_usage(
    p_key_id UUID,
    p_requests INTEGER DEFAULT 1,
    p_tokens INTEGER DEFAULT 0
)
RETURNS BOOLEAN AS $$
DECLARE
    update_success BOOLEAN;
BEGIN
    UPDATE api_keys 
    SET 
        total_requests = total_requests + p_requests,
        total_tokens_used = total_tokens_used + p_tokens,
        requests_this_month = requests_this_month + p_requests,
        tokens_used_this_month = tokens_used_this_month + p_tokens,
        last_request_at = NOW(),
        last_token_usage_at = CASE WHEN p_tokens > 0 THEN NOW() ELSE last_token_usage_at END,
        updated_at = NOW()
    WHERE id = p_key_id;
    
    GET DIAGNOSTICS update_success = ROW_COUNT;
    
    RETURN update_success > 0;
END;
$$ LANGUAGE plpgsql;

-- Function to get API key statistics
CREATE OR REPLACE FUNCTION get_api_key_statistics(
    p_user_id UUID DEFAULT NULL
)
RETURNS TABLE (
    total_keys BIGINT,
    active_keys BIGINT,
    revoked_keys BIGINT,
    total_requests BIGINT,
    total_tokens BIGINT,
    monthly_requests BIGINT,
    monthly_tokens BIGINT
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        COUNT(*) as total_keys,
        COUNT(*) FILTER (WHERE is_active = true) as active_keys,
        COUNT(*) FILTER (WHERE is_revoked = true) as revoked_keys,
        COALESCE(SUM(total_requests), 0) as total_requests,
        COALESCE(SUM(total_tokens_used), 0) as total_tokens,
        COALESCE(SUM(requests_this_month), 0) as monthly_requests,
        COALESCE(SUM(tokens_used_this_month), 0) as monthly_tokens
    FROM api_keys
    WHERE (p_user_id IS NULL OR user_id = p_user_id);
END;
$$ LANGUAGE plpgsql;

-- Function to rotate API key
CREATE OR REPLACE FUNCTION rotate_api_key(
    p_key_id UUID,
    p_new_api_key TEXT,
    p_rotated_by UUID
)
RETURNS BOOLEAN AS $$
DECLARE
    rotation_success BOOLEAN;
    new_hash TEXT;
    new_prefix TEXT;
BEGIN
    -- Generate new hash and prefix
    new_hash := generate_api_key_hash(p_new_api_key);
    new_prefix := substring(p_new_api_key from 1 for 16);
    
    -- Update the API key
    UPDATE api_keys 
    SET 
        api_key_hash = new_hash,
        api_key_prefix = new_prefix,
        last_rotated_at = NOW(),
        next_rotation_at = CASE 
            WHEN rotation_enabled = true AND rotation_interval_days IS NOT NULL 
            THEN NOW() + (rotation_interval_days || ' days')::INTERVAL
            ELSE NULL
        END,
        updated_at = NOW()
    WHERE id = p_key_id;
    
    GET DIAGNOSTICS rotation_success = ROW_COUNT;
    
    RETURN rotation_success > 0;
END;
$$ LANGUAGE plpgsql;

-- ========================================
-- SAMPLE DATA
-- ========================================

-- Insert sample API keys for admin user
INSERT INTO api_keys (
    key_name,
    key_description,
    key_type,
    key_category,
    api_key_hash,
    api_key_prefix,
    user_id,
    created_by,
    permissions,
    access_level,
    rate_limit_per_minute,
    rate_limit_per_hour,
    rate_limit_per_day,
    quota_monthly_requests,
    quota_monthly_tokens,
    compliance_tags,
    data_classification,
    webhook_url,
    webhook_events,
    integration_config
) VALUES 
(
    'Admin Content Generation API',
    'Full access API key for content generation and management',
    'admin',
    'content_generation',
    generate_api_key_hash('ak_live_admin_content_gen_2024'),
    'ak_live_admin',
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    '{"read": true, "write": true, "delete": true, "admin": true}'::jsonb,
    'admin',
    1000,
    50000,
    1000000,
    1000000,
    10000000,
    ARRAY['admin', 'content', 'full_access'],
    'confidential',
    'https://webhook.site/admin-content',
    ARRAY['content.created', 'content.updated', 'content.deleted'],
    '{"model": "gpt-4", "max_tokens": 4000}'::jsonb
),
(
    'User Analytics API',
    'Standard API key for user analytics and reporting',
    'user_api',
    'analytics',
    generate_api_key_hash('ak_live_user_analytics_2024'),
    'ak_live_user',
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    '{"read": true, "write": false, "delete": false}'::jsonb,
    'standard',
    100,
    5000,
    100000,
    100000,
    1000000,
    ARRAY['user', 'analytics', 'readonly'],
    'internal',
    NULL,
    ARRAY[]::TEXT[],
    '{"metrics": ["page_views", "engagement", "conversion"]}'::jsonb
),
(
    'Webhook Integration Key',
    'API key for webhook integrations and third-party services',
    'webhook',
    'third_party',
    generate_api_key_hash('ak_live_webhook_integration_2024'),
    'ak_live_web',
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    '{"read": true, "write": true, "delete": false}'::jsonb,
    'elevated',
    500,
    25000,
    500000,
    500000,
    5000000,
    ARRAY['webhook', 'integration', 'third_party'],
    'internal',
    'https://webhook.site/autowriter-integration',
    ARRAY['user.registered', 'content.generated', 'billing.updated'],
    '{"retry_attempts": 3, "timeout_seconds": 30}'::jsonb
),
(
    'Test Development Key',
    'Development and testing API key with limited permissions',
    'test',
    'custom',
    generate_api_key_hash('ak_test_dev_key_2024'),
    'ak_test_dev',
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    '{"read": true, "write": true, "delete": false}'::jsonb,
    'standard',
    50,
    1000,
    10000,
    10000,
    100000,
    ARRAY['test', 'development', 'limited'],
    'internal',
    NULL,
    ARRAY[]::TEXT[],
    '{"environment": "development", "debug_mode": true}'::jsonb
),
(
    'Service Account Key',
    'Service account API key for automated processes',
    'service_account',
    'system_admin',
    generate_api_key_hash('ak_service_account_2024'),
    'ak_service',
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    '{"read": true, "write": true, "delete": true, "system": true}'::jsonb,
    'system',
    2000,
    100000,
    2000000,
    2000000,
    20000000,
    ARRAY['service', 'system', 'automation'],
    'restricted',
    NULL,
    ARRAY[]::TEXT[],
    '{"automated": true, "batch_processing": true}'::jsonb
);

-- ========================================
-- GRANTS AND PERMISSIONS
-- ========================================

-- Grant permissions to authenticated users
GRANT SELECT, INSERT, UPDATE, DELETE ON api_keys TO authenticated;
GRANT ALL ON api_keys TO service_role;

-- Grant permissions on sequences
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO authenticated;

-- ========================================
-- FINAL VERIFICATION
-- ========================================

-- Verify table creation
SELECT '✅ API keys table created successfully!' as status;

-- Verify sample data
SELECT 
    'Sample data inserted:' as info,
    COUNT(*) as api_key_count
FROM api_keys;

-- Verify RLS policies
SELECT 
    'RLS policies created:' as info,
    COUNT(*) as policy_count
FROM pg_policies 
WHERE tablename = 'api_keys';

-- Verify triggers
SELECT 
    'Triggers created:' as info,
    COUNT(*) as trigger_count
FROM information_schema.triggers 
WHERE event_object_table = 'api_keys';

-- Verify functions
SELECT 
    'Helper functions created:' as info,
    COUNT(*) as function_count
FROM information_schema.routines 
WHERE routine_name LIKE '%api%';

-- ========================================
-- USAGE EXAMPLES
-- ========================================

-- Example 1: Validate an API key
-- SELECT * FROM validate_api_key('api_key_hash_here', ARRAY['192.168.1.1']::inet[], '192.168.1.1'::inet);

-- Example 2: Check rate limit
-- SELECT check_api_rate_limit('key-uuid', 'standard');

-- Example 3: Increment API usage
-- SELECT increment_api_usage('key-uuid', 1, 150);

-- Example 4: Get API key statistics
-- SELECT * FROM get_api_key_statistics('user-uuid');

-- Example 5: Rotate an API key
-- SELECT rotate_api_key('key-uuid', 'new_api_key_here', 'user-uuid');

-- Example 6: Reset monthly usage (run monthly)
-- SELECT reset_monthly_api_usage();
