-- Create billing_periods table for managing subscription periods and billing cycles
-- Run this script in your Supabase SQL editor

-- Drop the table if it exists to ensure clean creation
DROP TABLE IF EXISTS billing_periods CASCADE;

-- Create billing_periods table
CREATE TABLE billing_periods (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
    plan_name TEXT NOT NULL CHECK (plan_name IN ('Launch', 'Grow', 'Dominate')),
    period_start TIMESTAMP WITH TIME ZONE NOT NULL,
    period_end TIMESTAMP WITH TIME ZONE NOT NULL,
    tokens_allocated INTEGER NOT NULL,
    tokens_used INTEGER NOT NULL DEFAULT 0,
    tokens_remaining INTEGER NOT NULL,
    rollover_tokens INTEGER DEFAULT 0,
    billing_amount DECIMAL(10,2) NOT NULL,
    payment_status TEXT NOT NULL DEFAULT 'pending' CHECK (payment_status IN ('pending', 'paid', 'failed', 'refunded')),
    stripe_subscription_id TEXT,
    stripe_invoice_id TEXT,
    stripe_payment_intent_id TEXT,
    next_billing_date TIMESTAMP WITH TIME ZONE,
    auto_renew BOOLEAN DEFAULT true,
    cancellation_date TIMESTAMP WITH TIME ZONE,
    refund_amount DECIMAL(10,2) DEFAULT 0.00,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create indexes for faster queries
CREATE INDEX idx_billing_periods_user_id ON billing_periods(user_id);
CREATE INDEX idx_billing_periods_period_start ON billing_periods(period_start);
CREATE INDEX idx_billing_periods_period_end ON billing_periods(period_end);
CREATE INDEX idx_billing_periods_payment_status ON billing_periods(payment_status);
CREATE INDEX idx_billing_periods_plan_name ON billing_periods(plan_name);
CREATE INDEX idx_billing_periods_stripe_subscription_id ON billing_periods(stripe_subscription_id);

-- Enable Row Level Security (RLS)
ALTER TABLE billing_periods ENABLE ROW LEVEL SECURITY;

-- Drop existing policies if they exist
DROP POLICY IF EXISTS "Users can view own billing" ON billing_periods;
DROP POLICY IF EXISTS "Users can update own billing" ON billing_periods;
DROP POLICY IF EXISTS "Users can insert own billing" ON billing_periods;
DROP POLICY IF EXISTS "Users can delete own billing" ON billing_periods;

-- Create policy to allow users to read their own billing
CREATE POLICY "Users can view own billing" ON billing_periods
    FOR SELECT USING (auth.uid() = user_id);

-- Create policy to allow users to update their own billing
CREATE POLICY "Users can update own billing" ON billing_periods
    FOR UPDATE USING (auth.uid() = user_id);

-- Create policy to allow users to insert their own billing
CREATE POLICY "Users can insert own billing" ON billing_periods
    FOR INSERT WITH CHECK (auth.uid() = user_id);

-- Create policy to allow users to delete their own billing
CREATE POLICY "Users can delete own billing" ON billing_periods
    FOR DELETE USING (auth.uid() = user_id);

-- Create function to update the updated_at timestamp
CREATE OR REPLACE FUNCTION update_billing_periods_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Create function to calculate tokens remaining
CREATE OR REPLACE FUNCTION calculate_billing_tokens_remaining()
RETURNS TRIGGER AS $$
BEGIN
    NEW.tokens_remaining = NEW.tokens_allocated - NEW.tokens_used + NEW.rollover_tokens;
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Create trigger to automatically update updated_at
DROP TRIGGER IF EXISTS update_billing_periods_updated_at ON billing_periods;
CREATE TRIGGER update_billing_periods_updated_at 
    BEFORE UPDATE ON billing_periods 
    FOR EACH ROW 
    EXECUTE FUNCTION update_billing_periods_updated_at();

-- Create trigger to automatically calculate tokens remaining
DROP TRIGGER IF EXISTS calculate_billing_tokens_remaining ON billing_periods;
CREATE TRIGGER calculate_billing_tokens_remaining
    BEFORE INSERT OR UPDATE ON billing_periods
    FOR EACH ROW
    EXECUTE FUNCTION calculate_billing_tokens_remaining();

-- Insert sample data for admin user (anlouis4@gmail.com)
INSERT INTO billing_periods (
    user_id, 
    plan_name, 
    period_start, 
    period_end, 
    tokens_allocated, 
    tokens_used, 
    rollover_tokens, 
    billing_amount, 
    payment_status,
    next_billing_date
)
SELECT 
    id,
    'Launch',
    NOW() - INTERVAL '1 month',
    NOW(),
    12000,
    1800,
    0,
    9.99,
    'paid',
    NOW() + INTERVAL '1 month'
FROM auth.users 
WHERE email = 'anlouis4@gmail.com';

-- Verify the table was created and show its structure
SELECT 'billing_periods table created successfully' as status;

-- Show table structure
SELECT column_name, data_type, is_nullable, column_default
FROM information_schema.columns 
WHERE table_name = 'billing_periods' 
ORDER BY ordinal_position;

-- Show sample data
SELECT * FROM billing_periods LIMIT 5;
