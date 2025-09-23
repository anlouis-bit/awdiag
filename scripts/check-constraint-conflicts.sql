-- 🔍 **Diagnostic Script: Check for Constraint Conflicts**
-- Run this to see what's causing the duplicate constraint error

-- ========================================
-- CHECK EXISTING CONSTRAINTS
-- ========================================

-- Check for any existing system_config constraints
SELECT 
    tc.table_name,
    tc.constraint_name,
    tc.constraint_type,
    cc.check_clause
FROM information_schema.table_constraints tc
LEFT JOIN information_schema.check_constraints cc 
    ON tc.constraint_name = cc.constraint_name
WHERE tc.table_name = 'system_config' 
   OR tc.constraint_name LIKE '%system_config%'
   OR tc.constraint_name LIKE '%environment_check%';

-- Check for any existing tables with similar names
SELECT table_name 
FROM information_schema.tables 
WHERE table_name LIKE '%system%' 
   OR table_name LIKE '%config%';

-- Check for any existing functions with similar names
SELECT routine_name 
FROM information_schema.routines 
WHERE routine_name LIKE '%system_config%'
   OR routine_name LIKE '%config%';

-- Check for any existing triggers
SELECT 
    trigger_name,
    event_object_table
FROM information_schema.triggers 
WHERE event_object_table = 'system_config'
   OR trigger_name LIKE '%system_config%';

-- Check for any existing policies
SELECT 
    schemaname,
    tablename,
    policyname
FROM pg_policies 
WHERE tablename = 'system_config'
   OR policyname LIKE '%system_config%';

-- Check for any existing indexes
SELECT 
    indexname,
    tablename
FROM pg_indexes 
WHERE tablename = 'system_config'
   OR indexname LIKE '%system_config%';

-- Check current database state
SELECT 
    'Current Database' as info,
    current_database() as database_name,
    current_user as current_user,
    version() as postgres_version;
