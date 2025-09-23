-- Populate user profile for admin user
-- This script will create a profile entry for the admin user

-- First, let's check if the user exists in auth.users
SELECT * FROM auth.users WHERE email = 'anlouis4@gmail.com';

-- Insert the admin user profile if it doesn't exist
INSERT INTO users (email, name, username, avatar_id, bio, company, website, location)
VALUES (
    'anlouis4@gmail.com',
    'Anthony N Louis',
    'anlouis4',
    'abstract-1',
    'Admin user for AutoWriter application',
    'AutoWriter',
    'https://autowriter.com',
    'United States'
)
ON CONFLICT (email) 
DO UPDATE SET
    name = EXCLUDED.name,
    username = EXCLUDED.username,
    avatar_id = EXCLUDED.avatar_id,
    bio = EXCLUDED.bio,
    company = EXCLUDED.company,
    website = EXCLUDED.website,
    location = EXCLUDED.location,
    updated_at = NOW();

-- Verify the profile was created
SELECT * FROM users WHERE email = 'anlouis4@gmail.com';
