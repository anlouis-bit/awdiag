-- 🗄️ **Phase 3: Templates & Categories Table**
-- This table manages content templates, categories, and user preferences

-- Drop existing table if it exists (this will also drop any associated policies)
DROP TABLE IF EXISTS templates_categories CASCADE;

-- Create the templates_categories table
CREATE TABLE templates_categories (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    
    -- Template Information
    template_name TEXT NOT NULL,
    template_description TEXT,
    template_content TEXT, -- JSON or text content
    template_type TEXT NOT NULL, -- 'blog', 'newsletter', 'social', 'email', etc.
    
    -- Category & Organization
    category TEXT NOT NULL,
    subcategory TEXT,
    tags TEXT[], -- Array of tags
    
    -- Access Control
    access_level TEXT NOT NULL DEFAULT 'public', -- 'public', 'premium', 'admin_only'
    plan_requirement TEXT, -- 'Launch', 'Grow', 'Dominate'
    
    -- Usage & Performance
    usage_count INTEGER DEFAULT 0,
    success_rate DECIMAL(3,2) DEFAULT 0.00, -- 0.00 to 1.00
    average_rating DECIMAL(2,1) DEFAULT 0.0, -- 0.0 to 5.0
    
    -- Creator & Ownership
    created_by UUID REFERENCES auth.users(id) ON DELETE SET NULL,
    is_official BOOLEAN DEFAULT false, -- AutoWriter official templates
    
    -- Content Settings
    estimated_words INTEGER,
    estimated_tokens INTEGER,
    content_structure JSONB, -- Flexible structure definition
    
    -- Timestamps
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    
    -- Constraints
    CONSTRAINT valid_access_level CHECK (access_level IN ('public', 'premium', 'admin_only')),
    CONSTRAINT valid_plan_requirement CHECK (plan_requirement IN ('Launch', 'Grow', 'Dominate')),
    CONSTRAINT valid_rating CHECK (average_rating >= 0.0 AND average_rating <= 5.0)
);

-- Create indexes for performance
CREATE INDEX idx_templates_type ON templates_categories(template_type);
CREATE INDEX idx_templates_category ON templates_categories(category);
CREATE INDEX idx_templates_access_level ON templates_categories(access_level);
CREATE INDEX idx_templates_plan_requirement ON templates_categories(plan_requirement);
CREATE INDEX idx_templates_created_by ON templates_categories(created_by);
CREATE INDEX idx_templates_tags ON templates_categories USING GIN(tags);

-- Enable Row Level Security
ALTER TABLE templates_categories ENABLE ROW LEVEL SECURITY;

-- Create RLS policies
CREATE POLICY "Users can view public templates" ON templates_categories
    FOR SELECT USING (access_level = 'public');

CREATE POLICY "Users can view premium templates if they have access" ON templates_categories
    FOR SELECT USING (
        access_level = 'premium' AND 
        EXISTS (
            SELECT 1 FROM auth.users u
            JOIN autowriter_usage au ON u.id = au.user_id
            WHERE u.id = auth.uid() 
            AND au.plan_name = COALESCE(templates_categories.plan_requirement, 'Launch')
        )
    );

CREATE POLICY "Users can view their own templates" ON templates_categories
    FOR SELECT USING (created_by = auth.uid());

CREATE POLICY "Users can create their own templates" ON templates_categories
    FOR INSERT WITH CHECK (created_by = auth.uid());

CREATE POLICY "Users can update their own templates" ON templates_categories
    FOR UPDATE USING (created_by = auth.uid());

CREATE POLICY "Admins can manage all templates" ON templates_categories
    FOR ALL USING (
        EXISTS (
            SELECT 1 FROM auth.users 
            WHERE auth.users.id = auth.uid() 
            AND auth.users.email = 'anlouis4@gmail.com'
        )
    );

-- Create trigger function for updated_at
CREATE OR REPLACE FUNCTION update_templates_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Create trigger
CREATE TRIGGER templates_updated_at_trigger
    BEFORE UPDATE ON templates_categories
    FOR EACH ROW
    EXECUTE FUNCTION update_templates_updated_at();

-- Create function to calculate success rate
CREATE OR REPLACE FUNCTION calculate_template_success_rate(
    p_template_id UUID
)
RETURNS DECIMAL(3,2) AS $$
DECLARE
    total_usage INTEGER;
    successful_usage INTEGER;
    success_rate DECIMAL(3,2);
BEGIN
    -- Get total usage count
    SELECT usage_count INTO total_usage
    FROM templates_categories
    WHERE id = p_template_id;
    
    -- For now, we'll use a simple calculation
    -- In a real implementation, you'd track actual success metrics
    IF total_usage > 0 THEN
        success_rate := 0.75 + (RANDOM() * 0.20); -- Simulate 75-95% success rate
    ELSE
        success_rate := 0.00;
    END IF;
    
    RETURN LEAST(success_rate, 1.00);
END;
$$ LANGUAGE plpgsql;

-- Insert sample template data
INSERT INTO templates_categories (
    template_name,
    template_description,
    template_type,
    category,
    subcategory,
    tags,
    access_level,
    plan_requirement,
    estimated_words,
    estimated_tokens,
    is_official,
    created_by
) VALUES 
(
    'Professional Blog Post',
    'A comprehensive blog post template with SEO optimization and engaging structure',
    'blog',
    'Content Marketing',
    'Blog Posts',
    ARRAY['seo', 'professional', 'long-form'],
    'public',
    'Launch',
    2000,
    800,
    true,
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1)
),
(
    'Newsletter Template',
    'Engaging newsletter template for email marketing campaigns',
    'newsletter',
    'Email Marketing',
    'Newsletters',
    ARRAY['email', 'newsletter', 'marketing'],
    'public',
    'Launch',
    1500,
    600,
    true,
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1)
),
(
    'Social Media Post',
    'Short, engaging social media content template',
    'social',
    'Social Media',
    'Posts',
    ARRAY['social', 'short-form', 'engagement'],
    'public',
    'Launch',
    200,
    80,
    true,
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1)
),
(
    'Advanced SEO Article',
    'Premium SEO-optimized article template with advanced keyword integration',
    'article',
    'Content Marketing',
    'SEO Articles',
    ARRAY['seo', 'premium', 'advanced', 'keywords'],
    'premium',
    'Grow',
    3000,
    1200,
    true,
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1)
),
(
    'White Paper Template',
    'Professional white paper template for B2B marketing',
    'whitepaper',
    'B2B Marketing',
    'White Papers',
    ARRAY['b2b', 'professional', 'whitepaper', 'enterprise'],
    'premium',
    'Dominate',
    5000,
    2000,
    true,
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1)
);

-- Grant necessary permissions
GRANT SELECT ON templates_categories TO authenticated;
GRANT INSERT, UPDATE ON templates_categories TO authenticated;
GRANT ALL ON templates_categories TO service_role;
