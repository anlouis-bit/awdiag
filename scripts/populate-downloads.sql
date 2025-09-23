-- Create downloads table if it doesn't exist
CREATE TABLE IF NOT EXISTS downloads (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  content_type TEXT NOT NULL CHECK (content_type IN ('blog_post', 'newsletter', 'social_media', 'email', 'other')),
  file_name TEXT NOT NULL,
  file_size INTEGER,
  word_count INTEGER,
  file_url TEXT,
  content_preview TEXT,
  tags TEXT[],
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create index for faster queries
CREATE INDEX IF NOT EXISTS idx_downloads_user_id ON downloads(user_id);
CREATE INDEX IF NOT EXISTS idx_downloads_created_at ON downloads(created_at);
CREATE INDEX IF NOT EXISTS idx_downloads_content_type ON downloads(content_type);

-- Insert mock data for demonstration
-- Note: Replace 'USER_EMAIL_HERE' with an actual user email from your system
INSERT INTO downloads (user_id, title, content_type, file_name, file_size, word_count, file_url, content_preview, tags, created_at) VALUES
(
  (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
  'The Future of AI in Content Creation',
  'blog_post',
  'ai-content-creation-blog.md',
  15420,
  2150,
  'https://example.com/downloads/ai-content-creation-blog.md',
  'Artificial Intelligence is revolutionizing how we create content. From automated writing assistants to intelligent content optimization...',
  ARRAY['AI', 'Content Creation', 'Technology', 'Marketing'],
  NOW() - INTERVAL '2 days'
),
(
  (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
  'Weekly Marketing Newsletter - Q4 Strategy',
  'newsletter',
  'q4-marketing-strategy-newsletter.md',
  8920,
  1480,
  'https://example.com/downloads/q4-marketing-strategy-newsletter.md',
  'As we approach the final quarter of the year, it''s time to review our marketing strategies and prepare for the holiday season...',
  ARRAY['Marketing', 'Strategy', 'Q4', 'Newsletter'],
  NOW() - INTERVAL '5 days'
),
(
  (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
  '10 Social Media Tips for Small Businesses',
  'social_media',
  'social-media-tips-guide.md',
  6780,
  1130,
  'https://example.com/downloads/social-media-tips-guide.md',
  'Social media can be overwhelming for small business owners. Here are 10 practical tips to help you navigate the digital landscape...',
  ARRAY['Social Media', 'Small Business', 'Tips', 'Marketing'],
  NOW() - INTERVAL '1 week'
),
(
  (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
  'Email Marketing Best Practices 2024',
  'email',
  'email-marketing-best-practices.md',
  12340,
  2050,
  'https://example.com/downloads/email-marketing-best-practices.md',
  'Email marketing continues to be one of the most effective channels for customer engagement. Here are the latest best practices...',
  ARRAY['Email Marketing', 'Best Practices', '2024', 'Customer Engagement'],
  NOW() - INTERVAL '10 days'
),
(
  (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
  'Complete Guide to SEO Content Optimization',
  'blog_post',
  'seo-content-optimization-guide.md',
  18760,
  3120,
  'https://example.com/downloads/seo-content-optimization-guide.md',
  'Search Engine Optimization is crucial for content visibility. This comprehensive guide covers everything you need to know...',
  ARRAY['SEO', 'Content Optimization', 'Search Engines', 'Digital Marketing'],
  NOW() - INTERVAL '2 weeks'
),
(
  (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
  'Product Launch Announcement Email',
  'email',
  'product-launch-announcement.md',
  4560,
  760,
  'https://example.com/downloads/product-launch-announcement.md',
  'We''re excited to announce the launch of our newest product! This revolutionary solution addresses the key challenges...',
  ARRAY['Product Launch', 'Announcement', 'Email', 'Marketing'],
  NOW() - INTERVAL '3 weeks'
),
(
  (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
  'Industry Trends Report 2024',
  'blog_post',
  'industry-trends-report-2024.md',
  22340,
  3720,
  'https://example.com/downloads/industry-trends-report-2024.md',
  'Our comprehensive analysis of industry trends reveals significant shifts in consumer behavior and market dynamics...',
  ARRAY['Industry Trends', '2024', 'Analysis', 'Market Research'],
  NOW() - INTERVAL '1 month'
),
(
  (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
  'Customer Success Story: Tech Startup',
  'blog_post',
  'customer-success-story-tech-startup.md',
  13420,
  2230,
  'https://example.com/downloads/customer-success-story-tech-startup.md',
  'Discover how our solution helped a growing tech startup increase their conversion rates by 300% in just 6 months...',
  ARRAY['Customer Success', 'Case Study', 'Tech Startup', 'Conversion'],
  NOW() - INTERVAL '1 month'
);

-- Update the updated_at timestamp trigger
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

CREATE TRIGGER update_downloads_updated_at 
    BEFORE UPDATE ON downloads 
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();
