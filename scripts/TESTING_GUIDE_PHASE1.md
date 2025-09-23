# 🧪 **Testing Guide - Phase 1: Token Usage & Drafts Tables**

This guide will help you test the newly created `autowriter_usage` and `drafts` tables to ensure they're working correctly.

## 📋 **Step 1: Run the Corrected SQL Scripts**

### **1.1 Create autowriter_usage table**
```sql
-- In Supabase SQL Editor, run:
-- Copy and paste the contents of: scripts/create-autowriter-usage-table-fixed.sql
```

### **1.2 Create drafts table**
```sql
-- In Supabase SQL Editor, run:
-- Copy and paste the contents of: scripts/create-drafts-table-fixed.sql
```

## 🔍 **Step 2: Verify Table Creation**

### **2.1 Check if tables exist**
```sql
-- Run this in Supabase SQL Editor:
SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public' 
AND table_name IN ('autowriter_usage', 'drafts');
```

### **2.2 Verify table structure**
```sql
-- Check autowriter_usage columns:
SELECT column_name, data_type, is_nullable, column_default
FROM information_schema.columns 
WHERE table_name = 'autowriter_usage' 
ORDER BY ordinal_position;

-- Check drafts columns:
SELECT column_name, data_type, is_nullable, column_default
FROM information_schema.columns 
WHERE table_name = 'drafts' 
ORDER BY ordinal_position;
```

## 🧪 **Step 3: Test Data Insertion**

### **3.1 Test autowriter_usage table**
```sql
-- Insert a test record (replace with your actual user ID):
INSERT INTO autowriter_usage (user_id, plan_name, monthly_allocation, tokens_left, tokens_used)
VALUES (
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    'Launch',
    12000,
    12000,
    0
);

-- Verify the insertion:
SELECT * FROM autowriter_usage;
```

### **3.2 Test drafts table**
```sql
-- Insert a test draft (replace with your actual user ID):
INSERT INTO drafts (user_id, title, content, content_type)
VALUES (
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    'Test Draft',
    'This is a test draft to verify the table is working correctly.',
    'blog_post'
);

-- Verify the insertion:
SELECT * FROM drafts;
```

## 🔐 **Step 4: Test Row Level Security (RLS)**

### **4.1 Test RLS policies**
```sql
-- Switch to a different user context to test RLS:
-- (This will be done automatically when you test from the app)

-- Check if policies exist:
SELECT schemaname, tablename, policyname, permissive, roles, cmd, qual
FROM pg_policies 
WHERE tablename IN ('autowriter_usage', 'drafts');
```

## 🚀 **Step 5: Test from the Application**

### **5.1 Test Dashboard Integration**
1. Go to `/dashboard` in your app
2. Check if token balance and plan information loads correctly
3. Verify that the data matches what's in the database

### **5.2 Test Drafts Integration**
1. Go to `/app/autowriter` and generate some content
2. Check if drafts are saved to the database
3. Verify that the dashboard shows recent drafts

## 🐛 **Troubleshooting Common Issues**

### **Issue: "column user_id does not exist"**
- **Solution**: Use the corrected scripts (`-fixed.sql` versions)
- **Cause**: Table was created with incorrect structure

### **Issue: "relation does not exist"**
- **Solution**: Ensure you're running the scripts in the correct database
- **Check**: Verify you're in the right Supabase project

### **Issue: "permission denied"**
- **Solution**: Check if RLS policies are created correctly
- **Verify**: Run the policy verification queries above

### **Issue: "foreign key constraint"**
- **Solution**: Ensure the `users` table exists and has data
- **Check**: Verify auth.users table is populated

## ✅ **Success Criteria**

Your tables are working correctly when:
- ✅ Both tables exist in the database
- ✅ All columns are present with correct data types
- ✅ Sample data is inserted successfully
- ✅ RLS policies are active
- ✅ Dashboard shows live data from the database
- ✅ Drafts are saved and retrieved correctly

## 📞 **Need Help?**

**Common Issues:**
- If you get "column does not exist" errors, use the `-fixed.sql` scripts
- If tables already exist, the scripts will drop and recreate them cleanly
- Make sure you're running scripts in the correct Supabase project

**Need help?** Check the Supabase logs or run the verification queries above to identify any issues.
