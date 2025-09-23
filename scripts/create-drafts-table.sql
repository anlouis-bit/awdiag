-- Create drafts table for content storage and management
-- Run this script in your Supabase SQL editor

-- Create drafts table if it doesn't exist
CREATE TABLE IF NOT EXISTS drafts (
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
CREATE INDEX IF NOT EXISTS idx_drafts_user_id ON drafts(user_id);
CREATE INDEX IF NOT EXISTS idx_drafts_created_at ON drafts(created_at);
CREATE INDEX IF NOT EXISTS idx_drafts_content_type ON drafts(content_type);
CREATE INDEX IF NOT EXISTS idx_drafts_status ON drafts(status);

-- Enable Row Level Security (RLS)
ALTER TABLE drafts ENABLE ROW LEVEL SECURITY;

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

-- Insert sample draft data for admin user (anlouis4@gmail.com)
INSERT INTO drafts (user_id, title, content, content_type, word_count, status, tags)
SELECT 
    id,
    'Welcome to AutoWriter - Your First Draft',
    'This is your first AI-generated content draft. You can edit this content, add more details, or use it as a starting point for your writing projects.

AutoWriter helps you create professional-quality content quickly and efficiently. Whether you need blog posts, newsletters, social media content, or emails, our AI-powered platform has you covered.

Start by editing this draft or generate new content using our templates and AI tools.',
    'blog_post',
    89,
    'draft',
    ARRAY['Welcome', 'First Draft', 'AutoWriter', 'Getting Started']
FROM auth.users 
WHERE email = 'anlouis4@gmail.com'
ON CONFLICT DO NOTHING;

-- Insert another sample draft
INSERT INTO drafts (user_id, title, content, content_type, word_count, status, tags)
SELECT 
    id,
    'AI Content Creation Best Practices',
    'Creating content with AI assistance requires a strategic approach. Here are some best practices to maximize the quality and effectiveness of your AI-generated content:

1. **Clear Prompts**: Provide specific, detailed instructions to get better results
2. **Review and Edit**: Always review AI-generated content before publishing
3. **Human Touch**: Add personal insights and experiences to make content unique
4. **Consistent Branding**: Ensure all content aligns with your brand voice
5. **SEO Optimization**: Use relevant keywords and optimize for search engines

Remember, AI is a tool to enhance your creativity, not replace it entirely.',
    'blog_post',
    156,
    'draft',
    ARRAY['AI', 'Content Creation', 'Best Practices', 'Tips']
FROM auth.users 
WHERE email = 'anlouis4@gmail.com'
ON CONFLICT DO NOTHING;

-- Create function to update the updated_at timestamp
CREATE OR REPLACE FUNCTION update_drafts_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Create trigger to automatically update updated_at
CREATE TRIGGER update_drafts_updated_at 
    BEFORE UPDATE ON drafts 
    FOR EACH ROW 
    EXECUTE FUNCTION update_drafts_updated_at();

-- Create function to automatically calculate word count
CREATE OR REPLACE FUNCTION calculate_word_count()
RETURNS TRIGGER AS $$
BEGIN
    NEW.word_count = array_length(string_to_array(trim(NEW.content), ' '), 1);
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Create trigger to automatically calculate word count
CREATE TRIGGER calculate_draft_word_count 
    BEFORE INSERT OR UPDATE ON drafts 
    FOR EACH ROW 
    EXECUTE FUNCTION calculate_word_count();

-- Verify the table was created
SELECT 'drafts table created successfully' as status;
