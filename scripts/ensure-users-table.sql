-- Ensure users table exists for AutoWriter profile management
-- Run this script in your Supabase SQL editor

-- Create users table if it doesn't exist
CREATE TABLE IF NOT EXISTS users (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    email TEXT UNIQUE NOT NULL,
    name TEXT,
    username TEXT UNIQUE,
    avatar_id TEXT DEFAULT 'abstract-1',
    bio TEXT,
    company TEXT,
    website TEXT,
    location TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create index on email for faster lookups
CREATE INDEX IF NOT EXISTS idx_users_email ON users(email); 

-- Create index on username for faster lookups
CREATE INDEX IF NOT EXISTS idx_users_username ON users(username);

-- Enable Row Level Security (RLS)
ALTER TABLE users ENABLE ROW LEVEL SECURITY;

-- Drop existing policies if they exist
DROP POLICY IF EXISTS "Users can view own profile" ON users;
DROP POLICY IF EXISTS "Users can update own profile" ON users;
DROP POLICY IF EXISTS "Users can insert own profile" ON users;

-- Create policy to allow users to read their own profile
CREATE POLICY "Users can view own profile" ON users
    FOR SELECT USING (true); -- Allow all reads for now

-- Create policy to allow users to update their own profile
CREATE POLICY "Users can update own profile" ON users
    FOR UPDATE USING (true); -- Allow all updates for now

-- Create policy to allow users to insert their own profile
CREATE POLICY "Users can insert own profile" ON users
    FOR INSERT WITH CHECK (true); -- Allow all inserts for now

-- Insert admin user profile if it doesn't exist
INSERT INTO users (email, name, username, avatar_id, bio)
VALUES (
    'anlouis4@gmail.com',
    'Anthony N Louis',
    'anlouis4',
    'abstract-1',
    'Admin user for AutoWriter'
)
ON CONFLICT (email) DO UPDATE SET
    name = EXCLUDED.name,
    username = EXCLUDED.username,
    avatar_id = EXCLUDED.avatar_id,
    bio = EXCLUDED.bio,
    updated_at = NOW();
