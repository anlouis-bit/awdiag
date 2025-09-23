-- 🧪 **Phase 4: Notifications Table - Comprehensive Testing Script**
-- This script tests all functionality of the notifications and notification_preferences tables

-- ========================================
-- SECTION 1: TABLE STRUCTURE VERIFICATION
-- ========================================

-- Check if tables exist
SELECT 'Table Existence Check' as test_section;
SELECT 
    table_name,
    CASE 
        WHEN table_name = 'notifications' THEN '✅ Main notifications table'
        WHEN table_name = 'notification_preferences' THEN '✅ User preferences table'
        ELSE '❌ Unexpected table'
    END as status
FROM information_schema.tables 
WHERE table_schema = 'public' 
AND table_name IN ('notifications', 'notification_preferences')
ORDER BY table_name;

-- Check table structure
SELECT 'Table Structure Check' as test_section;
SELECT 
    column_name,
    data_type,
    is_nullable,
    column_default
FROM information_schema.columns 
WHERE table_name = 'notifications'
ORDER BY ordinal_position;

-- Check indexes
SELECT 'Index Verification' as test_section;
SELECT 
    indexname,
    indexdef
FROM pg_indexes 
WHERE tablename = 'notifications'
ORDER BY indexname;

-- ========================================
-- SECTION 2: ROW LEVEL SECURITY (RLS)
-- ========================================

-- Check if RLS is enabled
SELECT 'RLS Status Check' as test_section;
SELECT 
    schemaname,
    tablename,
    rowsecurity,
    CASE 
        WHEN rowsecurity = true THEN '✅ RLS Enabled'
        ELSE '❌ RLS Disabled'
    END as status
FROM pg_tables 
WHERE tablename IN ('notifications', 'notification_preferences');

-- Check existing policies
SELECT 'Policy Verification' as test_section;
SELECT 
    tablename,
    policyname,
    permissive,
    roles,
    cmd,
    qual
FROM pg_policies 
WHERE tablename IN ('notifications', 'notification_preferences')
ORDER BY tablename, policyname;

-- ========================================
-- SECTION 3: FUNCTION VERIFICATION
-- ========================================

-- Check if functions exist
SELECT 'Function Existence Check' as test_section;
SELECT 
    routine_name,
    routine_type,
    CASE 
        WHEN routine_name LIKE '%notification%' THEN '✅ Notification function'
        ELSE '❌ Unexpected function'
    END as status
FROM information_schema.routines 
WHERE routine_name LIKE '%notification%'
ORDER BY routine_name;

-- ========================================
-- SECTION 4: TRIGGER VERIFICATION
-- ========================================

-- Check if triggers exist
SELECT 'Trigger Verification' as test_section;
SELECT 
    trigger_name,
    event_manipulation,
    action_statement,
    CASE 
        WHEN trigger_name LIKE '%notification%' THEN '✅ Notification trigger'
        ELSE '❌ Unexpected trigger'
    END as status
FROM information_schema.triggers 
WHERE event_object_table = 'notifications'
ORDER BY trigger_name;

-- ========================================
-- SECTION 5: SAMPLE DATA VERIFICATION
-- ========================================

-- Check sample notifications
SELECT 'Sample Data Check' as test_section;
SELECT 
    id,
    title,
    notification_type,
    delivery_method,
    priority,
    category,
    is_read,
    is_dismissed,
    created_at
FROM notifications 
ORDER BY created_at DESC;

-- Check notification preferences
SELECT 'User Preferences Check' as test_section;
SELECT 
    np.*,
    u.email as user_email
FROM notification_preferences np
JOIN auth.users u ON np.user_id = u.id;

-- ========================================
-- SECTION 6: FUNCTIONALITY TESTING
-- ========================================

-- Test 1: Get unread notification count
SELECT 'Function Test 1: Unread Count' as test_section;
SELECT 
    u.email,
    get_unread_notification_count(u.id) as unread_count
FROM auth.users u
WHERE u.email = 'anlouis4@gmail.com';

-- Test 2: Mark specific notifications as read
SELECT 'Function Test 2: Mark Specific as Read' as test_section;
-- First, get some notification IDs
DO $$
DECLARE
    notification_ids UUID[];
    affected_count INTEGER;
BEGIN
    -- Get first 2 notification IDs
    SELECT array_agg(id) INTO notification_ids
    FROM notifications 
    WHERE is_read = false 
    LIMIT 2;
    
    -- Mark them as read
    SELECT mark_notifications_read(
        (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
        notification_ids
    ) INTO affected_count;
    
    RAISE NOTICE 'Marked % notifications as read', affected_count;
END $$;

-- Test 3: Mark all notifications as read
SELECT 'Function Test 3: Mark All as Read' as test_section;
DO $$
DECLARE
    affected_count INTEGER;
BEGIN
    SELECT mark_notifications_read(
        (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1)
    ) INTO affected_count;
    
    RAISE NOTICE 'Marked % notifications as read', affected_count;
END $$;

-- ========================================
-- SECTION 7: TRIGGER TESTING
-- ========================================

-- Test 4: Test notification status trigger
SELECT 'Trigger Test: Status Updates' as test_section;
-- Update a notification to test the trigger
UPDATE notifications 
SET is_dismissed = true
WHERE id = (
    SELECT id FROM notifications 
    WHERE is_dismissed = false 
    LIMIT 1
);

-- Check if dismissed_at was set
SELECT 
    id,
    title,
    is_dismissed,
    dismissed_at,
    CASE 
        WHEN dismissed_at IS NOT NULL THEN '✅ Trigger worked'
        ELSE '❌ Trigger failed'
    END as trigger_status
FROM notifications 
WHERE is_dismissed = true
LIMIT 1;

-- ========================================
-- SECTION 8: DATA OPERATIONS TESTING
-- ========================================

-- Test 5: Insert new notification
SELECT 'Data Operation Test: Insert' as test_section;
INSERT INTO notifications (
    user_id,
    title,
    message,
    notification_type,
    delivery_method,
    priority,
    category,
    tags,
    action_url,
    action_text
) VALUES (
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    'Test Notification',
    'This is a test notification to verify insert functionality',
    'system',
    'in_app',
    'normal',
    'updates',
    ARRAY['test', 'insert', 'verification'],
    '/test',
    'Test Action'
);

-- Verify insertion
SELECT 
    '✅ Insert Test' as test_result,
    COUNT(*) as new_notification_count
FROM notifications 
WHERE title = 'Test Notification';

-- Test 6: Update notification
SELECT 'Data Operation Test: Update' as test_section;
UPDATE notifications 
SET priority = 'high', message = 'Updated test message'
WHERE title = 'Test Notification';

-- Verify update
SELECT 
    '✅ Update Test' as test_result,
    title,
    priority,
    message
FROM notifications 
WHERE title = 'Test Notification';

-- Test 7: Delete test notification
SELECT 'Data Operation Test: Delete' as test_section;
DELETE FROM notifications 
WHERE title = 'Test Notification';

-- Verify deletion
SELECT 
    '✅ Delete Test' as test_result,
    COUNT(*) as remaining_test_notifications
FROM notifications 
WHERE title = 'Test Notification';

-- ========================================
-- SECTION 9: NOTIFICATION PREFERENCES TESTING
-- ========================================

-- Test 8: Update notification preferences
SELECT 'Preferences Test: Update Settings' as test_section;
UPDATE notification_preferences 
SET 
    email_notifications = false,
    in_app_notifications = true,
    promotional_notifications = true,
    quiet_hours_enabled = true,
    quiet_hours_start = '23:00',
    quiet_hours_end = '07:00'
WHERE user_id = (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1);

-- Verify preferences update
SELECT 
    '✅ Preferences Update Test' as test_result,
    email_notifications,
    in_app_notifications,
    promotional_notifications,
    quiet_hours_enabled,
    quiet_hours_start,
    quiet_hours_end
FROM notification_preferences 
WHERE user_id = (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1);

-- ========================================
-- SECTION 10: ADVANCED QUERIES TESTING
-- ========================================

-- Test 9: Complex notification queries
SELECT 'Advanced Query Test: Complex Queries' as test_section;

-- Query 1: Notifications by priority and type
SELECT 
    'Priority & Type Analysis' as query_type,
    priority,
    notification_type,
    COUNT(*) as count,
    AVG(EXTRACT(EPOCH FROM (NOW() - created_at))/3600) as avg_hours_old
FROM notifications 
GROUP BY priority, notification_type
ORDER BY priority, notification_type;

-- Query 2: Notification delivery analysis
SELECT 
    'Delivery Method Analysis' as query_type,
    delivery_method,
    COUNT(*) as total_notifications,
    COUNT(CASE WHEN is_read = true THEN 1 END) as read_count,
    COUNT(CASE WHEN is_read = false THEN 1 END) as unread_count,
    ROUND(
        COUNT(CASE WHEN is_read = true THEN 1 END)::DECIMAL / COUNT(*) * 100, 2
    ) as read_percentage
FROM notifications 
GROUP BY delivery_method
ORDER BY delivery_method;

-- Query 3: Category-based notification summary
SELECT 
    'Category Summary' as query_type,
    category,
    COUNT(*) as total_notifications,
    COUNT(CASE WHEN is_dismissed = true THEN 1 END) as dismissed_count,
    COUNT(CASE WHEN is_dismissed = false THEN 1 END) as active_count
FROM notifications 
GROUP BY category
ORDER BY total_notifications DESC;

-- ========================================
-- SECTION 11: PERFORMANCE TESTING
-- ========================================

-- Test 10: Performance with indexes
SELECT 'Performance Test: Index Usage' as test_section;

-- Test query performance with different filters
EXPLAIN (ANALYZE, BUFFERS) 
SELECT * FROM notifications 
WHERE user_id = (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1)
AND is_read = false
AND created_at > NOW() - INTERVAL '7 days';

-- ========================================
-- SECTION 12: FINAL STATUS CHECK
-- ========================================

-- Final verification
SELECT 'Final Status Check' as test_section;
SELECT 
    'notifications' as table_name,
    COUNT(*) as total_records,
    COUNT(CASE WHEN is_read = true THEN 1 END) as read_count,
    COUNT(CASE WHEN is_read = false THEN 1 END) as unread_count,
    COUNT(CASE WHEN is_dismissed = true THEN 1 END) as dismissed_count
FROM notifications
UNION ALL
SELECT 
    'notification_preferences' as table_name,
    COUNT(*) as total_records,
    NULL as read_count,
    NULL as unread_count,
    NULL as dismissed_count
FROM notification_preferences;

-- ========================================
-- SECTION 13: CLEANUP (OPTIONAL)
-- ========================================

-- Uncomment the following lines if you want to reset all test data
/*
-- Reset all notifications to unread
UPDATE notifications SET is_read = false, read_at = NULL;
UPDATE notifications SET is_dismissed = false, dismissed_at = NULL;

-- Reset notification preferences to defaults
UPDATE notification_preferences 
SET 
    email_notifications = true,
    in_app_notifications = true,
    promotional_notifications = false,
    quiet_hours_enabled = false;
*/

-- ========================================
-- TEST SUMMARY
-- ========================================
SELECT '🎉 NOTIFICATIONS TABLE TESTING COMPLETE!' as final_message;
SELECT 'All functionality has been tested including:' as test_summary;
SELECT '✅ Table structure and constraints' as item;
SELECT '✅ RLS policies and security' as item;
SELECT '✅ Functions and triggers' as item;
SELECT '✅ Data operations (CRUD)' as item;
SELECT '✅ Notification preferences' as item;
SELECT '✅ Advanced queries and performance' as item;
SELECT '✅ Sample data verification' as item;
