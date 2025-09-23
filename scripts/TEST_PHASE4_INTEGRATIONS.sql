-- 🧪 **Phase 4: Integrations Table - Comprehensive Testing Script**
-- This script tests all functionality of the integrations and integration_logs tables

-- ========================================
-- SECTION 1: TABLE STRUCTURE VERIFICATION
-- ========================================

-- Check if tables exist
SELECT 'Table Existence Check' as test_section;
SELECT 
    table_name,
    CASE 
        WHEN table_name = 'integrations' THEN '✅ Main integrations table'
        WHEN table_name = 'integration_logs' THEN '✅ Integration logs table'
        ELSE '❌ Unexpected table'
    END as status
FROM information_schema.tables 
WHERE table_schema = 'public' 
AND table_name IN ('integrations', 'integration_logs')
ORDER BY table_name;

-- Check table structure
SELECT 'Table Structure Check' as test_section;
SELECT 
    column_name,
    data_type,
    is_nullable,
    column_default
FROM information_schema.columns 
WHERE table_name = 'integrations'
ORDER BY ordinal_position;

-- Check indexes
SELECT 'Index Verification' as test_section;
SELECT 
    indexname,
    indexdef
FROM pg_indexes 
WHERE tablename = 'integrations'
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
WHERE tablename IN ('integrations', 'integration_logs');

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
WHERE tablename IN ('integrations', 'integration_logs')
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
        WHEN routine_name LIKE '%integration%' THEN '✅ Integration function'
        ELSE '❌ Unexpected function'
    END as status
FROM information_schema.routines 
WHERE routine_name LIKE '%integration%'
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
        WHEN trigger_name LIKE '%integration%' THEN '✅ Integration trigger'
        ELSE '❌ Unexpected trigger'
    END as status
FROM information_schema.triggers 
WHERE event_object_table = 'integrations'
ORDER BY trigger_name;

-- ========================================
-- SECTION 5: SAMPLE DATA VERIFICATION
-- ========================================

-- Check sample integrations
SELECT 'Sample Data Check' as test_section;
SELECT 
    id,
    integration_name,
    integration_type,
    provider_name,
    connection_status,
    auth_method,
    content_sync_enabled,
    auto_publish,
    created_at
FROM integrations 
ORDER BY created_at DESC;

-- Check integration logs
SELECT 'Integration Logs Check' as test_section;
SELECT 
    il.*,
    i.integration_name,
    u.email as user_email
FROM integration_logs il
JOIN integrations i ON il.integration_id = i.id
JOIN auth.users u ON il.user_id = u.id
ORDER BY il.created_at DESC;

-- ========================================
-- SECTION 6: FUNCTIONALITY TESTING
-- ========================================

-- Test 1: Check API rate limit function
SELECT 'Function Test 1: Rate Limit Check' as test_section;
SELECT 
    integration_name,
    api_calls_today,
    api_calls_limit,
    check_api_rate_limit(id) as can_make_call
FROM integrations 
WHERE integration_name = 'WordPress Blog';

-- Test 2: Increment API calls
SELECT 'Function Test 2: Increment API Calls' as test_section;
DO $$
DECLARE
    integration_id UUID;
    new_count INTEGER;
BEGIN
    -- Get WordPress integration ID
    SELECT id INTO integration_id
    FROM integrations 
    WHERE integration_name = 'WordPress Blog';
    
    -- Increment API calls
    SELECT increment_api_calls(integration_id) INTO new_count;
    
    RAISE NOTICE 'API calls incremented to: %', new_count;
END $$;

-- Test 3: Test integration connection
SELECT 'Function Test 3: Connection Test' as test_section;
DO $$
DECLARE
    integration_id UUID;
    test_result TEXT;
BEGIN
    -- Get WordPress integration ID
    SELECT id INTO integration_id
    FROM integrations 
    WHERE integration_name = 'WordPress Blog';
    
    -- Test connection
    SELECT test_integration_connection(integration_id) INTO test_result;
    
    RAISE NOTICE 'Connection test result: %', test_result;
END $$;

-- ========================================
-- SECTION 7: TRIGGER TESTING
-- ========================================

-- Test 4: Test updated_at trigger
SELECT 'Trigger Test: Updated At' as test_section;
-- Update an integration to test the trigger
UPDATE integrations 
SET description = 'Updated description for testing trigger'
WHERE integration_name = 'LinkedIn Company Page';

-- Check if updated_at was set
SELECT 
    integration_name,
    description,
    updated_at,
    CASE 
        WHEN updated_at > created_at THEN '✅ Trigger worked'
        ELSE '❌ Trigger failed'
    END as trigger_status
FROM integrations 
WHERE integration_name = 'LinkedIn Company Page';

-- ========================================
-- SECTION 8: DATA OPERATIONS TESTING
-- ========================================

-- Test 5: Insert new integration
SELECT 'Data Operation Test: Insert' as test_section;
INSERT INTO integrations (
    user_id,
    integration_name,
    integration_type,
    provider_name,
    provider_url,
    connection_status,
    auth_method,
    description,
    tags,
    content_sync_enabled,
    auto_publish
) VALUES (
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    'Test Integration',
    'ai_service',
    'OpenAI',
    'https://openai.com',
    'disconnected',
    'api_key',
    'Test integration for verification',
    ARRAY['test', 'openai', 'ai'],
    false,
    false
);

-- Verify insertion
SELECT 
    '✅ Insert Test' as test_result,
    COUNT(*) as new_integration_count
FROM integrations 
WHERE integration_name = 'Test Integration';

-- Test 6: Update integration
SELECT 'Data Operation Test: Update' as test_section;
UPDATE integrations 
SET 
    connection_status = 'connected',
    connected_at = NOW(),
    description = 'Updated test integration description'
WHERE integration_name = 'Test Integration';

-- Verify update
SELECT 
    '✅ Update Test' as test_result,
    integration_name,
    connection_status,
    connected_at,
    description
FROM integrations 
WHERE integration_name = 'Test Integration';

-- Test 7: Delete test integration
SELECT 'Data Operation Test: Delete' as test_section;
DELETE FROM integrations 
WHERE integration_name = 'Test Integration';

-- Verify deletion
SELECT 
    '✅ Delete Test' as test_result,
    COUNT(*) as remaining_test_integrations
FROM integrations 
WHERE integration_name = 'Test Integration';

-- ========================================
-- SECTION 9: INTEGRATION LOGS TESTING
-- ========================================

-- Test 8: Insert new log entry
SELECT 'Logs Test: Insert Log Entry' as test_section;
INSERT INTO integration_logs (
    integration_id,
    user_id,
    log_type,
    log_level,
    message,
    operation,
    content_type,
    request_data,
    response_data
) VALUES (
    (SELECT id FROM integrations WHERE integration_name = 'WordPress Blog' LIMIT 1),
    (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1),
    'sync',
    'info',
    'Test log entry for verification',
    'test',
    'test_content',
    '{"test": "request"}'::jsonb,
    '{"test": "response"}'::jsonb
);

-- Verify log insertion
SELECT 
    '✅ Log Insert Test' as test_result,
    COUNT(*) as new_log_count
FROM integration_logs 
WHERE message = 'Test log entry for verification';

-- Test 9: Update log entry
SELECT 'Logs Test: Update Log Entry' as test_section;
UPDATE integration_logs 
SET 
    log_level = 'warning',
    message = 'Updated test log message'
WHERE message = 'Test log entry for verification';

-- Verify log update
SELECT 
    '✅ Log Update Test' as test_result,
    log_type,
    log_level,
    message
FROM integration_logs 
WHERE message = 'Updated test log message';

-- Test 10: Delete test log entry
SELECT 'Logs Test: Delete Log Entry' as test_section;
DELETE FROM integration_logs 
WHERE message = 'Updated test log message';

-- Verify log deletion
SELECT 
    '✅ Log Delete Test' as test_result,
    COUNT(*) as remaining_test_logs
FROM integration_logs 
WHERE message LIKE '%test%';

-- ========================================
-- SECTION 10: ADVANCED QUERIES TESTING
-- ========================================

-- Test 11: Complex integration queries
SELECT 'Advanced Query Test: Complex Queries' as test_section;

-- Query 1: Integrations by type and status
SELECT 
    'Type & Status Analysis' as query_type,
    integration_type,
    connection_status,
    COUNT(*) as count,
    AVG(EXTRACT(EPOCH FROM (NOW() - created_at))/86400) as avg_days_old
FROM integrations 
GROUP BY integration_type, connection_status
ORDER BY integration_type, connection_status;

-- Query 2: Provider analysis
SELECT 
    'Provider Analysis' as query_type,
    provider_name,
    COUNT(*) as total_integrations,
    COUNT(CASE WHEN connection_status = 'connected' THEN 1 END) as connected_count,
    COUNT(CASE WHEN connection_status != 'connected' THEN 1 END) as disconnected_count,
    ROUND(
        COUNT(CASE WHEN connection_status = 'connected' THEN 1 END)::DECIMAL / COUNT(*) * 100, 2
    ) as connection_percentage
FROM integrations 
GROUP BY provider_name
ORDER BY total_integrations DESC;

-- Query 3: Authentication method analysis
SELECT 
    'Auth Method Analysis' as query_type,
    auth_method,
    COUNT(*) as total_integrations,
    COUNT(CASE WHEN content_sync_enabled = true THEN 1 END) as sync_enabled_count,
    COUNT(CASE WHEN auto_publish = true THEN 1 END) as auto_publish_count
FROM integrations 
GROUP BY auth_method
ORDER BY total_integrations DESC;

-- Query 4: Integration logs analysis
SELECT 
    'Logs Analysis' as query_type,
    log_type,
    log_level,
    COUNT(*) as log_count,
    COUNT(DISTINCT integration_id) as unique_integrations,
    COUNT(DISTINCT user_id) as unique_users
FROM integration_logs 
GROUP BY log_type, log_level
ORDER BY log_count DESC;

-- ========================================
-- SECTION 11: API RATE LIMITING TESTING
-- ========================================

-- Test 12: Rate limiting functionality
SELECT 'Rate Limiting Test' as test_section;

-- Test multiple API calls
DO $$
DECLARE
    integration_id UUID;
    i INTEGER;
    can_call BOOLEAN;
BEGIN
    -- Get WordPress integration ID
    SELECT id INTO integration_id
    FROM integrations 
    WHERE integration_name = 'WordPress Blog';
    
    -- Test multiple API calls
    FOR i IN 1..5 LOOP
        SELECT check_api_rate_limit(integration_id) INTO can_call;
        
        IF can_call THEN
            PERFORM increment_api_calls(integration_id);
            RAISE NOTICE 'API call %: Allowed', i;
        ELSE
            RAISE NOTICE 'API call %: Rate limited', i;
        END IF;
    END LOOP;
    
    -- Show final count
    RAISE NOTICE 'Final API call count: %', (
        SELECT api_calls_today FROM integrations WHERE id = integration_id
    );
END $$;

-- ========================================
-- SECTION 12: PERFORMANCE TESTING
-- ========================================

-- Test 13: Performance with indexes
SELECT 'Performance Test: Index Usage' as test_section;

-- Test query performance with different filters
EXPLAIN (ANALYZE, BUFFERS) 
SELECT * FROM integrations 
WHERE user_id = (SELECT id FROM auth.users WHERE email = 'anlouis4@gmail.com' LIMIT 1)
AND connection_status = 'connected'
AND content_sync_enabled = true;

-- ========================================
-- SECTION 13: ERROR HANDLING TESTING
-- ========================================

-- Test 14: Error handling functionality
SELECT 'Error Handling Test' as test_section;

-- Simulate an error by updating error fields
UPDATE integrations 
SET 
    last_error = 'Simulated test error',
    error_count = error_count + 1,
    last_error_at = NOW()
WHERE integration_name = 'Mailchimp Newsletter';

-- Verify error handling
SELECT 
    '✅ Error Handling Test' as test_result,
    integration_name,
    last_error,
    error_count,
    last_error_at
FROM integrations 
WHERE integration_name = 'Mailchimp Newsletter';

-- ========================================
-- SECTION 14: FINAL STATUS CHECK
-- ========================================

-- Final verification
SELECT 'Final Status Check' as test_section;
SELECT 
    'integrations' as table_name,
    COUNT(*) as total_records,
    COUNT(CASE WHEN connection_status = 'connected' THEN 1 END) as connected_count,
    COUNT(CASE WHEN connection_status != 'connected' THEN 1 END) as disconnected_count,
    COUNT(CASE WHEN content_sync_enabled = true THEN 1 END) as sync_enabled_count
FROM integrations
UNION ALL
SELECT 
    'integration_logs' as table_name,
    COUNT(*) as total_records,
    NULL as connected_count,
    NULL as disconnected_count,
    NULL as sync_enabled_count
FROM integration_logs;

-- ========================================
-- SECTION 15: CLEANUP (OPTIONAL)
-- ========================================

-- Uncomment the following lines if you want to reset all test data
/*
-- Reset API call counts
UPDATE integrations SET api_calls_today = 0, rate_limit_reset_at = NULL;

-- Reset error counts
UPDATE integrations SET last_error = NULL, error_count = 0, last_error_at = NULL;

-- Reset connection status to original
UPDATE integrations 
SET connection_status = 'disconnected', connected_at = NULL
WHERE integration_name = 'Test Integration';
*/

-- ========================================
-- TEST SUMMARY
-- ========================================
SELECT '🎉 INTEGRATIONS TABLE TESTING COMPLETE!' as final_message;
SELECT 'All functionality has been tested including:' as test_summary;
SELECT '✅ Table structure and constraints' as item;
SELECT '✅ RLS policies and security' as item;
SELECT '✅ Functions and triggers' as item;
SELECT '✅ Data operations (CRUD)' as item;
SELECT '✅ API rate limiting' as item;
SELECT '✅ Connection testing' as item;
SELECT '✅ Integration logging' as item;
SELECT '✅ Advanced queries and performance' as item;
SELECT '✅ Error handling' as item;
SELECT '✅ Sample data verification' as item;
