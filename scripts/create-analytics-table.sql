-- 🗄️ **Phase 3: Analytics & Usage Metrics Table**
-- This table tracks user behavior, content performance, and usage patterns

-- Drop existing table if it exists (this will also drop any associated policies)
DROP TABLE IF EXISTS analytics CASCADE;

-- Create the analytics table
CREATE TABLE analytics (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
    
    -- Session & Usage Data
    session_id TEXT,
    page_visited TEXT NOT NULL,
    time_spent_seconds INTEGER DEFAULT 0,
    actions_performed INTEGER DEFAULT 0,
    
    -- Content Performance Metrics
    content_id UUID, -- References content_history.id
    content_type TEXT,
    engagement_score DECIMAL(3,2) DEFAULT 0.00, -- 0.00 to 1.00
    completion_rate DECIMAL(3,2) DEFAULT 0.00, -- 0.00 to 1.00
    
    -- User Behavior
    device_type TEXT,
    browser_info TEXT,
    ip_address INET,
    
    -- Business Metrics
    conversion_event TEXT, -- 'signup', 'upgrade', 'purchase', etc.
    revenue_impact DECIMAL(10,2) DEFAULT 0.00,
    
    -- Timestamps
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create indexes for performance
CREATE INDEX idx_analytics_user_id ON analytics(user_id);
CREATE INDEX idx_analytics_content_id ON analytics(content_id);
CREATE INDEX idx_analytics_created_at ON analytics(created_at);
CREATE INDEX idx_analytics_page_visited ON analytics(page_visited);
CREATE INDEX idx_analytics_content_type ON analytics(content_type);

-- Enable Row Level Security
ALTER TABLE analytics ENABLE ROW LEVEL SECURITY;

-- Create RLS policies
CREATE POLICY "Users can view their own analytics" ON analytics
    FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own analytics" ON analytics
    FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update their own analytics" ON analytics
    FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "Admins can view all analytics" ON analytics
    FOR ALL USING (
        EXISTS (
            SELECT 1 FROM auth.users 
            WHERE auth.users.id = auth.uid() 
            AND auth.users.email = 'anlouis4@gmail.com'
        )
    );

-- Create trigger function for updated_at
CREATE OR REPLACE FUNCTION update_analytics_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Create trigger
CREATE TRIGGER analytics_updated_at_trigger
    BEFORE UPDATE ON analytics
    FOR EACH ROW
    EXECUTE FUNCTION update_analytics_updated_at();

-- Create function to calculate engagement score
CREATE OR REPLACE FUNCTION calculate_engagement_score(
    p_time_spent INTEGER,
    p_actions_performed INTEGER,
    p_completion_rate DECIMAL
)
RETURNS DECIMAL(3,2) AS $$
DECLARE
    time_score DECIMAL(3,2);
    action_score DECIMAL(3,2);
    completion_score DECIMAL(3,2);
    final_score DECIMAL(3,2);
BEGIN
    -- Time score (0-0.4): More time = higher score
    time_score := LEAST(p_time_spent::DECIMAL / 300.0, 0.4); -- 5 minutes = max score
    
    -- Action score (0-0.3): More actions = higher score
    action_score := LEAST(p_actions_performed::DECIMAL / 10.0, 0.3); -- 10 actions = max score
    
    -- Completion score (0-0.3): Direct correlation
    completion_score := COALESCE(p_completion_rate, 0.0) * 0.3;
    
    -- Final score (0.00 to 1.00)
    final_score := time_score + action_score + completion_score;
    
    RETURN LEAST(final_score, 1.00);
END;
$$ LANGUAGE plpgsql;

-- Insert sample analytics data
INSERT INTO analytics (
    user_id,
    page_visited,
    time_spent_seconds,
    actions_performed,
    content_type,
    engagement_score,
    completion_rate,
    device_type,
    conversion_event
) VALUES 
(
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    '/dashboard',
    180,
    5,
    'dashboard_view',
    0.75,
    1.00,
    'desktop',
    NULL
),
(
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    '/app/autowriter',
    420,
    8,
    'content_generation',
    0.85,
    0.90,
    'desktop',
    NULL
),
(
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    '/pricing',
    120,
    3,
    'pricing_view',
    0.45,
    0.60,
    'desktop',
    'upgrade_interest'
);

-- Grant necessary permissions
GRANT SELECT, INSERT, UPDATE ON analytics TO authenticated;
GRANT ALL ON analytics TO service_role;
