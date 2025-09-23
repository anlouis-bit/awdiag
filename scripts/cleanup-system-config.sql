-- 🧹 **Force Cleanup Script for system_config Table**
-- Run this BEFORE running create-system-config-table.sql

-- ========================================
-- AGGRESSIVE CLEANUP
-- ========================================

-- First, try to drop the table with CASCADE
DROP TABLE IF EXISTS system_config CASCADE;

-- Force disconnect any active connections to this table
SELECT pg_terminate_backend(pid) 
FROM pg_stat_activity 
WHERE datname = current_database() 
AND state = 'active' 
AND query LIKE '%system_config%';

-- Wait a moment for connections to close
SELECT pg_sleep(1);

-- Try to drop again
DROP TABLE IF EXISTS system_config CASCADE;

-- Check if table still exists
DO $$
BEGIN
    IF EXISTS (SELECT FROM information_schema.tables WHERE table_name = 'system_config') THEN
        RAISE NOTICE 'Table system_config still exists - attempting force drop';
        
        -- Try to drop with force
        EXECUTE 'DROP TABLE system_config CASCADE';
    ELSE
        RAISE NOTICE 'Table system_config successfully dropped';
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        RAISE NOTICE 'Error during force drop: %', SQLERRM;
END $$;

-- Clean up any orphaned functions
DROP FUNCTION IF EXISTS update_system_config_updated_at() CASCADE;
DROP FUNCTION IF EXISTS validate_system_config_value() CASCADE;
DROP FUNCTION IF EXISTS track_system_config_changes() CASCADE;
DROP FUNCTION IF EXISTS get_config_value(VARCHAR) CASCADE;
DROP FUNCTION IF EXISTS get_config_json(VARCHAR, JSONB) CASCADE;
DROP FUNCTION IF EXISTS is_feature_enabled(VARCHAR) CASCADE;
DROP FUNCTION IF EXISTS get_config_by_category(VARCHAR, VARCHAR) CASCADE;
DROP FUNCTION IF EXISTS update_config_with_audit(VARCHAR, TEXT, UUID, TEXT, VARCHAR) CASCADE;

-- Verify cleanup
SELECT 
    CASE 
        WHEN EXISTS (SELECT FROM information_schema.tables WHERE table_name = 'system_config') 
        THEN '❌ Table still exists - manual cleanup needed'
        ELSE '✅ Table successfully removed'
    END as cleanup_status;
