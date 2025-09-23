# 🧪 **Phase 3 Testing Guide: Analytics & Templates**

This guide will test the newly created Phase 3 tables to ensure they're working correctly.

---

## 📊 **Table 1: Analytics Table Testing**

### **Step 1: Verify Table Structure**
```sql
-- Check if the table exists
SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public' 
AND table_name = 'analytics';

-- Check the table structure
\d analytics

-- Check if indexes were created
SELECT indexname, indexdef 
FROM pg_indexes 
WHERE tablename = 'analytics';
```

### **Step 2: Test Row Level Security (RLS)**
```sql
-- Check if RLS is enabled
SELECT schemaname, tablename, rowsecurity 
FROM pg_tables 
WHERE tablename = 'analytics';

-- Check existing policies
SELECT policyname, permissive, roles, cmd, qual 
FROM pg_policies 
WHERE tablename = 'analytics';
```

### **Step 3: Test Sample Data**
```sql
-- View the sample analytics data
SELECT 
    id,
    user_id,
    page_visited,
    time_spent_seconds,
    actions_performed,
    content_type,
    engagement_score,
    completion_rate,
    device_type,
    conversion_event,
    created_at
FROM analytics 
ORDER BY created_at DESC;
```

### **Step 4: Test User-Specific Access**
```sql
-- Test as authenticated user (this should show only user's own data)
-- First, get your user ID
SELECT id, email FROM auth.users WHERE email = 'anlouis4@gmail.com';

-- Then test the analytics access
SELECT COUNT(*) as total_records FROM analytics;
```

### **Step 5: Test Engagement Score Function**
```sql
-- Test the engagement score calculation function
SELECT 
    calculate_engagement_score(300, 8, 0.95) as high_engagement,
    calculate_engagement_score(60, 2, 0.30) as low_engagement,
    calculate_engagement_score(180, 5, 0.75) as medium_engagement;
```

---

## 🎨 **Table 2: Templates & Categories Table Testing**

### **Step 1: Verify Table Structure**
```sql
-- Check if the table exists
SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public' 
AND table_name = 'templates_categories';

-- Check the table structure
\d templates_categories

-- Check if indexes were created
SELECT indexname, indexdef 
FROM pg_indexes 
WHERE tablename = 'templates_categories';
```

### **Step 2: Test RLS and Policies**
```sql
-- Check if RLS is enabled
SELECT schemaname, tablename, rowsecurity 
FROM pg_tables 
WHERE tablename = 'templates_categories';

-- Check existing policies
SELECT policyname, permissive, roles, cmd, qual 
FROM pg_policies 
WHERE tablename = 'templates_categories';
```

### **Step 3: Insert Sample Template Data**
```sql
-- Insert sample templates for testing
INSERT INTO templates_categories (
    template_name,
    template_description,
    template_content,
    template_type,
    category,
    subcategory,
    tags,
    access_level,
    plan_requirement,
    created_by,
    is_official,
    estimated_words,
    estimated_tokens
) VALUES 
(
    'Blog Post - How-To Guide',
    'A comprehensive how-to guide template for educational content',
    '{"introduction": "Start with a compelling hook", "steps": "Numbered steps with examples", "conclusion": "Summarize key takeaways"}',
    'blog',
    'Educational',
    'How-To',
    ARRAY['how-to', 'educational', 'blog'],
    'public',
    'Launch',
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    true,
    1500,
    600
),
(
    'Newsletter - Industry Update',
    'Professional newsletter template for industry insights',
    '{"header": "Industry headline", "key_points": "3-4 main insights", "call_to_action": "Engagement prompt"}',
    'newsletter',
    'Professional',
    'Industry',
    ARRAY['newsletter', 'professional', 'industry'],
    'premium',
    'Grow',
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    true,
    800,
    320
),
(
    'Social Media - Product Launch',
    'Exciting social media template for product announcements',
    '{"hook": "Attention-grabbing opening", "benefits": "Key product benefits", "urgency": "Limited time offer"}',
    'social',
    'Marketing',
    'Product Launch',
    ARRAY['social', 'marketing', 'product'],
    'premium',
    'Dominate',
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    true,
    200,
    80
);
```

### **Step 4: Test Template Access by Plan**
```sql
-- Test public template access (should be visible to all)
SELECT 
    template_name,
    template_type,
    category,
    access_level,
    plan_requirement
FROM templates_categories 
WHERE access_level = 'public';

-- Test premium template access (should be visible to Grow+ users)
SELECT 
    template_name,
    template_type,
    category,
    access_level,
    plan_requirement
FROM templates_categories 
WHERE access_level = 'premium';

-- Test admin-only templates
SELECT 
    template_name,
    template_type,
    category,
    access_level,
    plan_requirement
FROM templates_categories 
WHERE access_level = 'admin_only';
```

### **Step 5: Test Template Search and Filtering**
```sql
-- Search templates by category
SELECT template_name, template_type, tags 
FROM templates_categories 
WHERE category = 'Educational';

-- Search templates by tags
SELECT template_name, template_type, category 
FROM templates_categories 
WHERE 'how-to' = ANY(tags);

-- Search templates by estimated word count
SELECT template_name, estimated_words, template_type 
FROM templates_categories 
WHERE estimated_words BETWEEN 500 AND 2000;
```

---

## 🔍 **Advanced Testing Scenarios**

### **Test 1: Cross-Table Relationships**
```sql
-- Test relationship between analytics and content_history
SELECT 
    a.page_visited,
    a.time_spent_seconds,
    a.engagement_score,
    ch.title,
    ch.content_type
FROM analytics a
LEFT JOIN content_history ch ON a.content_id = ch.id
WHERE a.content_id IS NOT NULL
LIMIT 5;
```

### **Test 2: Template Usage Analytics**
```sql
-- Create a view to track template performance
CREATE OR REPLACE VIEW template_performance AS
SELECT 
    tc.template_name,
    tc.template_type,
    tc.category,
    tc.usage_count,
    tc.success_rate,
    tc.average_rating,
    COUNT(a.id) as analytics_count
FROM templates_categories tc
LEFT JOIN analytics a ON tc.id::text = a.content_type
GROUP BY tc.id, tc.template_name, tc.template_type, tc.category, tc.usage_count, tc.success_rate, tc.average_rating;

-- Test the view
SELECT * FROM template_performance ORDER BY usage_count DESC;
```

### **Test 3: User Behavior Analysis**
```sql
-- Analyze user behavior patterns
SELECT 
    page_visited,
    AVG(time_spent_seconds) as avg_time,
    AVG(actions_performed) as avg_actions,
    AVG(engagement_score) as avg_engagement,
    COUNT(*) as visit_count
FROM analytics
GROUP BY page_visited
ORDER BY visit_count DESC;
```

---

## ✅ **Success Criteria**

### **Analytics Table** ✅
- [ ] Table exists and has correct structure
- [ ] RLS is enabled with proper policies
- [ ] Sample data is accessible
- [ ] Engagement score function works
- [ ] User-specific access is enforced

### **Templates & Categories Table** ✅
- [ ] Table exists and has correct structure
- [ ] RLS is enabled with proper policies
- [ ] Sample templates are inserted
- [ ] Plan-based access control works
- [ ] Search and filtering functions work

### **Integration Testing** ✅
- [ ] Cross-table relationships work
- [ ] Template performance tracking works
- [ ] User behavior analysis is functional

---

## 🚨 **Troubleshooting**

### **Common Issues:**
1. **RLS Policy Errors**: Check if policies are created correctly
2. **Permission Denied**: Verify user authentication and role
3. **Function Errors**: Check if trigger functions are created
4. **Index Issues**: Verify indexes were created successfully

### **Debug Commands:**
```sql
-- Check table permissions
SELECT grantee, privilege_type 
FROM information_schema.role_table_grants 
WHERE table_name = 'analytics';

-- Check function existence
SELECT routine_name, routine_type 
FROM information_schema.routines 
WHERE routine_name LIKE '%analytics%';

-- Check trigger existence
SELECT trigger_name, event_manipulation, action_statement 
FROM information_schema.triggers 
WHERE event_object_table = 'analytics';
```

---

## 🎯 **Next Steps After Testing**

Once Phase 3 testing is complete:
1. **Verify all success criteria are met**
2. **Document any issues found**
3. **Move to Phase 4: Advanced Features**
4. **Create user management and notification tables**

---

**Happy Testing! 🧪✨**
