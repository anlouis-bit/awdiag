-- Create content_history table for tracking all generated content and usage
-- Run this script in your Supabase SQL editor

-- Drop the table if it exists to ensure clean creation
DROP TABLE IF EXISTS content_history CASCADE;

-- Create content_history table
CREATE TABLE content_history (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
    content_type TEXT NOT NULL CHECK (content_type IN ('blog_post', 'newsletter', 'social_media', 'email', 'article', 'product_description', 'other')),
    title TEXT NOT NULL,
    content TEXT NOT NULL,
    word_count INTEGER NOT NULL DEFAULT 0,
    tokens_used INTEGER NOT NULL DEFAULT 0,
    generation_cost DECIMAL(10,4) NOT NULL DEFAULT 0.00,
    status TEXT NOT NULL DEFAULT 'generated' CHECK (status IN ('generated', 'edited', 'published', 'archived')),
    source_prompt TEXT,
    model_used TEXT DEFAULT 'gpt-4',
    generation_time_ms INTEGER,
    quality_score DECIMAL(3,2) CHECK (quality_score >= 0 AND quality_score <= 5),
    tags TEXT[] DEFAULT '{}',
    metadata JSONB DEFAULT '{}',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create indexes for faster queries
CREATE INDEX idx_content_history_user_id ON content_history(user_id);
CREATE INDEX idx_content_history_content_type ON content_history(content_type);
CREATE INDEX idx_content_history_created_at ON content_history(created_at);
CREATE INDEX idx_content_history_status ON content_history(status);
CREATE INDEX idx_content_history_tokens_used ON content_history(tokens_used);

-- Enable Row Level Security (RLS)
ALTER TABLE content_history ENABLE ROW LEVEL SECURITY;

-- Drop existing policies if they exist
DROP POLICY IF EXISTS "Users can view own content" ON content_history;
DROP POLICY IF EXISTS "Users can update own content" ON content_history;
DROP POLICY IF EXISTS "Users can insert own content" ON content_history;
DROP POLICY IF EXISTS "Users can delete own content" ON content_history;

-- Create policy to allow users to read their own content
CREATE POLICY "Users can view own content" ON content_history
    FOR SELECT USING (auth.uid() = user_id);

-- Create policy to allow users to update their own content
CREATE POLICY "Users can update own content" ON content_history
    FOR UPDATE USING (auth.uid() = user_id);

-- Create policy to allow users to insert their own content
CREATE POLICY "Users can insert own content" ON content_history
    FOR INSERT WITH CHECK (auth.uid() = user_id);

-- Create policy to allow users to delete their own content
CREATE POLICY "Users can delete own content" ON content_history
    FOR DELETE USING (auth.uid() = user_id);

-- Create function to update the updated_at timestamp
CREATE OR REPLACE FUNCTION update_content_history_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Create function to calculate word count
CREATE OR REPLACE FUNCTION calculate_content_history_word_count()
RETURNS TRIGGER AS $$
BEGIN
    NEW.word_count = array_length(regexp_split_to_array(trim(NEW.content), '\s+'), 1);
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Create trigger to automatically update updated_at
DROP TRIGGER IF EXISTS update_content_history_updated_at ON content_history;
CREATE TRIGGER update_content_history_updated_at 
    BEFORE UPDATE ON content_history 
    FOR EACH ROW 
    EXECUTE FUNCTION update_content_history_updated_at();

-- Create trigger to automatically calculate word count
DROP TRIGGER IF EXISTS calculate_content_history_word_count ON content_history;
CREATE TRIGGER calculate_content_history_word_count
    BEFORE INSERT OR UPDATE ON content_history
    FOR EACH ROW
    EXECUTE FUNCTION calculate_content_history_word_count();

-- Insert sample data for admin user (anlouis4@gmail.com)
INSERT INTO content_history (
    user_id, 
    content_type, 
    title, 
    content, 
    tokens_used, 
    generation_cost, 
    source_prompt, 
    tags,
    model_used,
    quality_score
)
SELECT 
    id,
    'blog_post',
    'Getting Started with AutoWriter',
    'AutoWriter is an AI-powered content creation platform that helps you generate high-quality content quickly and efficiently. Whether you need blog posts, newsletters, or social media content, AutoWriter has you covered with its advanced AI models and intuitive interface.',
    180,
    0.0180,
    'Write a blog post about getting started with AutoWriter',
    ARRAY['getting-started', 'ai-content', 'tutorial'],
    'gpt-4',
    4.5
FROM auth.users 
WHERE email = 'anlouis4@gmail.com';

-- Verify the table was created and show its structure
SELECT 'content_history table created successfully' as status;

-- Show table structure
SELECT column_name, data_type, is_nullable, column_default
FROM information_schema.columns 
WHERE table_name = 'content_history' 
ORDER BY ordinal_position;

-- Show sample data
SELECT * FROM content_history LIMIT 5;
