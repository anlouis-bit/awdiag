-- Create autowriter_usage table for token tracking and plan management
-- Run this script in your Supabase SQL editor

-- Drop the table if it exists to ensure clean creation
DROP TABLE IF EXISTS autowriter_usage CASCADE;

-- Create autowriter_usage table
CREATE TABLE autowriter_usage (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
    plan_name TEXT NOT NULL DEFAULT 'Launch' CHECK (plan_name IN ('Launch', 'Grow', 'Dominate')),
    monthly_allocation INTEGER NOT NULL DEFAULT 12000,
    tokens_left INTEGER NOT NULL DEFAULT 12000,
    tokens_used INTEGER NOT NULL DEFAULT 0,
    period_label TEXT NOT NULL DEFAULT 'Current Period',
    period_start TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    period_end TIMESTAMP WITH TIME ZONE DEFAULT (NOW() + INTERVAL '1 month'),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create indexes for faster queries
CREATE INDEX idx_autowriter_usage_user_id ON autowriter_usage(user_id);
CREATE INDEX idx_autowriter_usage_created_at ON autowriter_usage(created_at);
CREATE INDEX idx_autowriter_usage_plan_name ON autowriter_usage(plan_name);

-- Enable Row Level Security (RLS)
ALTER TABLE autowriter_usage ENABLE ROW LEVEL SECURITY;

-- Drop existing policies if they exist
DROP POLICY IF EXISTS "Users can view own usage" ON autowriter_usage;
DROP POLICY IF EXISTS "Users can update own usage" ON autowriter_usage;
DROP POLICY IF EXISTS "Users can insert own usage" ON autowriter_usage;

-- Create policy to allow users to read their own usage data
CREATE POLICY "Users can view own usage" ON autowriter_usage
    FOR SELECT USING (auth.uid() = user_id);

-- Create policy to allow users to update their own usage data
CREATE POLICY "Users can update own usage" ON autowriter_usage
    FOR UPDATE USING (auth.uid() = user_id);

-- Create policy to allow users to insert their own usage data
CREATE POLICY "Users can insert own usage" ON autowriter_usage
    FOR INSERT WITH CHECK (auth.uid() = user_id);

-- Create function to update the updated_at timestamp
CREATE OR REPLACE FUNCTION update_autowriter_usage_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Create trigger to automatically update updated_at
DROP TRIGGER IF EXISTS update_autowriter_usage_updated_at ON autowriter_usage;
CREATE TRIGGER update_autowriter_usage_updated_at 
    BEFORE UPDATE ON autowriter_usage 
    FOR EACH ROW 
    EXECUTE FUNCTION update_autowriter_usage_updated_at();

-- Insert sample data for admin user (anlouis4@gmail.com)
INSERT INTO autowriter_usage (user_id, plan_name, monthly_allocation, tokens_left, tokens_used, period_label)
SELECT 
    id,
    'Launch',
    12000,
    12000,
    0,
    'Current Period'
FROM auth.users 
WHERE email = 'anlouis4@gmail.com';

-- Verify the table was created and show its structure
SELECT 'autowriter_usage table created successfully' as status;

-- Show table structure
SELECT column_name, data_type, is_nullable, column_default
FROM information_schema.columns 
WHERE table_name = 'autowriter_usage' 
ORDER BY ordinal_position;

-- Show sample data
SELECT * FROM autowriter_usage LIMIT 5;
