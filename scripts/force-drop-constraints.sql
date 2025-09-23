-- 🎯 **Targeted Constraint Cleanup**
-- This script specifically targets the problematic constraint

-- ========================================
-- FORCE DROP SPECIFIC CONSTRAINT
-- ========================================

-- First, let's see what constraints actually exist
SELECT 
    tc.table_name,
    tc.constraint_name,
    tc.constraint_type,
    cc.check_clause
FROM information_schema.table_constraints tc
LEFT JOIN information_schema.check_constraints cc 
    ON tc.constraint_name = cc.constraint_name
WHERE tc.constraint_name = 'system_config_environment_check';

-- Try to drop the specific constraint if it exists
DO $$
DECLARE
    table_exists BOOLEAN;
    constraint_exists BOOLEAN;
BEGIN
    -- Check if table exists
    SELECT EXISTS (
        SELECT FROM information_schema.tables 
        WHERE table_name = 'system_config'
    ) INTO table_exists;
    
    -- Check if constraint exists
    SELECT EXISTS (
        SELECT FROM information_schema.table_constraints 
        WHERE constraint_name = 'system_config_environment_check'
    ) INTO constraint_exists;
    
    RAISE NOTICE 'Table exists: %, Constraint exists: %', table_exists, constraint_exists;
    
    -- If table exists, try to drop the constraint
    IF table_exists AND constraint_exists THEN
        EXECUTE 'ALTER TABLE system_config DROP CONSTRAINT IF EXISTS system_config_environment_check';
        RAISE NOTICE 'Attempted to drop constraint system_config_environment_check';
    END IF;
    
    -- If table exists, drop it completely
    IF table_exists THEN
        EXECUTE 'DROP TABLE system_config CASCADE';
        RAISE NOTICE 'Dropped table system_config';
    END IF;
    
EXCEPTION
    WHEN OTHERS THEN
        RAISE NOTICE 'Error during constraint/table drop: %', SQLERRM;
END $$;

-- Now try to drop the table again
DROP TABLE IF EXISTS system_config CASCADE;

-- Check final status
SELECT 
    CASE 
        WHEN EXISTS (SELECT FROM information_schema.tables WHERE table_name = 'system_config') 
        THEN '❌ Table still exists'
        ELSE '✅ Table successfully removed'
    END as table_status;

SELECT 
    CASE 
        WHEN EXISTS (SELECT FROM information_schema.table_constraints WHERE constraint_name = 'system_config_environment_check') 
        THEN '❌ Constraint still exists'
        ELSE '✅ Constraint successfully removed'
    END as constraint_status;
