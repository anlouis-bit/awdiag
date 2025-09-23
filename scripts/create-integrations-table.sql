-- 🗄️ **Phase 4: Integrations Table**
-- This table manages third-party service connections, API credentials, and platform integrations

-- Drop existing table if it exists (this will also drop any associated policies)
DROP TABLE IF EXISTS integrations CASCADE;

-- Create the integrations table
CREATE TABLE integrations (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
    
    -- Integration Details
    integration_name TEXT NOT NULL,
    integration_type TEXT NOT NULL, -- 'social_media', 'cms', 'analytics', 'email', 'storage', 'ai_service'
    provider_name TEXT NOT NULL, -- 'WordPress', 'HubSpot', 'Mailchimp', 'Google Analytics', 'Dropbox', 'OpenAI'
    provider_url TEXT,
    
    -- Connection Status
    connection_status TEXT NOT NULL DEFAULT 'disconnected', -- 'disconnected', 'connecting', 'connected', 'failed', 'expired'
    last_sync_at TIMESTAMP WITH TIME ZONE,
    last_sync_status TEXT, -- 'success', 'partial', 'failed'
    sync_frequency TEXT DEFAULT 'manual', -- 'manual', 'hourly', 'daily', 'weekly'
    
    -- Authentication & Credentials
    auth_method TEXT NOT NULL, -- 'api_key', 'oauth2', 'username_password', 'webhook'
    credentials_encrypted JSONB, -- Encrypted API keys, tokens, etc.
    oauth_token JSONB, -- OAuth access/refresh tokens
    token_expires_at TIMESTAMP WITH TIME ZONE,
    
    -- Configuration & Settings
    config_settings JSONB, -- Integration-specific configuration
    webhook_url TEXT, -- For webhook-based integrations
    webhook_secret TEXT, -- Webhook verification secret
    
    -- Usage & Limits
    api_calls_today INTEGER DEFAULT 0,
    api_calls_limit INTEGER, -- Daily API call limit
    rate_limit_reset_at TIMESTAMP WITH TIME ZONE,
    
    -- Error Handling
    last_error TEXT,
    error_count INTEGER DEFAULT 0,
    last_error_at TIMESTAMP WITH TIME ZONE,
    
    -- Content Sync
    content_sync_enabled BOOLEAN DEFAULT false,
    auto_publish BOOLEAN DEFAULT false,
    sync_direction TEXT DEFAULT 'bidirectional', -- 'inbound', 'outbound', 'bidirectional'
    
    -- Metadata
    description TEXT,
    tags TEXT[], -- Array of tags for categorization
    metadata JSONB, -- Flexible additional data
    
    -- Timestamps
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    connected_at TIMESTAMP WITH TIME ZONE,
    
    -- Constraints
    CONSTRAINT valid_integration_type CHECK (integration_type IN ('social_media', 'cms', 'analytics', 'email', 'storage', 'ai_service')),
    CONSTRAINT valid_connection_status CHECK (connection_status IN ('disconnected', 'connecting', 'connected', 'failed', 'expired')),
    CONSTRAINT valid_auth_method CHECK (auth_method IN ('api_key', 'oauth2', 'username_password', 'webhook')),
    CONSTRAINT valid_sync_direction CHECK (sync_direction IN ('inbound', 'outbound', 'bidirectional'))
);

-- Create indexes for performance
CREATE INDEX idx_integrations_user_id ON integrations(user_id);
CREATE INDEX idx_integrations_type ON integrations(integration_type);
CREATE INDEX idx_integrations_provider ON integrations(provider_name);
CREATE INDEX idx_integrations_status ON integrations(connection_status);
CREATE INDEX idx_integrations_created_at ON integrations(created_at);
CREATE INDEX idx_integrations_last_sync ON integrations(last_sync_at);
CREATE INDEX idx_integrations_tags ON integrations USING GIN(tags);

-- Enable Row Level Security
ALTER TABLE integrations ENABLE ROW LEVEL SECURITY;

-- Create RLS policies
CREATE POLICY "Users can view their own integrations" ON integrations
    FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own integrations" ON integrations
    FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update their own integrations" ON integrations
    FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "Users can delete their own integrations" ON integrations
    FOR DELETE USING (auth.uid() = user_id);

CREATE POLICY "Admins can view all integrations" ON integrations
    FOR ALL USING (
        EXISTS (
            SELECT 1 FROM auth.users 
            WHERE auth.users.id = auth.uid() 
            AND auth.users.email = 'anlouis4@gmail.com'
        )
    );

-- Create trigger function for updated_at
CREATE OR REPLACE FUNCTION update_integration_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Create trigger
CREATE TRIGGER integration_updated_at_trigger
    BEFORE UPDATE ON integrations
    FOR EACH ROW
    EXECUTE FUNCTION update_integration_updated_at();

-- Create function to check API rate limits
CREATE OR REPLACE FUNCTION check_api_rate_limit(p_integration_id UUID)
RETURNS BOOLEAN AS $$
DECLARE
    current_calls INTEGER;
    call_limit INTEGER;
    reset_time TIMESTAMP WITH TIME ZONE;
BEGIN
    SELECT api_calls_today, api_calls_limit, rate_limit_reset_at
    INTO current_calls, call_limit, reset_time
    FROM integrations
    WHERE id = p_integration_id;
    
    -- Reset counter if it's a new day
    IF reset_time IS NULL OR reset_time < NOW() THEN
        UPDATE integrations 
        SET api_calls_today = 0, rate_limit_reset_at = NOW() + INTERVAL '1 day'
        WHERE id = p_integration_id;
        RETURN true;
    END IF;
    
    -- Check if under limit
    IF call_limit IS NULL OR current_calls < call_limit THEN
        RETURN true;
    END IF;
    
    RETURN false;
END;
$$ LANGUAGE plpgsql;

-- Create function to increment API call count
CREATE OR REPLACE FUNCTION increment_api_calls(p_integration_id UUID)
RETURNS INTEGER AS $$
DECLARE
    new_count INTEGER;
BEGIN
    UPDATE integrations 
    SET api_calls_today = api_calls_today + 1
    WHERE id = p_integration_id;
    
    SELECT api_calls_today INTO new_count
    FROM integrations
    WHERE id = p_integration_id;
    
    RETURN new_count;
END;
$$ LANGUAGE plpgsql;

-- Create function to test integration connection
CREATE OR REPLACE FUNCTION test_integration_connection(p_integration_id UUID)
RETURNS TEXT AS $$
DECLARE
    integration_record integrations%ROWTYPE;
    test_result TEXT;
BEGIN
    SELECT * INTO integration_record
    FROM integrations
    WHERE id = p_integration_id;
    
    -- Simulate connection test (in real implementation, this would make actual API calls)
    IF integration_record.connection_status = 'connected' THEN
        test_result := 'Connection test successful';
        
        -- Update last sync time
        UPDATE integrations 
        SET last_sync_at = NOW(), last_sync_status = 'success'
        WHERE id = p_integration_id;
    ELSE
        test_result := 'Connection test failed - integration not connected';
        
        -- Update error count
        UPDATE integrations 
        SET last_error = test_result, error_count = error_count + 1, last_error_at = NOW()
        WHERE id = p_integration_id;
    END IF;
    
    RETURN test_result;
END;
$$ LANGUAGE plpgsql;

-- Insert sample integration data
INSERT INTO integrations (
    user_id,
    integration_name,
    integration_type,
    provider_name,
    provider_url,
    connection_status,
    auth_method,
    description,
    tags,
    content_sync_enabled,
    auto_publish
) VALUES 
(
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    'WordPress Blog',
    'cms',
    'WordPress',
    'https://wordpress.com',
    'connected',
    'api_key',
    'Connect to WordPress blog for automatic content publishing',
    ARRAY['wordpress', 'cms', 'blog', 'publishing'],
    true,
    true
),
(
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    'LinkedIn Company Page',
    'social_media',
    'LinkedIn',
    'https://linkedin.com',
    'connected',
    'oauth2',
    'Share content directly to LinkedIn company page',
    ARRAY['linkedin', 'social', 'company', 'sharing'],
    true,
    false
),
(
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    'Google Analytics',
    'analytics',
    'Google',
    'https://analytics.google.com',
    'connected',
    'oauth2',
    'Track content performance and user engagement',
    ARRAY['google', 'analytics', 'tracking', 'performance'],
    false,
    false
),
(
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    'Mailchimp Newsletter',
    'email',
    'Mailchimp',
    'https://mailchimp.com',
    'disconnected',
    'api_key',
    'Send newsletters and email campaigns',
    ARRAY['mailchimp', 'email', 'newsletter', 'campaigns'],
    false,
    false
),
(
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    'Dropbox Storage',
    'storage',
    'Dropbox',
    'https://dropbox.com',
    'connecting',
    'oauth2',
    'Store and backup generated content files',
    ARRAY['dropbox', 'storage', 'backup', 'files'],
    false,
    false
);

-- Create integration logs table for tracking sync activities
CREATE TABLE integration_logs (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    integration_id UUID REFERENCES integrations(id) ON DELETE CASCADE,
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
    
    -- Log Details
    log_type TEXT NOT NULL, -- 'sync', 'error', 'auth', 'config', 'test'
    log_level TEXT NOT NULL DEFAULT 'info', -- 'debug', 'info', 'warning', 'error', 'critical'
    message TEXT NOT NULL,
    
    -- Operation Details
    operation TEXT, -- 'create', 'update', 'delete', 'sync', 'auth'
    content_id UUID, -- References content_history.id or drafts.id
    content_type TEXT,
    
    -- Technical Details
    request_data JSONB, -- Request payload
    response_data JSONB, -- Response data
    error_details JSONB, -- Error information
    
    -- Timestamps
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create indexes for logs
CREATE INDEX idx_integration_logs_integration_id ON integration_logs(integration_id);
CREATE INDEX idx_integration_logs_user_id ON integration_logs(user_id);
CREATE INDEX idx_integration_logs_type ON integration_logs(log_type);
CREATE INDEX idx_integration_logs_level ON integration_logs(log_level);
CREATE INDEX idx_integration_logs_created_at ON integration_logs(created_at);

-- Enable RLS on logs
ALTER TABLE integration_logs ENABLE ROW LEVEL SECURITY;

-- Create RLS policies for logs
CREATE POLICY "Users can view their own integration logs" ON integration_logs
    FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "System can create logs for users" ON integration_logs
    FOR INSERT WITH CHECK (true);

-- Insert sample log entries
INSERT INTO integration_logs (
    integration_id,
    user_id,
    log_type,
    log_level,
    message,
    operation,
    content_type
) VALUES 
(
    (SELECT id FROM integrations WHERE integration_name = 'WordPress Blog' LIMIT 1),
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    'sync',
    'info',
    'Successfully published blog post to WordPress',
    'sync',
    'blog_post'
),
(
    (SELECT id FROM integrations WHERE integration_name = 'LinkedIn Company Page' LIMIT 1),
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    'sync',
    'info',
    'Content shared to LinkedIn company page',
    'sync',
    'social_post'
);

-- Grant necessary permissions
GRANT SELECT, INSERT, UPDATE, DELETE ON integrations TO authenticated;
GRANT ALL ON integrations TO service_role;
GRANT SELECT, INSERT ON integration_logs TO authenticated;
GRANT ALL ON integration_logs TO service_role;
