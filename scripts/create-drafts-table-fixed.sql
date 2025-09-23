-- Create drafts table for content storage and management
-- Run this script in your Supabase SQL editor

-- Drop the table if it exists to ensure clean creation
DROP TABLE IF EXISTS drafts CASCADE;

-- Create drafts table
CREATE TABLE drafts (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
    title TEXT NOT NULL,
    content TEXT NOT NULL,
    content_type TEXT NOT NULL DEFAULT 'blog_post' CHECK (content_type IN ('blog_post', 'newsletter', 'social_media', 'email', 'other')),
    word_count INTEGER DEFAULT 0,
    status TEXT NOT NULL DEFAULT 'draft' CHECK (status IN ('draft', 'published', 'archived')),
    tags TEXT[] DEFAULT '{}',
    metadata JSONB DEFAULT '{}',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create indexes for faster queries
CREATE INDEX idx_drafts_user_id ON drafts(user_id);
CREATE INDEX idx_drafts_content_type ON drafts(content_type);
CREATE INDEX idx_drafts_status ON drafts(status);
CREATE INDEX idx_drafts_created_at ON drafts(created_at);

-- Enable Row Level Security (RLS)
ALTER TABLE drafts ENABLE ROW LEVEL SECURITY;

-- Drop existing policies if they exist
DROP POLICY IF EXISTS "Users can view own drafts" ON drafts;
DROP POLICY IF EXISTS "Users can update own drafts" ON drafts;
DROP POLICY IF EXISTS "Users can insert own drafts" ON drafts;
DROP POLICY IF EXISTS "Users can delete own drafts" ON drafts;

-- Create policy to allow users to read their own drafts
CREATE POLICY "Users can view own drafts" ON drafts
    FOR SELECT USING (auth.uid() = user_id);

-- Create policy to allow users to update their own drafts
CREATE POLICY "Users can update own drafts" ON drafts
    FOR UPDATE USING (auth.uid() = user_id);

-- Create policy to allow users to insert their own drafts
CREATE POLICY "Users can insert own drafts" ON drafts
    FOR INSERT WITH CHECK (auth.uid() = user_id);

-- Create policy to allow users to delete their own drafts
CREATE POLICY "Users can delete own drafts" ON drafts
    FOR DELETE USING (auth.uid() = user_id);

-- Create function to update the updated_at timestamp
CREATE OR REPLACE FUNCTION update_drafts_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Create function to calculate word count
CREATE OR REPLACE FUNCTION calculate_drafts_word_count()
RETURNS TRIGGER AS $$
BEGIN
    NEW.word_count = array_length(regexp_split_to_array(trim(NEW.content), '\s+'), 1);
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Create trigger to automatically update updated_at
DROP TRIGGER IF EXISTS update_drafts_updated_at ON drafts;
CREATE TRIGGER update_drafts_updated_at 
    BEFORE UPDATE ON drafts 
    FOR EACH ROW 
    EXECUTE FUNCTION update_drafts_updated_at();

-- Create trigger to automatically calculate word count
DROP TRIGGER IF EXISTS calculate_drafts_word_count ON drafts;
CREATE TRIGGER calculate_drafts_word_count
    BEFORE INSERT OR UPDATE ON drafts
    FOR EACH ROW
    EXECUTE FUNCTION calculate_drafts_word_count();

-- Insert sample data for admin user (anlouis4@gmail.com)
INSERT INTO drafts (user_id, title, content, content_type, status, tags)
SELECT 
    id,
    'Welcome to AutoWriter',
    'This is your first draft created automatically. Start writing amazing content with AutoWriter!',
    'blog_post',
    'draft',
    ARRAY['welcome', 'getting-started']
FROM auth.users 
WHERE email = 'anlouis4@gmail.com';

-- Verify the table was created and show its structure
SELECT 'drafts table created successfully' as status;

-- Show table structure
SELECT column_name, data_type, is_nullable, column_default
FROM information_schema.columns 
WHERE table_name = 'drafts' 
ORDER BY ordinal_position;

-- Show sample data
SELECT * FROM drafts LIMIT 5;
