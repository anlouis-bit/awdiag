# 🧪 **Testing Guide - Phase 2: Content History & Billing Tables**

This guide will help you test the newly created `content_history` and `billing_periods` tables to ensure they're working correctly.

## 📋 **Step 1: Run the SQL Scripts**

### **1.1 Create content_history table**
```sql
-- In Supabase SQL Editor, run:
-- Copy and paste the contents of: scripts/create-content-history-table.sql
```

### **1.2 Create billing_periods table**
```sql
-- In Supabase SQL Editor, run:
-- Copy and paste the contents of: scripts/create-billing-periods-table.sql
```

## 🔍 **Step 2: Verify Table Creation**

### **2.1 Check if tables exist**
```sql
-- Run this in Supabase SQL Editor:
SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public' 
AND table_name IN ('content_history', 'billing_periods');
```

### **2.2 Verify table structure**
```sql
-- Check content_history columns:
SELECT column_name, data_type, is_nullable, column_default
FROM information_schema.columns 
WHERE table_name = 'content_history' 
ORDER BY ordinal_position;

-- Check billing_periods columns:
SELECT column_name, data_type, is_nullable, column_default
FROM information_schema.columns 
WHERE table_name = 'billing_periods' 
ORDER BY ordinal_position;
```

## 🧪 **Step 3: Test Data Insertion**

### **3.1 Test content_history table**
```sql
-- Insert a test content record (replace with your actual user ID):
INSERT INTO content_history (
    user_id, 
    content_type, 
    title, 
    content, 
    tokens_used, 
    generation_cost, 
    source_prompt, 
    tags
)
VALUES (
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    'newsletter',
    'Weekly AI Insights',
    'This week we explore the latest developments in AI content generation and how they can benefit your business. From improved language models to better content optimization, discover what''s new in the world of AI writing.',
    120,
    0.0480,
    'Write a newsletter about AI developments',
    ARRAY['ai', 'newsletter', 'insights']
);

-- Verify the insertion:
SELECT * FROM content_history ORDER BY created_at DESC LIMIT 3;
```

### **3.2 Test billing_periods table**
```sql
-- Insert a test billing period (replace with your actual user ID):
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
VALUES (
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    'Grow',
    NOW() - INTERVAL '2 months',
    NOW() - INTERVAL '1 month',
    60000,
    45000,
    3000,
    29.99,
    'paid',
    NOW() + INTERVAL '1 month'
);

-- Verify the insertion:
SELECT * FROM billing_periods ORDER BY created_at DESC LIMIT 3;
```

## 🔐 **Step 4: Test Row Level Security (RLS)**

### **4.1 Test RLS policies**
```sql
-- Check if policies exist:
SELECT schemaname, tablename, policyname, permissive, roles, cmd, qual
FROM pg_policies 
WHERE tablename IN ('content_history', 'billing_periods');
```

## 🚀 **Step 5: Test from the Application**

### **5.1 Test Content History Integration**
1. Go to `/app/autowriter` and generate some content
2. Check if content is saved to the `content_history` table
3. Verify that token usage and costs are tracked correctly

### **5.2 Test Billing Integration**
1. Check if billing periods are created when users subscribe
2. Verify that token allocation and usage are tracked
3. Test that rollover tokens are calculated correctly

## 🧮 **Step 6: Test Advanced Features**

### **6.1 Test Triggers and Functions**
```sql
-- Test word count calculation trigger:
UPDATE content_history 
SET content = 'Updated content with more words to test the trigger functionality.'
WHERE title = 'Getting Started with AutoWriter';

-- Check if word_count was updated automatically:
SELECT title, content, word_count FROM content_history 
WHERE title = 'Getting Started with AutoWriter';

-- Test tokens remaining calculation trigger:
UPDATE billing_periods 
SET tokens_used = 5000, rollover_tokens = 1000
WHERE plan_name = 'Launch';

-- Check if tokens_remaining was calculated automatically:
SELECT plan_name, tokens_allocated, tokens_used, rollover_tokens, tokens_remaining 
FROM billing_periods WHERE plan_name = 'Launch';
```

### **6.2 Test Data Relationships**
```sql
-- Test the relationship between users and content:
SELECT 
    u.email,
    ch.content_type,
    ch.title,
    ch.tokens_used,
    ch.created_at
FROM content_history ch
JOIN auth.users u ON ch.user_id = u.id
ORDER BY ch.created_at DESC
LIMIT 5;

-- Test the relationship between users and billing:
SELECT 
    u.email,
    bp.plan_name,
    bp.tokens_allocated,
    bp.tokens_used,
    bp.tokens_remaining,
    bp.payment_status
FROM billing_periods bp
JOIN auth.users u ON bp.user_id = u.id
ORDER BY bp.created_at DESC
LIMIT 5;
```

## 🐛 **Troubleshooting Common Issues**

### **Issue: "column does not exist"**
- **Solution**: Use the corrected scripts from Phase 1 first
- **Cause**: Tables from Phase 1 need to exist before Phase 2

### **Issue: "foreign key constraint"**
- **Solution**: Ensure the `users` table exists and has data
- **Check**: Verify auth.users table is populated

### **Issue: "permission denied"**
- **Solution**: Check if RLS policies are created correctly
- **Verify**: Run the policy verification queries above

### **Issue: "trigger function not found"**
- **Solution**: Ensure all functions are created before triggers
- **Check**: Verify function creation in the scripts

## ✅ **Success Criteria**

Your Phase 2 tables are working correctly when:
- ✅ Both tables exist in the database
- ✅ All columns are present with correct data types
- ✅ Sample data is inserted successfully
- ✅ RLS policies are active
- ✅ Triggers automatically calculate word counts and token balances
- ✅ Content generation is tracked in content_history
- ✅ Billing periods are properly managed
- ✅ Data relationships work correctly

## 📊 **Expected Results**

### **content_history table should show:**
- Content tracking with metadata
- Automatic word count calculation
- Token usage and cost tracking
- Quality scores and generation metrics

### **billing_periods table should show:**
- Subscription period management
- Automatic token balance calculation
- Payment status tracking
- Rollover token handling

## 📞 **Need Help?**

**Common Issues:**
- If you get foreign key errors, ensure Phase 1 tables are created first
- If triggers don't work, check function creation order
- Make sure you're running scripts in the correct Supabase project

**Next Steps:**
Once Phase 2 is working correctly, we'll move to Phase 3:
- **Phase 3**: Analytics and reporting tables
- **Phase 4**: Advanced features and optimizations

---

**Need help?** Check the Supabase logs or run the verification queries above to identify any issues.
