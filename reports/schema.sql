--
-- PostgreSQL database dump
--

\restrict 74o3Y67QMXakm27qPCoVobYhTJOfnL8JhEkTDFQOQw5zwvMtFGhG6yx20KzOd62

-- Dumped from database version 17.4
-- Dumped by pg_dump version 17.6

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: auth; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA auth;


--
-- Name: extensions; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA extensions;


--
-- Name: graphql; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA graphql;


--
-- Name: graphql_public; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA graphql_public;


--
-- Name: pgbouncer; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA pgbouncer;


--
-- Name: realtime; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA realtime;


--
-- Name: storage; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA storage;


--
-- Name: supabase_migrations; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA supabase_migrations;


--
-- Name: vault; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA vault;


--
-- Name: pg_graphql; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_graphql WITH SCHEMA graphql;


--
-- Name: EXTENSION pg_graphql; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION pg_graphql IS 'pg_graphql: GraphQL support';


--
-- Name: pg_stat_statements; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_stat_statements WITH SCHEMA extensions;


--
-- Name: EXTENSION pg_stat_statements; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION pg_stat_statements IS 'track planning and execution statistics of all SQL statements executed';


--
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA extensions;


--
-- Name: EXTENSION pgcrypto; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION pgcrypto IS 'cryptographic functions';


--
-- Name: supabase_vault; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS supabase_vault WITH SCHEMA vault;


--
-- Name: EXTENSION supabase_vault; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION supabase_vault IS 'Supabase Vault Extension';


--
-- Name: uuid-ossp; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA extensions;


--
-- Name: EXTENSION "uuid-ossp"; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION "uuid-ossp" IS 'generate universally unique identifiers (UUIDs)';


--
-- Name: aal_level; Type: TYPE; Schema: auth; Owner: -
--

CREATE TYPE auth.aal_level AS ENUM (
    'aal1',
    'aal2',
    'aal3'
);


--
-- Name: code_challenge_method; Type: TYPE; Schema: auth; Owner: -
--

CREATE TYPE auth.code_challenge_method AS ENUM (
    's256',
    'plain'
);


--
-- Name: factor_status; Type: TYPE; Schema: auth; Owner: -
--

CREATE TYPE auth.factor_status AS ENUM (
    'unverified',
    'verified'
);


--
-- Name: factor_type; Type: TYPE; Schema: auth; Owner: -
--

CREATE TYPE auth.factor_type AS ENUM (
    'totp',
    'webauthn',
    'phone'
);


--
-- Name: oauth_registration_type; Type: TYPE; Schema: auth; Owner: -
--

CREATE TYPE auth.oauth_registration_type AS ENUM (
    'dynamic',
    'manual'
);


--
-- Name: one_time_token_type; Type: TYPE; Schema: auth; Owner: -
--

CREATE TYPE auth.one_time_token_type AS ENUM (
    'confirmation_token',
    'reauthentication_token',
    'recovery_token',
    'email_change_token_new',
    'email_change_token_current',
    'phone_change_token'
);


--
-- Name: action; Type: TYPE; Schema: realtime; Owner: -
--

CREATE TYPE realtime.action AS ENUM (
    'INSERT',
    'UPDATE',
    'DELETE',
    'TRUNCATE',
    'ERROR'
);


--
-- Name: equality_op; Type: TYPE; Schema: realtime; Owner: -
--

CREATE TYPE realtime.equality_op AS ENUM (
    'eq',
    'neq',
    'lt',
    'lte',
    'gt',
    'gte',
    'in'
);


--
-- Name: user_defined_filter; Type: TYPE; Schema: realtime; Owner: -
--

CREATE TYPE realtime.user_defined_filter AS (
	column_name text,
	op realtime.equality_op,
	value text
);


--
-- Name: wal_column; Type: TYPE; Schema: realtime; Owner: -
--

CREATE TYPE realtime.wal_column AS (
	name text,
	type_name text,
	type_oid oid,
	value jsonb,
	is_pkey boolean,
	is_selectable boolean
);


--
-- Name: wal_rls; Type: TYPE; Schema: realtime; Owner: -
--

CREATE TYPE realtime.wal_rls AS (
	wal jsonb,
	is_rls_enabled boolean,
	subscription_ids uuid[],
	errors text[]
);


--
-- Name: buckettype; Type: TYPE; Schema: storage; Owner: -
--

CREATE TYPE storage.buckettype AS ENUM (
    'STANDARD',
    'ANALYTICS'
);


--
-- Name: email(); Type: FUNCTION; Schema: auth; Owner: -
--

CREATE FUNCTION auth.email() RETURNS text
    LANGUAGE sql STABLE
    AS $$
  select 
  coalesce(
    nullif(current_setting('request.jwt.claim.email', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'email')
  )::text
$$;


--
-- Name: FUNCTION email(); Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON FUNCTION auth.email() IS 'Deprecated. Use auth.jwt() -> ''email'' instead.';


--
-- Name: jwt(); Type: FUNCTION; Schema: auth; Owner: -
--

CREATE FUNCTION auth.jwt() RETURNS jsonb
    LANGUAGE sql STABLE
    AS $$
  select 
    coalesce(
        nullif(current_setting('request.jwt.claim', true), ''),
        nullif(current_setting('request.jwt.claims', true), '')
    )::jsonb
$$;


--
-- Name: role(); Type: FUNCTION; Schema: auth; Owner: -
--

CREATE FUNCTION auth.role() RETURNS text
    LANGUAGE sql STABLE
    AS $$
  select 
  coalesce(
    nullif(current_setting('request.jwt.claim.role', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'role')
  )::text
$$;


--
-- Name: FUNCTION role(); Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON FUNCTION auth.role() IS 'Deprecated. Use auth.jwt() -> ''role'' instead.';


--
-- Name: uid(); Type: FUNCTION; Schema: auth; Owner: -
--

CREATE FUNCTION auth.uid() RETURNS uuid
    LANGUAGE sql STABLE
    AS $$
  select 
  coalesce(
    nullif(current_setting('request.jwt.claim.sub', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'sub')
  )::uuid
$$;


--
-- Name: FUNCTION uid(); Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON FUNCTION auth.uid() IS 'Deprecated. Use auth.jwt() -> ''sub'' instead.';


--
-- Name: grant_pg_cron_access(); Type: FUNCTION; Schema: extensions; Owner: -
--

CREATE FUNCTION extensions.grant_pg_cron_access() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  IF EXISTS (
    SELECT
    FROM pg_event_trigger_ddl_commands() AS ev
    JOIN pg_extension AS ext
    ON ev.objid = ext.oid
    WHERE ext.extname = 'pg_cron'
  )
  THEN
    grant usage on schema cron to postgres with grant option;

    alter default privileges in schema cron grant all on tables to postgres with grant option;
    alter default privileges in schema cron grant all on functions to postgres with grant option;
    alter default privileges in schema cron grant all on sequences to postgres with grant option;

    alter default privileges for user supabase_admin in schema cron grant all
        on sequences to postgres with grant option;
    alter default privileges for user supabase_admin in schema cron grant all
        on tables to postgres with grant option;
    alter default privileges for user supabase_admin in schema cron grant all
        on functions to postgres with grant option;

    grant all privileges on all tables in schema cron to postgres with grant option;
    revoke all on table cron.job from postgres;
    grant select on table cron.job to postgres with grant option;
  END IF;
END;
$$;


--
-- Name: FUNCTION grant_pg_cron_access(); Type: COMMENT; Schema: extensions; Owner: -
--

COMMENT ON FUNCTION extensions.grant_pg_cron_access() IS 'Grants access to pg_cron';


--
-- Name: grant_pg_graphql_access(); Type: FUNCTION; Schema: extensions; Owner: -
--

CREATE FUNCTION extensions.grant_pg_graphql_access() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $_$
DECLARE
    func_is_graphql_resolve bool;
BEGIN
    func_is_graphql_resolve = (
        SELECT n.proname = 'resolve'
        FROM pg_event_trigger_ddl_commands() AS ev
        LEFT JOIN pg_catalog.pg_proc AS n
        ON ev.objid = n.oid
    );

    IF func_is_graphql_resolve
    THEN
        -- Update public wrapper to pass all arguments through to the pg_graphql resolve func
        DROP FUNCTION IF EXISTS graphql_public.graphql;
        create or replace function graphql_public.graphql(
            "operationName" text default null,
            query text default null,
            variables jsonb default null,
            extensions jsonb default null
        )
            returns jsonb
            language sql
        as $$
            select graphql.resolve(
                query := query,
                variables := coalesce(variables, '{}'),
                "operationName" := "operationName",
                extensions := extensions
            );
        $$;

        -- This hook executes when `graphql.resolve` is created. That is not necessarily the last
        -- function in the extension so we need to grant permissions on existing entities AND
        -- update default permissions to any others that are created after `graphql.resolve`
        grant usage on schema graphql to postgres, anon, authenticated, service_role;
        grant select on all tables in schema graphql to postgres, anon, authenticated, service_role;
        grant execute on all functions in schema graphql to postgres, anon, authenticated, service_role;
        grant all on all sequences in schema graphql to postgres, anon, authenticated, service_role;
        alter default privileges in schema graphql grant all on tables to postgres, anon, authenticated, service_role;
        alter default privileges in schema graphql grant all on functions to postgres, anon, authenticated, service_role;
        alter default privileges in schema graphql grant all on sequences to postgres, anon, authenticated, service_role;

        -- Allow postgres role to allow granting usage on graphql and graphql_public schemas to custom roles
        grant usage on schema graphql_public to postgres with grant option;
        grant usage on schema graphql to postgres with grant option;
    END IF;

END;
$_$;


--
-- Name: FUNCTION grant_pg_graphql_access(); Type: COMMENT; Schema: extensions; Owner: -
--

COMMENT ON FUNCTION extensions.grant_pg_graphql_access() IS 'Grants access to pg_graphql';


--
-- Name: grant_pg_net_access(); Type: FUNCTION; Schema: extensions; Owner: -
--

CREATE FUNCTION extensions.grant_pg_net_access() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  IF EXISTS (
    SELECT 1
    FROM pg_event_trigger_ddl_commands() AS ev
    JOIN pg_extension AS ext
    ON ev.objid = ext.oid
    WHERE ext.extname = 'pg_net'
  )
  THEN
    IF NOT EXISTS (
      SELECT 1
      FROM pg_roles
      WHERE rolname = 'supabase_functions_admin'
    )
    THEN
      CREATE USER supabase_functions_admin NOINHERIT CREATEROLE LOGIN NOREPLICATION;
    END IF;

    GRANT USAGE ON SCHEMA net TO supabase_functions_admin, postgres, anon, authenticated, service_role;

    IF EXISTS (
      SELECT FROM pg_extension
      WHERE extname = 'pg_net'
      -- all versions in use on existing projects as of 2025-02-20
      -- version 0.12.0 onwards don't need these applied
      AND extversion IN ('0.2', '0.6', '0.7', '0.7.1', '0.8', '0.10.0', '0.11.0')
    ) THEN
      ALTER function net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) SECURITY DEFINER;
      ALTER function net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) SECURITY DEFINER;

      ALTER function net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) SET search_path = net;
      ALTER function net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) SET search_path = net;

      REVOKE ALL ON FUNCTION net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) FROM PUBLIC;
      REVOKE ALL ON FUNCTION net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) FROM PUBLIC;

      GRANT EXECUTE ON FUNCTION net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) TO supabase_functions_admin, postgres, anon, authenticated, service_role;
      GRANT EXECUTE ON FUNCTION net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) TO supabase_functions_admin, postgres, anon, authenticated, service_role;
    END IF;
  END IF;
END;
$$;


--
-- Name: FUNCTION grant_pg_net_access(); Type: COMMENT; Schema: extensions; Owner: -
--

COMMENT ON FUNCTION extensions.grant_pg_net_access() IS 'Grants access to pg_net';


--
-- Name: pgrst_ddl_watch(); Type: FUNCTION; Schema: extensions; Owner: -
--

CREATE FUNCTION extensions.pgrst_ddl_watch() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
  cmd record;
BEGIN
  FOR cmd IN SELECT * FROM pg_event_trigger_ddl_commands()
  LOOP
    IF cmd.command_tag IN (
      'CREATE SCHEMA', 'ALTER SCHEMA'
    , 'CREATE TABLE', 'CREATE TABLE AS', 'SELECT INTO', 'ALTER TABLE'
    , 'CREATE FOREIGN TABLE', 'ALTER FOREIGN TABLE'
    , 'CREATE VIEW', 'ALTER VIEW'
    , 'CREATE MATERIALIZED VIEW', 'ALTER MATERIALIZED VIEW'
    , 'CREATE FUNCTION', 'ALTER FUNCTION'
    , 'CREATE TRIGGER'
    , 'CREATE TYPE', 'ALTER TYPE'
    , 'CREATE RULE'
    , 'COMMENT'
    )
    -- don't notify in case of CREATE TEMP table or other objects created on pg_temp
    AND cmd.schema_name is distinct from 'pg_temp'
    THEN
      NOTIFY pgrst, 'reload schema';
    END IF;
  END LOOP;
END; $$;


--
-- Name: pgrst_drop_watch(); Type: FUNCTION; Schema: extensions; Owner: -
--

CREATE FUNCTION extensions.pgrst_drop_watch() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
  obj record;
BEGIN
  FOR obj IN SELECT * FROM pg_event_trigger_dropped_objects()
  LOOP
    IF obj.object_type IN (
      'schema'
    , 'table'
    , 'foreign table'
    , 'view'
    , 'materialized view'
    , 'function'
    , 'trigger'
    , 'type'
    , 'rule'
    )
    AND obj.is_temporary IS false -- no pg_temp objects
    THEN
      NOTIFY pgrst, 'reload schema';
    END IF;
  END LOOP;
END; $$;


--
-- Name: set_graphql_placeholder(); Type: FUNCTION; Schema: extensions; Owner: -
--

CREATE FUNCTION extensions.set_graphql_placeholder() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $_$
    DECLARE
    graphql_is_dropped bool;
    BEGIN
    graphql_is_dropped = (
        SELECT ev.schema_name = 'graphql_public'
        FROM pg_event_trigger_dropped_objects() AS ev
        WHERE ev.schema_name = 'graphql_public'
    );

    IF graphql_is_dropped
    THEN
        create or replace function graphql_public.graphql(
            "operationName" text default null,
            query text default null,
            variables jsonb default null,
            extensions jsonb default null
        )
            returns jsonb
            language plpgsql
        as $$
            DECLARE
                server_version float;
            BEGIN
                server_version = (SELECT (SPLIT_PART((select version()), ' ', 2))::float);

                IF server_version >= 14 THEN
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql extension is not enabled.'
                            )
                        )
                    );
                ELSE
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql is only available on projects running Postgres 14 onwards.'
                            )
                        )
                    );
                END IF;
            END;
        $$;
    END IF;

    END;
$_$;


--
-- Name: FUNCTION set_graphql_placeholder(); Type: COMMENT; Schema: extensions; Owner: -
--

COMMENT ON FUNCTION extensions.set_graphql_placeholder() IS 'Reintroduces placeholder function for graphql_public.graphql';


--
-- Name: get_auth(text); Type: FUNCTION; Schema: pgbouncer; Owner: -
--

CREATE FUNCTION pgbouncer.get_auth(p_usename text) RETURNS TABLE(username text, password text)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $_$
begin
    raise debug 'PgBouncer auth request: %', p_usename;

    return query
    select 
        rolname::text, 
        case when rolvaliduntil < now() 
            then null 
            else rolpassword::text 
        end 
    from pg_authid 
    where rolname=$1 and rolcanlogin;
end;
$_$;


--
-- Name: _slugify(text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public._slugify(txt text) RETURNS text
    LANGUAGE sql IMMUTABLE
    AS $$
  select regexp_replace(lower(coalesce(txt,'')), '[^a-z0-9]+', '-', 'g')
$$;


--
-- Name: calculate_billing_tokens_remaining(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.calculate_billing_tokens_remaining() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.tokens_remaining = NEW.tokens_allocated - NEW.tokens_used + NEW.rollover_tokens;
    RETURN NEW;
END;
$$;


--
-- Name: calculate_content_history_word_count(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.calculate_content_history_word_count() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.word_count = array_length(regexp_split_to_array(trim(NEW.content), '\s+'), 1);
    RETURN NEW;
END;
$$;


--
-- Name: calculate_drafts_word_count(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.calculate_drafts_word_count() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.word_count = array_length(regexp_split_to_array(trim(NEW.content), '\s+'), 1);
    RETURN NEW;
END;
$$;


--
-- Name: calculate_engagement_score(integer, integer, numeric); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.calculate_engagement_score(p_time_spent integer, p_actions_performed integer, p_completion_rate numeric) RETURNS numeric
    LANGUAGE plpgsql
    AS $$
DECLARE
    time_score DECIMAL(3,2);
    action_score DECIMAL(3,2);
    completion_score DECIMAL(3,2);
    final_score DECIMAL(3,2);
BEGIN
    -- Time score (0-0.4): More time = higher score
    time_score := LEAST(p_time_spent::DECIMAL / 300.0, 0.4); -- 5 minutes = max score
    
    -- Action score (0-0.3): More actions = higher score
    action_score := LEAST(p_actions_performed::DECIMAL / 10.0, 0.3); -- 10 actions = max score
    
    -- Completion score (0-0.3): Direct correlation
    completion_score := COALESCE(p_completion_rate, 0.0) * 0.3;
    
    -- Final score (0.00 to 1.00)
    final_score := time_score + action_score + completion_score;
    
    RETURN LEAST(final_score, 1.00);
END;
$$;


--
-- Name: calculate_next_rotation_date(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.calculate_next_rotation_date() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF NEW.rotation_enabled = true AND NEW.rotation_interval_days IS NOT NULL THEN
        NEW.next_rotation_at := COALESCE(NEW.last_rotated_at, NEW.created_at) + 
                               (NEW.rotation_interval_days || ' days')::INTERVAL;
    ELSE
        NEW.next_rotation_at := NULL;
    END IF;
    
    RETURN NEW;
END;
$$;


--
-- Name: calculate_report_generation_duration(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.calculate_report_generation_duration() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF NEW.generation_status = 'completed' AND NEW.generation_started_at IS NOT NULL THEN
        NEW.generation_duration_ms = EXTRACT(EPOCH FROM (NEW.generation_completed_at - NEW.generation_started_at)) * 1000;
    END IF;
    RETURN NEW;
END;
$$;


--
-- Name: calculate_template_success_rate(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.calculate_template_success_rate(p_template_id uuid) RETURNS numeric
    LANGUAGE plpgsql
    AS $$
DECLARE
    total_usage INTEGER;
    successful_usage INTEGER;
    success_rate DECIMAL(3,2);
BEGIN
    -- Get total usage count
    SELECT usage_count INTO total_usage
    FROM templates_categories
    WHERE id = p_template_id;
    
    -- For now, we'll use a simple calculation
    -- In a real implementation, you'd track actual success metrics
    IF total_usage > 0 THEN
        success_rate := 0.75 + (RANDOM() * 0.20); -- Simulate 75-95% success rate
    ELSE
        success_rate := 0.00;
    END IF;
    
    RETURN LEAST(success_rate, 1.00);
END;
$$;


--
-- Name: check_api_rate_limit(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.check_api_rate_limit(p_integration_id uuid) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
DECLARE
    current_calls INTEGER;
    call_limit INTEGER;
    reset_time TIMESTAMP WITH TIME ZONE;
BEGIN
    SELECT api_calls_today, api_calls_limit, rate_limit_reset_at
    INTO current_calls, call_limit, reset_time
    FROM integrations
    WHERE id = p_integration_id;
    
    -- Reset counter if it's a new day
    IF reset_time IS NULL OR reset_time < NOW() THEN
        UPDATE integrations 
        SET api_calls_today = 0, rate_limit_reset_at = NOW() + INTERVAL '1 day'
        WHERE id = p_integration_id;
        RETURN true;
    END IF;
    
    -- Check if under limit
    IF call_limit IS NULL OR current_calls < call_limit THEN
        RETURN true;
    END IF;
    
    RETURN false;
END;
$$;


--
-- Name: check_api_rate_limit(uuid, character varying); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.check_api_rate_limit(p_key_id uuid, p_request_type character varying DEFAULT 'standard'::character varying) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
DECLARE
    current_requests INTEGER;
    rate_limit INTEGER;
    can_proceed BOOLEAN;
BEGIN
    -- Get current request count for this minute
    SELECT COUNT(*) INTO current_requests
    FROM audit_logs
    WHERE affected_resource_type = 'api_key'
    AND affected_resource_id = p_key_id
    AND event_type = 'api_access'
    AND created_at > NOW() - INTERVAL '1 minute';
    
    -- Get rate limit based on request type
    SELECT 
        CASE p_request_type
            WHEN 'standard' THEN rate_limit_per_minute
            WHEN 'heavy' THEN rate_limit_per_minute / 2
            ELSE rate_limit_per_minute
        END INTO rate_limit
    FROM api_keys
    WHERE id = p_key_id;
    
    can_proceed := current_requests < rate_limit;
    
    RETURN can_proceed;
END;
$$;


--
-- Name: cleanup_expired_audit_logs(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.cleanup_expired_audit_logs() RETURNS integer
    LANGUAGE plpgsql
    AS $$
DECLARE
    deleted_count INTEGER;
    cutoff_date TIMESTAMP WITH TIME ZONE;
BEGIN
    -- Calculate cutoff date based on retention periods
    cutoff_date := NOW() - INTERVAL '1 day';
    
    -- Delete expired logs (this would typically be run by a scheduled job)
    DELETE FROM audit_logs 
    WHERE created_at < cutoff_date 
    AND retention_period_days < EXTRACT(EPOCH FROM (NOW() - created_at))/86400;
    
    GET DIAGNOSTICS deleted_count = ROW_COUNT;
    
    RETURN deleted_count;
END;
$$;


--
-- Name: cleanup_expired_content(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.cleanup_expired_content() RETURNS TABLE(deleted_count integer, reminder_count integer)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
  v_deleted_count INTEGER := 0;
  v_reminder_count INTEGER := 0;
BEGIN
  -- Delete expired content
  DELETE FROM public.content_drafts 
  WHERE expires_at < NOW();
  
  GET DIAGNOSTICS v_deleted_count = ROW_COUNT;
  
  -- This function would be called by Edge Function to send reminders
  -- The actual email sending would happen in the Edge Function
  
  RETURN QUERY SELECT v_deleted_count, v_reminder_count;
END;
$$;


--
-- Name: create_sample_content(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.create_sample_content(p_user_id uuid DEFAULT NULL::uuid) RETURNS uuid
    LANGUAGE plpgsql
    AS $$
DECLARE
  v_user_id UUID;
  v_draft_id UUID;
BEGIN
  -- Use provided user_id or get first available user
  IF p_user_id IS NOT NULL THEN
    v_user_id := p_user_id;
  ELSE
    SELECT id INTO v_user_id FROM auth.users LIMIT 1;
  END IF;
  
  IF v_user_id IS NULL THEN
    RAISE EXCEPTION 'No valid user_id provided or found';
  END IF;
  
  SELECT public.save_generated_content(
    v_user_id,
    'Sample Blog Post About Productivity',
    'blog',
    'Remote team productivity strategies',
    '# Sample Blog Post\n\nThis is sample content...',
    'ops leaders at B2B SaaS companies', -- audience
    'Sign up for our productivity course', -- goal
    '{"tldr": "Key points about productivity", "tweets": ["Tweet 1", "Tweet 2"], "seo": "productivity, remote work, teams"}', -- sections
    '{"tone": "professional", "length": "blog"}', -- generation_config
    ARRAY['productivity', 'remote work', 'teams'] -- tags
  ) INTO v_draft_id;
  
  RETURN v_draft_id;
END;
$$;


--
-- Name: delete_expired_content(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.delete_expired_content() RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
  DELETE FROM public.content_drafts 
  WHERE expires_at < NOW();
END;
$$;


--
-- Name: generate_api_key_hash(text, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.generate_api_key_hash(p_api_key text, p_salt text DEFAULT NULL::text) RETURNS text
    LANGUAGE plpgsql
    AS $$
DECLARE
    key_salt TEXT;
    key_hash TEXT;
BEGIN
    -- Generate salt if not provided
    key_salt := COALESCE(p_salt, encode(gen_random_bytes(32), 'hex'));
    
    -- Generate hash (in production, use proper cryptographic hashing)
    key_hash := encode(hmac(p_api_key, key_salt, 'sha256'), 'hex');
    
    RETURN key_hash;
END;
$$;


--
-- Name: get_api_key_statistics(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.get_api_key_statistics(p_user_id uuid DEFAULT NULL::uuid) RETURNS TABLE(total_keys bigint, active_keys bigint, revoked_keys bigint, total_requests bigint, total_tokens bigint, monthly_requests bigint, monthly_tokens bigint)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        COUNT(*) as total_keys,
        COUNT(*) FILTER (WHERE is_active = true) as active_keys,
        COUNT(*) FILTER (WHERE is_revoked = true) as revoked_keys,
        COALESCE(SUM(total_requests), 0) as total_requests,
        COALESCE(SUM(total_tokens_used), 0) as total_tokens,
        COALESCE(SUM(requests_this_month), 0) as monthly_requests,
        COALESCE(SUM(tokens_used_this_month), 0) as monthly_tokens
    FROM api_keys
    WHERE (p_user_id IS NULL OR user_id = p_user_id);
END;
$$;


--
-- Name: get_config_by_category_v2(character varying, character varying); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.get_config_by_category_v2(category_param character varying, env_param character varying DEFAULT 'production'::character varying) RETURNS TABLE(config_key character varying, config_name character varying, config_value text, config_value_type character varying, is_active boolean)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        sc.config_key,
        sc.config_name,
        sc.config_value,
        sc.config_value_type,
        sc.is_active
    FROM system_config sc
    WHERE sc.config_category = category_param
    AND sc.is_active = true
    AND (sc.environment = 'all' OR sc.environment = env_param);
END;
$$;


--
-- Name: get_config_json_v2(character varying, jsonb); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.get_config_json_v2(config_key_param character varying, default_value jsonb DEFAULT '{}'::jsonb) RETURNS jsonb
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    result JSONB;
BEGIN
    SELECT config_value_json INTO result
    FROM system_config
    WHERE config_key = config_key_param
    AND is_active = true
    AND (environment = 'all' OR environment = current_setting('app.environment', true) OR environment = 'production');
    
    RETURN COALESCE(result, default_value);
END;
$$;


--
-- Name: get_config_value_v2(character varying); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.get_config_value_v2(config_key_param character varying) RETURNS text
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    result TEXT;
BEGIN
    SELECT config_value INTO result
    FROM system_config
    WHERE config_key = config_key_param
    AND is_active = true
    AND (environment = 'all' OR environment = current_setting('app.environment', true) OR environment = 'production');
    
    RETURN COALESCE(result, '');
END;
$$;


--
-- Name: get_next_report_run_time(character varying, timestamp with time zone); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.get_next_report_run_time(p_frequency character varying, p_last_run timestamp with time zone DEFAULT NULL::timestamp with time zone) RETURNS timestamp with time zone
    LANGUAGE plpgsql
    AS $$
DECLARE
    next_run TIMESTAMP WITH TIME ZONE;
    base_time TIMESTAMP WITH TIME ZONE;
BEGIN
    -- Use current time if no last run
    base_time := COALESCE(p_last_run, NOW());
    
    CASE p_frequency
        WHEN 'daily' THEN
            next_run := base_time + INTERVAL '1 day';
        WHEN 'weekly' THEN
            next_run := base_time + INTERVAL '1 week';
        WHEN 'monthly' THEN
            next_run := base_time + INTERVAL '1 month';
        WHEN 'quarterly' THEN
            next_run := base_time + INTERVAL '3 months';
        WHEN 'yearly' THEN
            next_run := base_time + INTERVAL '1 year';
        ELSE
            RAISE EXCEPTION 'Invalid frequency: %', p_frequency;
    END CASE;
    
    RETURN next_run;
END;
$$;


--
-- Name: get_report_statistics(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.get_report_statistics(p_user_id uuid DEFAULT NULL::uuid) RETURNS TABLE(total_reports bigint, scheduled_reports bigint, completed_reports bigint, failed_reports bigint, avg_generation_time_ms numeric, total_downloads bigint)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        COUNT(*) as total_reports,
        COUNT(*) FILTER (WHERE is_scheduled = true) as scheduled_reports,
        COUNT(*) FILTER (WHERE generation_status = 'completed') as completed_reports,
        COUNT(*) FILTER (WHERE generation_status = 'failed') as failed_reports,
        AVG(generation_duration_ms) as avg_generation_time_ms,
        COALESCE(SUM(download_count), 0) as total_downloads
    FROM reports
    WHERE (p_user_id IS NULL OR user_id = p_user_id);
END;
$$;


--
-- Name: get_reports_due_for_generation(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.get_reports_due_for_generation() RETURNS TABLE(report_id uuid, report_name character varying, user_id uuid, schedule_frequency character varying, next_run_at timestamp with time zone)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        r.id,
        r.report_name,
        r.user_id,
        r.schedule_frequency,
        r.next_run_at
    FROM reports r
    WHERE r.is_scheduled = true
    AND r.generation_status IN ('completed', 'failed', 'cancelled')
    AND r.next_run_at <= NOW()
    ORDER BY r.next_run_at ASC;
END;
$$;


--
-- Name: get_resource_audit_trail(character varying, uuid, timestamp with time zone, timestamp with time zone); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.get_resource_audit_trail(p_resource_type character varying, p_resource_id uuid, p_start_date timestamp with time zone DEFAULT NULL::timestamp with time zone, p_end_date timestamp with time zone DEFAULT NULL::timestamp with time zone) RETURNS TABLE(event_type character varying, event_description text, user_email character varying, created_at timestamp with time zone, old_values jsonb, new_values jsonb, change_summary text)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        al.event_type,
        al.event_description,
        al.user_email,
        al.created_at,
        al.old_values,
        al.new_values,
        al.change_summary
    FROM audit_logs al
    WHERE al.affected_resource_type = p_resource_type
    AND al.affected_resource_id = p_resource_id
    AND (p_start_date IS NULL OR al.created_at >= p_start_date)
    AND (p_end_date IS NULL OR al.created_at <= p_end_date)
    ORDER BY al.created_at DESC;
END;
$$;


--
-- Name: get_token_limit_for_plan(text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.get_token_limit_for_plan(plan_type text) RETURNS integer
    LANGUAGE plpgsql
    AS $$
BEGIN
    CASE plan_type
        WHEN 'trial' THEN RETURN 1000;      -- Trial: 1K tokens
        WHEN 'launch' THEN RETURN 12000;    -- Launch: 12K tokens (~9K words)
        WHEN 'grow' THEN RETURN 60000;      -- Grow: 60K tokens (~45K words)
        WHEN 'dominate' THEN RETURN 300000; -- Dominate: 300K tokens (~225K words)
        ELSE RETURN 12000; -- Default to Launch
    END CASE;
END;
$$;


--
-- Name: get_unread_notification_count(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.get_unread_notification_count(p_user_id uuid) RETURNS integer
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN (
        SELECT COUNT(*) 
        FROM notifications 
        WHERE user_id = p_user_id 
        AND is_read = false 
        AND is_dismissed = false
        AND (expires_at IS NULL OR expires_at > NOW())
    );
END;
$$;


--
-- Name: get_user_activity_summary(uuid, integer); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.get_user_activity_summary(p_user_id uuid, p_days integer DEFAULT 30) RETURNS TABLE(event_category character varying, event_count bigint, last_activity timestamp with time zone, security_events bigint)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        al.event_category,
        COUNT(*) as event_count,
        MAX(al.created_at) as last_activity,
        COUNT(*) FILTER (WHERE al.event_severity IN ('warning', 'error', 'critical')) as security_events
    FROM audit_logs al
    WHERE al.user_id = p_user_id
    AND al.created_at >= NOW() - (p_days || ' days')::INTERVAL
    GROUP BY al.event_category
    ORDER BY event_count DESC;
END;
$$;


--
-- Name: handle_new_user(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.handle_new_user() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  INSERT INTO public.user_profiles (id, email, full_name)
  VALUES (
    NEW.id,
    NEW.email,
    COALESCE(NEW.raw_user_meta_data->>'full_name', NEW.email)
  );
  RETURN NEW;
END;
$$;


--
-- Name: handle_updated_at(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.handle_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$;


--
-- Name: increment_api_calls(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.increment_api_calls(p_integration_id uuid) RETURNS integer
    LANGUAGE plpgsql
    AS $$
DECLARE
    new_count INTEGER;
BEGIN
    UPDATE integrations 
    SET api_calls_today = api_calls_today + 1
    WHERE id = p_integration_id;
    
    SELECT api_calls_today INTO new_count
    FROM integrations
    WHERE id = p_integration_id;
    
    RETURN new_count;
END;
$$;


--
-- Name: increment_api_usage(uuid, integer, integer); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.increment_api_usage(p_key_id uuid, p_requests integer DEFAULT 1, p_tokens integer DEFAULT 0) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
DECLARE
    update_success BOOLEAN;
BEGIN
    UPDATE api_keys 
    SET 
        total_requests = total_requests + p_requests,
        total_tokens_used = total_tokens_used + p_tokens,
        requests_this_month = requests_this_month + p_requests,
        tokens_used_this_month = tokens_used_this_month + p_tokens,
        last_request_at = NOW(),
        last_token_usage_at = CASE WHEN p_tokens > 0 THEN NOW() ELSE last_token_usage_at END,
        updated_at = NOW()
    WHERE id = p_key_id;
    
    GET DIAGNOSTICS update_success = ROW_COUNT;
    
    RETURN update_success > 0;
END;
$$;


--
-- Name: increment_report_download_count(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.increment_report_download_count() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF TG_OP = 'UPDATE' AND OLD.download_count IS DISTINCT FROM NEW.download_count THEN
        NEW.download_count = COALESCE(OLD.download_count, 0) + 1;
    END IF;
    RETURN NEW;
END;
$$;


--
-- Name: is_feature_enabled_v2(character varying); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.is_feature_enabled_v2(feature_name character varying) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    result BOOLEAN;
BEGIN
    SELECT (config_value = 'true') INTO result
    FROM system_config
    WHERE config_key = 'feature.' || feature_name
    AND is_active = true
    AND config_value_type = 'boolean'
    AND (environment = 'all' OR environment = current_setting('app.environment', true) OR environment = 'production');
    
    RETURN COALESCE(result, false);
END;
$$;


--
-- Name: log_content_event(character varying, uuid, character varying, uuid, character varying, text, jsonb, jsonb, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.log_content_event(p_event_type character varying, p_user_id uuid, p_resource_type character varying, p_resource_id uuid, p_resource_name character varying, p_event_description text, p_old_values jsonb DEFAULT '{}'::jsonb, p_new_values jsonb DEFAULT '{}'::jsonb, p_change_summary text DEFAULT NULL::text) RETURNS uuid
    LANGUAGE plpgsql
    AS $$
DECLARE
    log_id UUID;
BEGIN
    INSERT INTO audit_logs (
        event_type,
        event_category,
        event_severity,
        user_id,
        affected_resource_type,
        affected_resource_id,
        affected_resource_name,
        event_description,
        old_values,
        new_values,
        change_summary,
        compliance_tags,
        security_level
    ) VALUES (
        p_event_type,
        'content_management',
        'info',
        p_user_id,
        p_resource_type,
        p_resource_id,
        p_resource_name,
        p_event_description,
        p_old_values,
        p_new_values,
        p_change_summary,
        ARRAY['gdpr', 'content_audit'],
        'internal'
    ) RETURNING id INTO log_id;
    
    RETURN log_id;
END;
$$;


--
-- Name: log_security_event(character varying, text, character varying, uuid, inet, jsonb, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.log_security_event(p_event_type character varying, p_event_description text, p_event_severity character varying DEFAULT 'warning'::character varying, p_user_id uuid DEFAULT NULL::uuid, p_ip_address inet DEFAULT NULL::inet, p_event_details jsonb DEFAULT '{}'::jsonb, p_stack_trace text DEFAULT NULL::text) RETURNS uuid
    LANGUAGE plpgsql
    AS $$
DECLARE
    log_id UUID;
BEGIN
    INSERT INTO audit_logs (
        event_type,
        event_category,
        event_severity,
        user_id,
        ip_address,
        event_description,
        event_details,
        stack_trace,
        compliance_tags,
        security_level,
        is_sensitive
    ) VALUES (
        p_event_type,
        'security',
        p_event_severity,
        p_user_id,
        p_ip_address,
        p_event_description,
        p_event_details,
        p_stack_trace,
        ARRAY['security', 'compliance', 'incident'],
        'restricted',
        true
    ) RETURNING id INTO log_id;
    
    RETURN log_id;
END;
$$;


--
-- Name: log_user_auth_event(character varying, uuid, text, inet, text, jsonb); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.log_user_auth_event(p_event_type character varying, p_user_id uuid, p_event_description text, p_ip_address inet DEFAULT NULL::inet, p_user_agent text DEFAULT NULL::text, p_event_details jsonb DEFAULT '{}'::jsonb) RETURNS uuid
    LANGUAGE plpgsql
    AS $$
DECLARE
    log_id UUID;
    user_email VARCHAR(255);
    user_role VARCHAR(100);
BEGIN
    -- Get user details
    SELECT email, role INTO user_email, user_role
    FROM auth.users
    WHERE id = p_user_id;
    
    -- Insert audit log
    INSERT INTO audit_logs (
        event_type,
        event_category,
        event_severity,
        user_id,
        user_email,
        user_role,
        ip_address,
        user_agent,
        event_description,
        event_details,
        compliance_tags,
        security_level
    ) VALUES (
        p_event_type,
        'authentication',
        'info',
        p_user_id,
        user_email,
        user_role,
        p_ip_address,
        p_user_agent,
        p_event_description,
        p_event_details,
        ARRAY['gdpr', 'sox', 'pci'],
        'confidential'
    ) RETURNING id INTO log_id;
    
    RETURN log_id;
END;
$$;


--
-- Name: mark_notifications_read(uuid, uuid[]); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.mark_notifications_read(p_user_id uuid, p_notification_ids uuid[] DEFAULT NULL::uuid[]) RETURNS integer
    LANGUAGE plpgsql
    AS $$
DECLARE
    affected_count INTEGER;
BEGIN
    IF p_notification_ids IS NULL THEN
        -- Mark all user's notifications as read
        UPDATE notifications 
        SET is_read = true, read_at = NOW()
        WHERE user_id = p_user_id 
        AND is_read = false;
        
        GET DIAGNOSTICS affected_count = ROW_COUNT;
    ELSE
        -- Mark specific notifications as read
        UPDATE notifications 
        SET is_read = true, read_at = NOW()
        WHERE user_id = p_user_id 
        AND id = ANY(p_notification_ids)
        AND is_read = false;
        
        GET DIAGNOSTICS affected_count = ROW_COUNT;
    END IF;
    
    RETURN affected_count;
END;
$$;


--
-- Name: reset_monthly_api_usage(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.reset_monthly_api_usage() RETURNS integer
    LANGUAGE plpgsql
    AS $$
DECLARE
    reset_count INTEGER;
BEGIN
    UPDATE api_keys 
    SET 
        requests_this_month = 0,
        tokens_used_this_month = 0,
        updated_at = NOW()
    WHERE is_active = true;
    
    GET DIAGNOSTICS reset_count = ROW_COUNT;
    
    RETURN reset_count;
END;
$$;


--
-- Name: rotate_api_key(uuid, text, uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.rotate_api_key(p_key_id uuid, p_new_api_key text, p_rotated_by uuid) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
DECLARE
    rotation_success BOOLEAN;
    new_hash TEXT;
    new_prefix TEXT;
BEGIN
    -- Generate new hash and prefix
    new_hash := generate_api_key_hash(p_new_api_key);
    new_prefix := substring(p_new_api_key from 1 for 16);
    
    -- Update the API key
    UPDATE api_keys 
    SET 
        api_key_hash = new_hash,
        api_key_prefix = new_prefix,
        last_rotated_at = NOW(),
        next_rotation_at = CASE 
            WHEN rotation_enabled = true AND rotation_interval_days IS NOT NULL 
            THEN NOW() + (rotation_interval_days || ' days')::INTERVAL
            ELSE NULL
        END,
        updated_at = NOW()
    WHERE id = p_key_id;
    
    GET DIAGNOSTICS rotation_success = ROW_COUNT;
    
    RETURN rotation_success > 0;
END;
$$;


--
-- Name: save_generated_content(uuid, text, text, text, text, text, text, jsonb, jsonb, text[]); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.save_generated_content(p_user_id uuid, p_title text, p_content_type text, p_topic text, p_main_content text, p_audience text DEFAULT NULL::text, p_goal text DEFAULT NULL::text, p_sections jsonb DEFAULT '{}'::jsonb, p_generation_config jsonb DEFAULT '{}'::jsonb, p_tags text[] DEFAULT ARRAY[]::text[]) RETURNS uuid
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
  v_draft_id UUID;
  v_word_count INTEGER;
  v_section_key TEXT;
  v_section_content TEXT;
  v_section_order INTEGER := 0;
BEGIN
  -- Calculate word count
  v_word_count := array_length(string_to_array(p_main_content, ' '), 1);
  
  -- Insert main draft record
  INSERT INTO public.content_drafts (
    user_id, title, content_type, topic, audience, goal,
    main_content, sections, generation_config, tags, word_count,
    estimated_tokens
  ) VALUES (
    p_user_id, p_title, p_content_type, p_topic, p_audience, p_goal,
    p_main_content, p_sections, p_generation_config, p_tags, v_word_count,
    v_word_count * 1.33 -- Rough token estimate
  ) RETURNING id INTO v_draft_id;
  
  -- Insert individual sections for easier querying
  FOR v_section_key IN SELECT jsonb_object_keys(p_sections)
  LOOP
    v_section_content := p_sections->>v_section_key;
    IF v_section_content IS NOT NULL AND length(trim(v_section_content)) > 0 THEN
      INSERT INTO public.content_sections (
        draft_id, section_type, section_title, content, order_index,
        word_count, character_count
      ) VALUES (
        v_draft_id, 
        v_section_key,
        initcap(replace(v_section_key, '_', ' ')),
        v_section_content,
        v_section_order,
        array_length(string_to_array(v_section_content, ' '), 1),
        length(v_section_content)
      );
      v_section_order := v_section_order + 1;
    END IF;
  END LOOP;
  
  RETURN v_draft_id;
END;
$$;


--
-- Name: set_file_name(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.set_file_name() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
begin
  if new.file_name is null or length(trim(new.file_name)) = 0 then
    new.file_name :=
      case
        when coalesce(new.title,'') <> '' then _slugify(new.title) || '-' || substr(new.content_id,1,8) || '.md'
        else 'content-' || substr(new.content_id,1,8) || '.md'
      end;
  end if;
  return new;
end; $$;


--
-- Name: set_usage_window(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.set_usage_window() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  NEW.usage_window := to_char(NEW.created_at, 'YYYY-MM');
  RETURN NEW;
END;
$$;


--
-- Name: test_integration_connection(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.test_integration_connection(p_integration_id uuid) RETURNS text
    LANGUAGE plpgsql
    AS $$
DECLARE
    integration_record integrations%ROWTYPE;
    test_result TEXT;
BEGIN
    SELECT * INTO integration_record
    FROM integrations
    WHERE id = p_integration_id;
    
    -- Simulate connection test (in real implementation, this would make actual API calls)
    IF integration_record.connection_status = 'connected' THEN
        test_result := 'Connection test successful';
        
        -- Update last sync time
        UPDATE integrations 
        SET last_sync_at = NOW(), last_sync_status = 'success'
        WHERE id = p_integration_id;
    ELSE
        test_result := 'Connection test failed - integration not connected';
        
        -- Update error count
        UPDATE integrations 
        SET last_error = test_result, error_count = error_count + 1, last_error_at = NOW()
        WHERE id = p_integration_id;
    END IF;
    
    RETURN test_result;
END;
$$;


--
-- Name: track_system_config_changes_v2(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.track_system_config_changes_v2() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    -- Store previous values for rollback
    IF TG_OP = 'UPDATE' THEN
        NEW.previous_value = OLD.config_value;
        NEW.previous_value_json = OLD.config_value_json;
        NEW.version = OLD.version + 1;
        NEW.rollback_available = true;
    END IF;
    
    RETURN NEW;
END;
$$;


--
-- Name: update_analytics_updated_at(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.update_analytics_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


--
-- Name: update_api_keys_updated_at(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.update_api_keys_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


--
-- Name: update_audit_logs_updated_at(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.update_audit_logs_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


--
-- Name: update_autowriter_usage_updated_at(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.update_autowriter_usage_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


--
-- Name: update_billing_periods_updated_at(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.update_billing_periods_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


--
-- Name: update_config_with_audit_v2(character varying, text, uuid, text, character varying); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.update_config_with_audit_v2(config_key_param character varying, new_value text, user_id uuid, change_reason_param text DEFAULT NULL::text, ticket_param character varying DEFAULT NULL::character varying) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    affected_count INTEGER;
BEGIN
    UPDATE system_config
    SET 
        config_value = new_value,
        updated_by = user_id,
        change_reason = change_reason_param,
        change_ticket = ticket_param,
        updated_at = NOW()
    WHERE config_key = config_key_param
    AND is_active = true;
    
    GET DIAGNOSTICS affected_count = ROW_COUNT;
    
    RETURN affected_count > 0;
EXCEPTION
    WHEN OTHERS THEN
        RAISE EXCEPTION 'Error updating config: %', SQLERRM;
        RETURN false;
END;
$$;


--
-- Name: update_content_draft(uuid, uuid, boolean, text, jsonb); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.update_content_draft(p_draft_id uuid, p_user_id uuid, p_create_version boolean DEFAULT false, p_main_content text DEFAULT NULL::text, p_sections jsonb DEFAULT NULL::jsonb) RETURNS uuid
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
  v_new_draft_id UUID;
  v_current_version INTEGER;
BEGIN
  -- Verify ownership
  IF NOT EXISTS (
    SELECT 1 FROM public.content_drafts 
    WHERE id = p_draft_id AND user_id = p_user_id
  ) THEN
    RAISE EXCEPTION 'Draft not found or access denied';
  END IF;
  
  IF p_create_version THEN
    -- Create new version
    SELECT version INTO v_current_version 
    FROM public.content_drafts 
    WHERE id = p_draft_id;
    
    INSERT INTO public.content_drafts (
      user_id, title, content_type, topic, audience, goal,
      main_content, sections, generation_config, tags,
      version, previous_version_id, is_edited
    )
    SELECT 
      user_id, title, content_type, topic, audience, goal,
      COALESCE(p_main_content, main_content),
      COALESCE(p_sections, sections),
      generation_config, tags,
      v_current_version + 1, p_draft_id, TRUE
    FROM public.content_drafts 
    WHERE id = p_draft_id
    RETURNING id INTO v_new_draft_id;
    
    RETURN v_new_draft_id;
  ELSE
    -- Update existing draft
    UPDATE public.content_drafts SET
      main_content = COALESCE(p_main_content, main_content),
      sections = COALESCE(p_sections, sections),
      is_edited = TRUE,
      updated_at = NOW()
    WHERE id = p_draft_id AND user_id = p_user_id;
    
    RETURN p_draft_id;
  END IF;
END;
$$;


--
-- Name: update_content_history_updated_at(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.update_content_history_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


--
-- Name: update_content_search_vector(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.update_content_search_vector() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  NEW.search_vector = to_tsvector('english', 
    COALESCE(NEW.title, '') || ' ' || 
    COALESCE(NEW.topic, '') || ' ' || 
    COALESCE(NEW.audience, '') || ' ' ||
    COALESCE(NEW.main_content, '')
  );
  RETURN NEW;
END;
$$;


--
-- Name: update_drafts_updated_at(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.update_drafts_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


--
-- Name: update_integration_updated_at(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.update_integration_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


--
-- Name: update_notification_read_status(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.update_notification_read_status() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF NEW.is_read = true AND OLD.is_read = false THEN
        NEW.read_at = NOW();
    END IF;
    
    IF NEW.is_dismissed = true AND OLD.is_dismissed = false THEN
        NEW.dismissed_at = NOW();
    END IF;
    
    RETURN NEW;
END;
$$;


--
-- Name: update_reports_updated_at(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.update_reports_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


--
-- Name: update_system_config_updated_at_v2(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.update_system_config_updated_at_v2() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


--
-- Name: update_templates_updated_at(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.update_templates_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


--
-- Name: update_updated_at_column(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.update_updated_at_column() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


--
-- Name: validate_api_key(text, inet[], inet); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.validate_api_key(p_api_key_hash text, p_allowed_ips inet[] DEFAULT NULL::inet[], p_client_ip inet DEFAULT NULL::inet) RETURNS TABLE(is_valid boolean, key_id uuid, user_id uuid, permissions jsonb, access_level character varying, rate_limit_per_minute integer, rate_limit_per_hour integer, rate_limit_per_day integer)
    LANGUAGE plpgsql
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        ak.is_active AND NOT ak.is_revoked AND (ak.expires_at IS NULL OR ak.expires_at > NOW()) as is_valid,
        ak.id,
        ak.user_id,
        ak.permissions,
        ak.access_level,
        ak.rate_limit_per_minute,
        ak.rate_limit_per_hour,
        ak.rate_limit_per_day
    FROM api_keys ak
    WHERE ak.api_key_hash = p_api_key_hash
    AND (p_allowed_ips IS NULL OR p_client_ip = ANY(ak.allowed_ips) OR array_length(ak.allowed_ips, 1) IS NULL);
END;
$$;


--
-- Name: validate_api_key_permissions(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.validate_api_key_permissions() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    -- Ensure permissions are valid JSON
    IF NEW.permissions IS NOT NULL AND jsonb_typeof(NEW.permissions) != 'object' THEN
        RAISE EXCEPTION 'Permissions must be a valid JSON object';
    END IF;
    
    -- Validate access level permissions
    IF NEW.access_level = 'readonly' THEN
        IF NEW.permissions ? 'write' OR NEW.permissions ? 'delete' THEN
            RAISE EXCEPTION 'Readonly keys cannot have write or delete permissions';
        END IF;
    END IF;
    
    -- Validate rate limits
    IF NEW.rate_limit_per_minute > NEW.rate_limit_per_hour THEN
        RAISE EXCEPTION 'Rate limit per minute cannot exceed rate limit per hour';
    END IF;
    
    IF NEW.rate_limit_per_hour > NEW.rate_limit_per_day THEN
        RAISE EXCEPTION 'Rate limit per hour cannot exceed rate limit per day';
    END IF;
    
    RETURN NEW;
END;
$$;


--
-- Name: validate_audit_log_data(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.validate_audit_log_data() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    -- Ensure sensitive events have appropriate security level
    IF NEW.event_type IN ('user_deletion', 'admin_action', 'security_event', 'data_export') THEN
        IF NEW.security_level NOT IN ('confidential', 'restricted') THEN
            NEW.security_level := 'confidential';
        END IF;
        NEW.is_sensitive := true;
    END IF;
    
    -- Ensure critical events have appropriate severity
    IF NEW.event_type IN ('security_event', 'user_deletion', 'admin_action') THEN
        IF NEW.event_severity NOT IN ('error', 'critical') THEN
            NEW.event_severity := 'error';
        END IF;
    END IF;
    
    -- Set default compliance tags for certain events
    IF NEW.event_type IN ('user_login', 'user_logout', 'user_registration') THEN
        NEW.compliance_tags := ARRAY['gdpr', 'sox', 'pci'];
    END IF;
    
    -- Set default retention for sensitive events
    IF NEW.is_sensitive = true THEN
        NEW.retention_period_days := 3650; -- 10 years for sensitive data
    END IF;
    
    RETURN NEW;
END;
$$;


--
-- Name: validate_report_schedule(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.validate_report_schedule() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    -- If scheduling is enabled, ensure required fields are set
    IF NEW.is_scheduled = true THEN
        IF NEW.schedule_frequency IS NULL THEN
            RAISE EXCEPTION 'Schedule frequency is required when scheduling is enabled';
        END IF;
        IF NEW.next_run_at IS NULL THEN
            RAISE EXCEPTION 'Next run time is required when scheduling is enabled';
        END IF;
    END IF;
    
    -- If scheduling is disabled, clear schedule-related fields
    IF NEW.is_scheduled = false THEN
        NEW.schedule_frequency = NULL;
        NEW.schedule_config = NULL;
        NEW.next_run_at = NULL;
    END IF;
    
    RETURN NEW;
END;
$$;


--
-- Name: validate_system_config_value_v2(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.validate_system_config_value_v2() RETURNS trigger
    LANGUAGE plpgsql
    AS $_$
BEGIN
    -- Validate based on config_value_type
    CASE NEW.config_value_type
        WHEN 'string' THEN
            -- String values are always valid
            NULL;
        WHEN 'boolean' THEN
            IF NEW.config_value NOT IN ('true', 'false') THEN
                RAISE EXCEPTION 'Boolean config values must be "true" or "false"';
            END IF;
        WHEN 'integer' THEN
            IF NEW.config_value !~ '^[0-9]+$' THEN
                RAISE EXCEPTION 'Integer config values must contain only digits';
            END IF;
        WHEN 'decimal' THEN
            IF NEW.config_value !~ '^[0-9]+(\.[0-9]+)?$' THEN
                RAISE EXCEPTION 'Decimal config values must be valid numbers';
            END IF;
        WHEN 'json' THEN
            -- JSON values are validated by the JSONB column constraint
            NULL;
        WHEN 'array' THEN
            -- Array values are validated by the TEXT column constraint
            NULL;
        WHEN 'timestamp' THEN
            IF NEW.config_value !~ '^\d{4}-\d{2}-\d{2}' THEN
                RAISE EXCEPTION 'Timestamp config values must be valid dates';
            END IF;
        WHEN 'file_path' THEN
            -- File path values are always valid
            NULL;
        ELSE
            RAISE EXCEPTION 'Unknown config_value_type: %', NEW.config_value_type;
    END CASE;
    
    RETURN NEW;
EXCEPTION
    WHEN OTHERS THEN
        RAISE EXCEPTION 'Validation error: %', SQLERRM;
END;
$_$;


--
-- Name: apply_rls(jsonb, integer); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer DEFAULT (1024 * 1024)) RETURNS SETOF realtime.wal_rls
    LANGUAGE plpgsql
    AS $$
declare
-- Regclass of the table e.g. public.notes
entity_ regclass = (quote_ident(wal ->> 'schema') || '.' || quote_ident(wal ->> 'table'))::regclass;

-- I, U, D, T: insert, update ...
action realtime.action = (
    case wal ->> 'action'
        when 'I' then 'INSERT'
        when 'U' then 'UPDATE'
        when 'D' then 'DELETE'
        else 'ERROR'
    end
);

-- Is row level security enabled for the table
is_rls_enabled bool = relrowsecurity from pg_class where oid = entity_;

subscriptions realtime.subscription[] = array_agg(subs)
    from
        realtime.subscription subs
    where
        subs.entity = entity_;

-- Subscription vars
roles regrole[] = array_agg(distinct us.claims_role::text)
    from
        unnest(subscriptions) us;

working_role regrole;
claimed_role regrole;
claims jsonb;

subscription_id uuid;
subscription_has_access bool;
visible_to_subscription_ids uuid[] = '{}';

-- structured info for wal's columns
columns realtime.wal_column[];
-- previous identity values for update/delete
old_columns realtime.wal_column[];

error_record_exceeds_max_size boolean = octet_length(wal::text) > max_record_bytes;

-- Primary jsonb output for record
output jsonb;

begin
perform set_config('role', null, true);

columns =
    array_agg(
        (
            x->>'name',
            x->>'type',
            x->>'typeoid',
            realtime.cast(
                (x->'value') #>> '{}',
                coalesce(
                    (x->>'typeoid')::regtype, -- null when wal2json version <= 2.4
                    (x->>'type')::regtype
                )
            ),
            (pks ->> 'name') is not null,
            true
        )::realtime.wal_column
    )
    from
        jsonb_array_elements(wal -> 'columns') x
        left join jsonb_array_elements(wal -> 'pk') pks
            on (x ->> 'name') = (pks ->> 'name');

old_columns =
    array_agg(
        (
            x->>'name',
            x->>'type',
            x->>'typeoid',
            realtime.cast(
                (x->'value') #>> '{}',
                coalesce(
                    (x->>'typeoid')::regtype, -- null when wal2json version <= 2.4
                    (x->>'type')::regtype
                )
            ),
            (pks ->> 'name') is not null,
            true
        )::realtime.wal_column
    )
    from
        jsonb_array_elements(wal -> 'identity') x
        left join jsonb_array_elements(wal -> 'pk') pks
            on (x ->> 'name') = (pks ->> 'name');

for working_role in select * from unnest(roles) loop

    -- Update `is_selectable` for columns and old_columns
    columns =
        array_agg(
            (
                c.name,
                c.type_name,
                c.type_oid,
                c.value,
                c.is_pkey,
                pg_catalog.has_column_privilege(working_role, entity_, c.name, 'SELECT')
            )::realtime.wal_column
        )
        from
            unnest(columns) c;

    old_columns =
            array_agg(
                (
                    c.name,
                    c.type_name,
                    c.type_oid,
                    c.value,
                    c.is_pkey,
                    pg_catalog.has_column_privilege(working_role, entity_, c.name, 'SELECT')
                )::realtime.wal_column
            )
            from
                unnest(old_columns) c;

    if action <> 'DELETE' and count(1) = 0 from unnest(columns) c where c.is_pkey then
        return next (
            jsonb_build_object(
                'schema', wal ->> 'schema',
                'table', wal ->> 'table',
                'type', action
            ),
            is_rls_enabled,
            -- subscriptions is already filtered by entity
            (select array_agg(s.subscription_id) from unnest(subscriptions) as s where claims_role = working_role),
            array['Error 400: Bad Request, no primary key']
        )::realtime.wal_rls;

    -- The claims role does not have SELECT permission to the primary key of entity
    elsif action <> 'DELETE' and sum(c.is_selectable::int) <> count(1) from unnest(columns) c where c.is_pkey then
        return next (
            jsonb_build_object(
                'schema', wal ->> 'schema',
                'table', wal ->> 'table',
                'type', action
            ),
            is_rls_enabled,
            (select array_agg(s.subscription_id) from unnest(subscriptions) as s where claims_role = working_role),
            array['Error 401: Unauthorized']
        )::realtime.wal_rls;

    else
        output = jsonb_build_object(
            'schema', wal ->> 'schema',
            'table', wal ->> 'table',
            'type', action,
            'commit_timestamp', to_char(
                ((wal ->> 'timestamp')::timestamptz at time zone 'utc'),
                'YYYY-MM-DD"T"HH24:MI:SS.MS"Z"'
            ),
            'columns', (
                select
                    jsonb_agg(
                        jsonb_build_object(
                            'name', pa.attname,
                            'type', pt.typname
                        )
                        order by pa.attnum asc
                    )
                from
                    pg_attribute pa
                    join pg_type pt
                        on pa.atttypid = pt.oid
                where
                    attrelid = entity_
                    and attnum > 0
                    and pg_catalog.has_column_privilege(working_role, entity_, pa.attname, 'SELECT')
            )
        )
        -- Add "record" key for insert and update
        || case
            when action in ('INSERT', 'UPDATE') then
                jsonb_build_object(
                    'record',
                    (
                        select
                            jsonb_object_agg(
                                -- if unchanged toast, get column name and value from old record
                                coalesce((c).name, (oc).name),
                                case
                                    when (c).name is null then (oc).value
                                    else (c).value
                                end
                            )
                        from
                            unnest(columns) c
                            full outer join unnest(old_columns) oc
                                on (c).name = (oc).name
                        where
                            coalesce((c).is_selectable, (oc).is_selectable)
                            and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                    )
                )
            else '{}'::jsonb
        end
        -- Add "old_record" key for update and delete
        || case
            when action = 'UPDATE' then
                jsonb_build_object(
                        'old_record',
                        (
                            select jsonb_object_agg((c).name, (c).value)
                            from unnest(old_columns) c
                            where
                                (c).is_selectable
                                and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                        )
                    )
            when action = 'DELETE' then
                jsonb_build_object(
                    'old_record',
                    (
                        select jsonb_object_agg((c).name, (c).value)
                        from unnest(old_columns) c
                        where
                            (c).is_selectable
                            and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                            and ( not is_rls_enabled or (c).is_pkey ) -- if RLS enabled, we can't secure deletes so filter to pkey
                    )
                )
            else '{}'::jsonb
        end;

        -- Create the prepared statement
        if is_rls_enabled and action <> 'DELETE' then
            if (select 1 from pg_prepared_statements where name = 'walrus_rls_stmt' limit 1) > 0 then
                deallocate walrus_rls_stmt;
            end if;
            execute realtime.build_prepared_statement_sql('walrus_rls_stmt', entity_, columns);
        end if;

        visible_to_subscription_ids = '{}';

        for subscription_id, claims in (
                select
                    subs.subscription_id,
                    subs.claims
                from
                    unnest(subscriptions) subs
                where
                    subs.entity = entity_
                    and subs.claims_role = working_role
                    and (
                        realtime.is_visible_through_filters(columns, subs.filters)
                        or (
                          action = 'DELETE'
                          and realtime.is_visible_through_filters(old_columns, subs.filters)
                        )
                    )
        ) loop

            if not is_rls_enabled or action = 'DELETE' then
                visible_to_subscription_ids = visible_to_subscription_ids || subscription_id;
            else
                -- Check if RLS allows the role to see the record
                perform
                    -- Trim leading and trailing quotes from working_role because set_config
                    -- doesn't recognize the role as valid if they are included
                    set_config('role', trim(both '"' from working_role::text), true),
                    set_config('request.jwt.claims', claims::text, true);

                execute 'execute walrus_rls_stmt' into subscription_has_access;

                if subscription_has_access then
                    visible_to_subscription_ids = visible_to_subscription_ids || subscription_id;
                end if;
            end if;
        end loop;

        perform set_config('role', null, true);

        return next (
            output,
            is_rls_enabled,
            visible_to_subscription_ids,
            case
                when error_record_exceeds_max_size then array['Error 413: Payload Too Large']
                else '{}'
            end
        )::realtime.wal_rls;

    end if;
end loop;

perform set_config('role', null, true);
end;
$$;


--
-- Name: broadcast_changes(text, text, text, text, text, record, record, text); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text DEFAULT 'ROW'::text) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
    -- Declare a variable to hold the JSONB representation of the row
    row_data jsonb := '{}'::jsonb;
BEGIN
    IF level = 'STATEMENT' THEN
        RAISE EXCEPTION 'function can only be triggered for each row, not for each statement';
    END IF;
    -- Check the operation type and handle accordingly
    IF operation = 'INSERT' OR operation = 'UPDATE' OR operation = 'DELETE' THEN
        row_data := jsonb_build_object('old_record', OLD, 'record', NEW, 'operation', operation, 'table', table_name, 'schema', table_schema);
        PERFORM realtime.send (row_data, event_name, topic_name);
    ELSE
        RAISE EXCEPTION 'Unexpected operation type: %', operation;
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        RAISE EXCEPTION 'Failed to process the row: %', SQLERRM;
END;

$$;


--
-- Name: build_prepared_statement_sql(text, regclass, realtime.wal_column[]); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) RETURNS text
    LANGUAGE sql
    AS $$
      /*
      Builds a sql string that, if executed, creates a prepared statement to
      tests retrive a row from *entity* by its primary key columns.
      Example
          select realtime.build_prepared_statement_sql('public.notes', '{"id"}'::text[], '{"bigint"}'::text[])
      */
          select
      'prepare ' || prepared_statement_name || ' as
          select
              exists(
                  select
                      1
                  from
                      ' || entity || '
                  where
                      ' || string_agg(quote_ident(pkc.name) || '=' || quote_nullable(pkc.value #>> '{}') , ' and ') || '
              )'
          from
              unnest(columns) pkc
          where
              pkc.is_pkey
          group by
              entity
      $$;


--
-- Name: cast(text, regtype); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime."cast"(val text, type_ regtype) RETURNS jsonb
    LANGUAGE plpgsql IMMUTABLE
    AS $$
    declare
      res jsonb;
    begin
      execute format('select to_jsonb(%L::'|| type_::text || ')', val)  into res;
      return res;
    end
    $$;


--
-- Name: check_equality_op(realtime.equality_op, regtype, text, text); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) RETURNS boolean
    LANGUAGE plpgsql IMMUTABLE
    AS $$
      /*
      Casts *val_1* and *val_2* as type *type_* and check the *op* condition for truthiness
      */
      declare
          op_symbol text = (
              case
                  when op = 'eq' then '='
                  when op = 'neq' then '!='
                  when op = 'lt' then '<'
                  when op = 'lte' then '<='
                  when op = 'gt' then '>'
                  when op = 'gte' then '>='
                  when op = 'in' then '= any'
                  else 'UNKNOWN OP'
              end
          );
          res boolean;
      begin
          execute format(
              'select %L::'|| type_::text || ' ' || op_symbol
              || ' ( %L::'
              || (
                  case
                      when op = 'in' then type_::text || '[]'
                      else type_::text end
              )
              || ')', val_1, val_2) into res;
          return res;
      end;
      $$;


--
-- Name: is_visible_through_filters(realtime.wal_column[], realtime.user_defined_filter[]); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) RETURNS boolean
    LANGUAGE sql IMMUTABLE
    AS $_$
    /*
    Should the record be visible (true) or filtered out (false) after *filters* are applied
    */
        select
            -- Default to allowed when no filters present
            $2 is null -- no filters. this should not happen because subscriptions has a default
            or array_length($2, 1) is null -- array length of an empty array is null
            or bool_and(
                coalesce(
                    realtime.check_equality_op(
                        op:=f.op,
                        type_:=coalesce(
                            col.type_oid::regtype, -- null when wal2json version <= 2.4
                            col.type_name::regtype
                        ),
                        -- cast jsonb to text
                        val_1:=col.value #>> '{}',
                        val_2:=f.value
                    ),
                    false -- if null, filter does not match
                )
            )
        from
            unnest(filters) f
            join unnest(columns) col
                on f.column_name = col.name;
    $_$;


--
-- Name: list_changes(name, name, integer, integer); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) RETURNS SETOF realtime.wal_rls
    LANGUAGE sql
    SET log_min_messages TO 'fatal'
    AS $$
      with pub as (
        select
          concat_ws(
            ',',
            case when bool_or(pubinsert) then 'insert' else null end,
            case when bool_or(pubupdate) then 'update' else null end,
            case when bool_or(pubdelete) then 'delete' else null end
          ) as w2j_actions,
          coalesce(
            string_agg(
              realtime.quote_wal2json(format('%I.%I', schemaname, tablename)::regclass),
              ','
            ) filter (where ppt.tablename is not null and ppt.tablename not like '% %'),
            ''
          ) w2j_add_tables
        from
          pg_publication pp
          left join pg_publication_tables ppt
            on pp.pubname = ppt.pubname
        where
          pp.pubname = publication
        group by
          pp.pubname
        limit 1
      ),
      w2j as (
        select
          x.*, pub.w2j_add_tables
        from
          pub,
          pg_logical_slot_get_changes(
            slot_name, null, max_changes,
            'include-pk', 'true',
            'include-transaction', 'false',
            'include-timestamp', 'true',
            'include-type-oids', 'true',
            'format-version', '2',
            'actions', pub.w2j_actions,
            'add-tables', pub.w2j_add_tables
          ) x
      )
      select
        xyz.wal,
        xyz.is_rls_enabled,
        xyz.subscription_ids,
        xyz.errors
      from
        w2j,
        realtime.apply_rls(
          wal := w2j.data::jsonb,
          max_record_bytes := max_record_bytes
        ) xyz(wal, is_rls_enabled, subscription_ids, errors)
      where
        w2j.w2j_add_tables <> ''
        and xyz.subscription_ids[1] is not null
    $$;


--
-- Name: quote_wal2json(regclass); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.quote_wal2json(entity regclass) RETURNS text
    LANGUAGE sql IMMUTABLE STRICT
    AS $$
      select
        (
          select string_agg('' || ch,'')
          from unnest(string_to_array(nsp.nspname::text, null)) with ordinality x(ch, idx)
          where
            not (x.idx = 1 and x.ch = '"')
            and not (
              x.idx = array_length(string_to_array(nsp.nspname::text, null), 1)
              and x.ch = '"'
            )
        )
        || '.'
        || (
          select string_agg('' || ch,'')
          from unnest(string_to_array(pc.relname::text, null)) with ordinality x(ch, idx)
          where
            not (x.idx = 1 and x.ch = '"')
            and not (
              x.idx = array_length(string_to_array(nsp.nspname::text, null), 1)
              and x.ch = '"'
            )
          )
      from
        pg_class pc
        join pg_namespace nsp
          on pc.relnamespace = nsp.oid
      where
        pc.oid = entity
    $$;


--
-- Name: send(jsonb, text, text, boolean); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean DEFAULT true) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
  BEGIN
    -- Set the topic configuration
    EXECUTE format('SET LOCAL realtime.topic TO %L', topic);

    -- Attempt to insert the message
    INSERT INTO realtime.messages (payload, event, topic, private, extension)
    VALUES (payload, event, topic, private, 'broadcast');
  EXCEPTION
    WHEN OTHERS THEN
      -- Capture and notify the error
      RAISE WARNING 'ErrorSendingBroadcastMessage: %', SQLERRM;
  END;
END;
$$;


--
-- Name: subscription_check_filters(); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.subscription_check_filters() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
    /*
    Validates that the user defined filters for a subscription:
    - refer to valid columns that the claimed role may access
    - values are coercable to the correct column type
    */
    declare
        col_names text[] = coalesce(
                array_agg(c.column_name order by c.ordinal_position),
                '{}'::text[]
            )
            from
                information_schema.columns c
            where
                format('%I.%I', c.table_schema, c.table_name)::regclass = new.entity
                and pg_catalog.has_column_privilege(
                    (new.claims ->> 'role'),
                    format('%I.%I', c.table_schema, c.table_name)::regclass,
                    c.column_name,
                    'SELECT'
                );
        filter realtime.user_defined_filter;
        col_type regtype;

        in_val jsonb;
    begin
        for filter in select * from unnest(new.filters) loop
            -- Filtered column is valid
            if not filter.column_name = any(col_names) then
                raise exception 'invalid column for filter %', filter.column_name;
            end if;

            -- Type is sanitized and safe for string interpolation
            col_type = (
                select atttypid::regtype
                from pg_catalog.pg_attribute
                where attrelid = new.entity
                      and attname = filter.column_name
            );
            if col_type is null then
                raise exception 'failed to lookup type for column %', filter.column_name;
            end if;

            -- Set maximum number of entries for in filter
            if filter.op = 'in'::realtime.equality_op then
                in_val = realtime.cast(filter.value, (col_type::text || '[]')::regtype);
                if coalesce(jsonb_array_length(in_val), 0) > 100 then
                    raise exception 'too many values for `in` filter. Maximum 100';
                end if;
            else
                -- raises an exception if value is not coercable to type
                perform realtime.cast(filter.value, col_type);
            end if;

        end loop;

        -- Apply consistent order to filters so the unique constraint on
        -- (subscription_id, entity, filters) can't be tricked by a different filter order
        new.filters = coalesce(
            array_agg(f order by f.column_name, f.op, f.value),
            '{}'
        ) from unnest(new.filters) f;

        return new;
    end;
    $$;


--
-- Name: to_regrole(text); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.to_regrole(role_name text) RETURNS regrole
    LANGUAGE sql IMMUTABLE
    AS $$ select role_name::regrole $$;


--
-- Name: topic(); Type: FUNCTION; Schema: realtime; Owner: -
--

CREATE FUNCTION realtime.topic() RETURNS text
    LANGUAGE sql STABLE
    AS $$
select nullif(current_setting('realtime.topic', true), '')::text;
$$;


--
-- Name: add_prefixes(text, text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.add_prefixes(_bucket_id text, _name text) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    prefixes text[];
BEGIN
    prefixes := "storage"."get_prefixes"("_name");

    IF array_length(prefixes, 1) > 0 THEN
        INSERT INTO storage.prefixes (name, bucket_id)
        SELECT UNNEST(prefixes) as name, "_bucket_id" ON CONFLICT DO NOTHING;
    END IF;
END;
$$;


--
-- Name: can_insert_object(text, text, uuid, jsonb); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.can_insert_object(bucketid text, name text, owner uuid, metadata jsonb) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
  INSERT INTO "storage"."objects" ("bucket_id", "name", "owner", "metadata") VALUES (bucketid, name, owner, metadata);
  -- hack to rollback the successful insert
  RAISE sqlstate 'PT200' using
  message = 'ROLLBACK',
  detail = 'rollback successful insert';
END
$$;


--
-- Name: delete_prefix(text, text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.delete_prefix(_bucket_id text, _name text) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    -- Check if we can delete the prefix
    IF EXISTS(
        SELECT FROM "storage"."prefixes"
        WHERE "prefixes"."bucket_id" = "_bucket_id"
          AND level = "storage"."get_level"("_name") + 1
          AND "prefixes"."name" COLLATE "C" LIKE "_name" || '/%'
        LIMIT 1
    )
    OR EXISTS(
        SELECT FROM "storage"."objects"
        WHERE "objects"."bucket_id" = "_bucket_id"
          AND "storage"."get_level"("objects"."name") = "storage"."get_level"("_name") + 1
          AND "objects"."name" COLLATE "C" LIKE "_name" || '/%'
        LIMIT 1
    ) THEN
    -- There are sub-objects, skip deletion
    RETURN false;
    ELSE
        DELETE FROM "storage"."prefixes"
        WHERE "prefixes"."bucket_id" = "_bucket_id"
          AND level = "storage"."get_level"("_name")
          AND "prefixes"."name" = "_name";
        RETURN true;
    END IF;
END;
$$;


--
-- Name: delete_prefix_hierarchy_trigger(); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.delete_prefix_hierarchy_trigger() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
    prefix text;
BEGIN
    prefix := "storage"."get_prefix"(OLD."name");

    IF coalesce(prefix, '') != '' THEN
        PERFORM "storage"."delete_prefix"(OLD."bucket_id", prefix);
    END IF;

    RETURN OLD;
END;
$$;


--
-- Name: enforce_bucket_name_length(); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.enforce_bucket_name_length() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
begin
    if length(new.name) > 100 then
        raise exception 'bucket name "%" is too long (% characters). Max is 100.', new.name, length(new.name);
    end if;
    return new;
end;
$$;


--
-- Name: extension(text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.extension(name text) RETURNS text
    LANGUAGE plpgsql IMMUTABLE
    AS $$
DECLARE
    _parts text[];
    _filename text;
BEGIN
    SELECT string_to_array(name, '/') INTO _parts;
    SELECT _parts[array_length(_parts,1)] INTO _filename;
    RETURN reverse(split_part(reverse(_filename), '.', 1));
END
$$;


--
-- Name: filename(text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.filename(name text) RETURNS text
    LANGUAGE plpgsql
    AS $$
DECLARE
_parts text[];
BEGIN
	select string_to_array(name, '/') into _parts;
	return _parts[array_length(_parts,1)];
END
$$;


--
-- Name: foldername(text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.foldername(name text) RETURNS text[]
    LANGUAGE plpgsql IMMUTABLE
    AS $$
DECLARE
    _parts text[];
BEGIN
    -- Split on "/" to get path segments
    SELECT string_to_array(name, '/') INTO _parts;
    -- Return everything except the last segment
    RETURN _parts[1 : array_length(_parts,1) - 1];
END
$$;


--
-- Name: get_level(text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.get_level(name text) RETURNS integer
    LANGUAGE sql IMMUTABLE STRICT
    AS $$
SELECT array_length(string_to_array("name", '/'), 1);
$$;


--
-- Name: get_prefix(text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.get_prefix(name text) RETURNS text
    LANGUAGE sql IMMUTABLE STRICT
    AS $_$
SELECT
    CASE WHEN strpos("name", '/') > 0 THEN
             regexp_replace("name", '[\/]{1}[^\/]+\/?$', '')
         ELSE
             ''
        END;
$_$;


--
-- Name: get_prefixes(text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.get_prefixes(name text) RETURNS text[]
    LANGUAGE plpgsql IMMUTABLE STRICT
    AS $$
DECLARE
    parts text[];
    prefixes text[];
    prefix text;
BEGIN
    -- Split the name into parts by '/'
    parts := string_to_array("name", '/');
    prefixes := '{}';

    -- Construct the prefixes, stopping one level below the last part
    FOR i IN 1..array_length(parts, 1) - 1 LOOP
            prefix := array_to_string(parts[1:i], '/');
            prefixes := array_append(prefixes, prefix);
    END LOOP;

    RETURN prefixes;
END;
$$;


--
-- Name: get_size_by_bucket(); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.get_size_by_bucket() RETURNS TABLE(size bigint, bucket_id text)
    LANGUAGE plpgsql STABLE
    AS $$
BEGIN
    return query
        select sum((metadata->>'size')::bigint) as size, obj.bucket_id
        from "storage".objects as obj
        group by obj.bucket_id;
END
$$;


--
-- Name: list_multipart_uploads_with_delimiter(text, text, text, integer, text, text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.list_multipart_uploads_with_delimiter(bucket_id text, prefix_param text, delimiter_param text, max_keys integer DEFAULT 100, next_key_token text DEFAULT ''::text, next_upload_token text DEFAULT ''::text) RETURNS TABLE(key text, id text, created_at timestamp with time zone)
    LANGUAGE plpgsql
    AS $_$
BEGIN
    RETURN QUERY EXECUTE
        'SELECT DISTINCT ON(key COLLATE "C") * from (
            SELECT
                CASE
                    WHEN position($2 IN substring(key from length($1) + 1)) > 0 THEN
                        substring(key from 1 for length($1) + position($2 IN substring(key from length($1) + 1)))
                    ELSE
                        key
                END AS key, id, created_at
            FROM
                storage.s3_multipart_uploads
            WHERE
                bucket_id = $5 AND
                key ILIKE $1 || ''%'' AND
                CASE
                    WHEN $4 != '''' AND $6 = '''' THEN
                        CASE
                            WHEN position($2 IN substring(key from length($1) + 1)) > 0 THEN
                                substring(key from 1 for length($1) + position($2 IN substring(key from length($1) + 1))) COLLATE "C" > $4
                            ELSE
                                key COLLATE "C" > $4
                            END
                    ELSE
                        true
                END AND
                CASE
                    WHEN $6 != '''' THEN
                        id COLLATE "C" > $6
                    ELSE
                        true
                    END
            ORDER BY
                key COLLATE "C" ASC, created_at ASC) as e order by key COLLATE "C" LIMIT $3'
        USING prefix_param, delimiter_param, max_keys, next_key_token, bucket_id, next_upload_token;
END;
$_$;


--
-- Name: list_objects_with_delimiter(text, text, text, integer, text, text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.list_objects_with_delimiter(bucket_id text, prefix_param text, delimiter_param text, max_keys integer DEFAULT 100, start_after text DEFAULT ''::text, next_token text DEFAULT ''::text) RETURNS TABLE(name text, id uuid, metadata jsonb, updated_at timestamp with time zone)
    LANGUAGE plpgsql
    AS $_$
BEGIN
    RETURN QUERY EXECUTE
        'SELECT DISTINCT ON(name COLLATE "C") * from (
            SELECT
                CASE
                    WHEN position($2 IN substring(name from length($1) + 1)) > 0 THEN
                        substring(name from 1 for length($1) + position($2 IN substring(name from length($1) + 1)))
                    ELSE
                        name
                END AS name, id, metadata, updated_at
            FROM
                storage.objects
            WHERE
                bucket_id = $5 AND
                name ILIKE $1 || ''%'' AND
                CASE
                    WHEN $6 != '''' THEN
                    name COLLATE "C" > $6
                ELSE true END
                AND CASE
                    WHEN $4 != '''' THEN
                        CASE
                            WHEN position($2 IN substring(name from length($1) + 1)) > 0 THEN
                                substring(name from 1 for length($1) + position($2 IN substring(name from length($1) + 1))) COLLATE "C" > $4
                            ELSE
                                name COLLATE "C" > $4
                            END
                    ELSE
                        true
                END
            ORDER BY
                name COLLATE "C" ASC) as e order by name COLLATE "C" LIMIT $3'
        USING prefix_param, delimiter_param, max_keys, next_token, bucket_id, start_after;
END;
$_$;


--
-- Name: objects_insert_prefix_trigger(); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.objects_insert_prefix_trigger() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    PERFORM "storage"."add_prefixes"(NEW."bucket_id", NEW."name");
    NEW.level := "storage"."get_level"(NEW."name");

    RETURN NEW;
END;
$$;


--
-- Name: objects_update_prefix_trigger(); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.objects_update_prefix_trigger() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
    old_prefixes TEXT[];
BEGIN
    -- Ensure this is an update operation and the name has changed
    IF TG_OP = 'UPDATE' AND (NEW."name" <> OLD."name" OR NEW."bucket_id" <> OLD."bucket_id") THEN
        -- Retrieve old prefixes
        old_prefixes := "storage"."get_prefixes"(OLD."name");

        -- Remove old prefixes that are only used by this object
        WITH all_prefixes as (
            SELECT unnest(old_prefixes) as prefix
        ),
        can_delete_prefixes as (
             SELECT prefix
             FROM all_prefixes
             WHERE NOT EXISTS (
                 SELECT 1 FROM "storage"."objects"
                 WHERE "bucket_id" = OLD."bucket_id"
                   AND "name" <> OLD."name"
                   AND "name" LIKE (prefix || '%')
             )
         )
        DELETE FROM "storage"."prefixes" WHERE name IN (SELECT prefix FROM can_delete_prefixes);

        -- Add new prefixes
        PERFORM "storage"."add_prefixes"(NEW."bucket_id", NEW."name");
    END IF;
    -- Set the new level
    NEW."level" := "storage"."get_level"(NEW."name");

    RETURN NEW;
END;
$$;


--
-- Name: operation(); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.operation() RETURNS text
    LANGUAGE plpgsql STABLE
    AS $$
BEGIN
    RETURN current_setting('storage.operation', true);
END;
$$;


--
-- Name: prefixes_insert_trigger(); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.prefixes_insert_trigger() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    PERFORM "storage"."add_prefixes"(NEW."bucket_id", NEW."name");
    RETURN NEW;
END;
$$;


--
-- Name: search(text, text, integer, integer, integer, text, text, text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.search(prefix text, bucketname text, limits integer DEFAULT 100, levels integer DEFAULT 1, offsets integer DEFAULT 0, search text DEFAULT ''::text, sortcolumn text DEFAULT 'name'::text, sortorder text DEFAULT 'asc'::text) RETURNS TABLE(name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb)
    LANGUAGE plpgsql
    AS $$
declare
    can_bypass_rls BOOLEAN;
begin
    SELECT rolbypassrls
    INTO can_bypass_rls
    FROM pg_roles
    WHERE rolname = coalesce(nullif(current_setting('role', true), 'none'), current_user);

    IF can_bypass_rls THEN
        RETURN QUERY SELECT * FROM storage.search_v1_optimised(prefix, bucketname, limits, levels, offsets, search, sortcolumn, sortorder);
    ELSE
        RETURN QUERY SELECT * FROM storage.search_legacy_v1(prefix, bucketname, limits, levels, offsets, search, sortcolumn, sortorder);
    END IF;
end;
$$;


--
-- Name: search_legacy_v1(text, text, integer, integer, integer, text, text, text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.search_legacy_v1(prefix text, bucketname text, limits integer DEFAULT 100, levels integer DEFAULT 1, offsets integer DEFAULT 0, search text DEFAULT ''::text, sortcolumn text DEFAULT 'name'::text, sortorder text DEFAULT 'asc'::text) RETURNS TABLE(name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb)
    LANGUAGE plpgsql STABLE
    AS $_$
declare
    v_order_by text;
    v_sort_order text;
begin
    case
        when sortcolumn = 'name' then
            v_order_by = 'name';
        when sortcolumn = 'updated_at' then
            v_order_by = 'updated_at';
        when sortcolumn = 'created_at' then
            v_order_by = 'created_at';
        when sortcolumn = 'last_accessed_at' then
            v_order_by = 'last_accessed_at';
        else
            v_order_by = 'name';
        end case;

    case
        when sortorder = 'asc' then
            v_sort_order = 'asc';
        when sortorder = 'desc' then
            v_sort_order = 'desc';
        else
            v_sort_order = 'asc';
        end case;

    v_order_by = v_order_by || ' ' || v_sort_order;

    return query execute
        'with folders as (
           select path_tokens[$1] as folder
           from storage.objects
             where objects.name ilike $2 || $3 || ''%''
               and bucket_id = $4
               and array_length(objects.path_tokens, 1) <> $1
           group by folder
           order by folder ' || v_sort_order || '
     )
     (select folder as "name",
            null as id,
            null as updated_at,
            null as created_at,
            null as last_accessed_at,
            null as metadata from folders)
     union all
     (select path_tokens[$1] as "name",
            id,
            updated_at,
            created_at,
            last_accessed_at,
            metadata
     from storage.objects
     where objects.name ilike $2 || $3 || ''%''
       and bucket_id = $4
       and array_length(objects.path_tokens, 1) = $1
     order by ' || v_order_by || ')
     limit $5
     offset $6' using levels, prefix, search, bucketname, limits, offsets;
end;
$_$;


--
-- Name: search_v1_optimised(text, text, integer, integer, integer, text, text, text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.search_v1_optimised(prefix text, bucketname text, limits integer DEFAULT 100, levels integer DEFAULT 1, offsets integer DEFAULT 0, search text DEFAULT ''::text, sortcolumn text DEFAULT 'name'::text, sortorder text DEFAULT 'asc'::text) RETURNS TABLE(name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb)
    LANGUAGE plpgsql STABLE
    AS $_$
declare
    v_order_by text;
    v_sort_order text;
begin
    case
        when sortcolumn = 'name' then
            v_order_by = 'name';
        when sortcolumn = 'updated_at' then
            v_order_by = 'updated_at';
        when sortcolumn = 'created_at' then
            v_order_by = 'created_at';
        when sortcolumn = 'last_accessed_at' then
            v_order_by = 'last_accessed_at';
        else
            v_order_by = 'name';
        end case;

    case
        when sortorder = 'asc' then
            v_sort_order = 'asc';
        when sortorder = 'desc' then
            v_sort_order = 'desc';
        else
            v_sort_order = 'asc';
        end case;

    v_order_by = v_order_by || ' ' || v_sort_order;

    return query execute
        'with folders as (
           select (string_to_array(name, ''/''))[level] as name
           from storage.prefixes
             where lower(prefixes.name) like lower($2 || $3) || ''%''
               and bucket_id = $4
               and level = $1
           order by name ' || v_sort_order || '
     )
     (select name,
            null as id,
            null as updated_at,
            null as created_at,
            null as last_accessed_at,
            null as metadata from folders)
     union all
     (select path_tokens[level] as "name",
            id,
            updated_at,
            created_at,
            last_accessed_at,
            metadata
     from storage.objects
     where lower(objects.name) like lower($2 || $3) || ''%''
       and bucket_id = $4
       and level = $1
     order by ' || v_order_by || ')
     limit $5
     offset $6' using levels, prefix, search, bucketname, limits, offsets;
end;
$_$;


--
-- Name: search_v2(text, text, integer, integer, text); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.search_v2(prefix text, bucket_name text, limits integer DEFAULT 100, levels integer DEFAULT 1, start_after text DEFAULT ''::text) RETURNS TABLE(key text, name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, metadata jsonb)
    LANGUAGE plpgsql STABLE
    AS $_$
BEGIN
    RETURN query EXECUTE
        $sql$
        SELECT * FROM (
            (
                SELECT
                    split_part(name, '/', $4) AS key,
                    name || '/' AS name,
                    NULL::uuid AS id,
                    NULL::timestamptz AS updated_at,
                    NULL::timestamptz AS created_at,
                    NULL::jsonb AS metadata
                FROM storage.prefixes
                WHERE name COLLATE "C" LIKE $1 || '%'
                AND bucket_id = $2
                AND level = $4
                AND name COLLATE "C" > $5
                ORDER BY prefixes.name COLLATE "C" LIMIT $3
            )
            UNION ALL
            (SELECT split_part(name, '/', $4) AS key,
                name,
                id,
                updated_at,
                created_at,
                metadata
            FROM storage.objects
            WHERE name COLLATE "C" LIKE $1 || '%'
                AND bucket_id = $2
                AND level = $4
                AND name COLLATE "C" > $5
            ORDER BY name COLLATE "C" LIMIT $3)
        ) obj
        ORDER BY name COLLATE "C" LIMIT $3;
        $sql$
        USING prefix, bucket_name, limits, levels, start_after;
END;
$_$;


--
-- Name: update_updated_at_column(); Type: FUNCTION; Schema: storage; Owner: -
--

CREATE FUNCTION storage.update_updated_at_column() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = now();
    RETURN NEW; 
END;
$$;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: audit_log_entries; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.audit_log_entries (
    instance_id uuid,
    id uuid NOT NULL,
    payload json,
    created_at timestamp with time zone,
    ip_address character varying(64) DEFAULT ''::character varying NOT NULL
);


--
-- Name: TABLE audit_log_entries; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.audit_log_entries IS 'Auth: Audit trail for user actions.';


--
-- Name: flow_state; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.flow_state (
    id uuid NOT NULL,
    user_id uuid,
    auth_code text NOT NULL,
    code_challenge_method auth.code_challenge_method NOT NULL,
    code_challenge text NOT NULL,
    provider_type text NOT NULL,
    provider_access_token text,
    provider_refresh_token text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    authentication_method text NOT NULL,
    auth_code_issued_at timestamp with time zone
);


--
-- Name: TABLE flow_state; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.flow_state IS 'stores metadata for pkce logins';


--
-- Name: identities; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.identities (
    provider_id text NOT NULL,
    user_id uuid NOT NULL,
    identity_data jsonb NOT NULL,
    provider text NOT NULL,
    last_sign_in_at timestamp with time zone,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    email text GENERATED ALWAYS AS (lower((identity_data ->> 'email'::text))) STORED,
    id uuid DEFAULT gen_random_uuid() NOT NULL
);


--
-- Name: TABLE identities; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.identities IS 'Auth: Stores identities associated to a user.';


--
-- Name: COLUMN identities.email; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON COLUMN auth.identities.email IS 'Auth: Email is a generated column that references the optional email property in the identity_data';


--
-- Name: instances; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.instances (
    id uuid NOT NULL,
    uuid uuid,
    raw_base_config text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone
);


--
-- Name: TABLE instances; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.instances IS 'Auth: Manages users across multiple sites.';


--
-- Name: mfa_amr_claims; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.mfa_amr_claims (
    session_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    authentication_method text NOT NULL,
    id uuid NOT NULL
);


--
-- Name: TABLE mfa_amr_claims; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.mfa_amr_claims IS 'auth: stores authenticator method reference claims for multi factor authentication';


--
-- Name: mfa_challenges; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.mfa_challenges (
    id uuid NOT NULL,
    factor_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL,
    verified_at timestamp with time zone,
    ip_address inet NOT NULL,
    otp_code text,
    web_authn_session_data jsonb
);


--
-- Name: TABLE mfa_challenges; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.mfa_challenges IS 'auth: stores metadata about challenge requests made';


--
-- Name: mfa_factors; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.mfa_factors (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    friendly_name text,
    factor_type auth.factor_type NOT NULL,
    status auth.factor_status NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    secret text,
    phone text,
    last_challenged_at timestamp with time zone,
    web_authn_credential jsonb,
    web_authn_aaguid uuid
);


--
-- Name: TABLE mfa_factors; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.mfa_factors IS 'auth: stores metadata about factors';


--
-- Name: oauth_clients; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.oauth_clients (
    id uuid NOT NULL,
    client_id text NOT NULL,
    client_secret_hash text NOT NULL,
    registration_type auth.oauth_registration_type NOT NULL,
    redirect_uris text NOT NULL,
    grant_types text NOT NULL,
    client_name text,
    client_uri text,
    logo_uri text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    deleted_at timestamp with time zone,
    CONSTRAINT oauth_clients_client_name_length CHECK ((char_length(client_name) <= 1024)),
    CONSTRAINT oauth_clients_client_uri_length CHECK ((char_length(client_uri) <= 2048)),
    CONSTRAINT oauth_clients_logo_uri_length CHECK ((char_length(logo_uri) <= 2048))
);


--
-- Name: one_time_tokens; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.one_time_tokens (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    token_type auth.one_time_token_type NOT NULL,
    token_hash text NOT NULL,
    relates_to text NOT NULL,
    created_at timestamp without time zone DEFAULT now() NOT NULL,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    CONSTRAINT one_time_tokens_token_hash_check CHECK ((char_length(token_hash) > 0))
);


--
-- Name: refresh_tokens; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.refresh_tokens (
    instance_id uuid,
    id bigint NOT NULL,
    token character varying(255),
    user_id character varying(255),
    revoked boolean,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    parent character varying(255),
    session_id uuid
);


--
-- Name: TABLE refresh_tokens; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.refresh_tokens IS 'Auth: Store of tokens used to refresh JWT tokens once they expire.';


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE; Schema: auth; Owner: -
--

CREATE SEQUENCE auth.refresh_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: auth; Owner: -
--

ALTER SEQUENCE auth.refresh_tokens_id_seq OWNED BY auth.refresh_tokens.id;


--
-- Name: saml_providers; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.saml_providers (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    entity_id text NOT NULL,
    metadata_xml text NOT NULL,
    metadata_url text,
    attribute_mapping jsonb,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    name_id_format text,
    CONSTRAINT "entity_id not empty" CHECK ((char_length(entity_id) > 0)),
    CONSTRAINT "metadata_url not empty" CHECK (((metadata_url = NULL::text) OR (char_length(metadata_url) > 0))),
    CONSTRAINT "metadata_xml not empty" CHECK ((char_length(metadata_xml) > 0))
);


--
-- Name: TABLE saml_providers; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.saml_providers IS 'Auth: Manages SAML Identity Provider connections.';


--
-- Name: saml_relay_states; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.saml_relay_states (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    request_id text NOT NULL,
    for_email text,
    redirect_to text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    flow_state_id uuid,
    CONSTRAINT "request_id not empty" CHECK ((char_length(request_id) > 0))
);


--
-- Name: TABLE saml_relay_states; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.saml_relay_states IS 'Auth: Contains SAML Relay State information for each Service Provider initiated login.';


--
-- Name: schema_migrations; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.schema_migrations (
    version character varying(255) NOT NULL
);


--
-- Name: TABLE schema_migrations; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.schema_migrations IS 'Auth: Manages updates to the auth system.';


--
-- Name: sessions; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.sessions (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    factor_id uuid,
    aal auth.aal_level,
    not_after timestamp with time zone,
    refreshed_at timestamp without time zone,
    user_agent text,
    ip inet,
    tag text
);


--
-- Name: TABLE sessions; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.sessions IS 'Auth: Stores session data associated to a user.';


--
-- Name: COLUMN sessions.not_after; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON COLUMN auth.sessions.not_after IS 'Auth: Not after is a nullable column that contains a timestamp after which the session should be regarded as expired.';


--
-- Name: sso_domains; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.sso_domains (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    domain text NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    CONSTRAINT "domain not empty" CHECK ((char_length(domain) > 0))
);


--
-- Name: TABLE sso_domains; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.sso_domains IS 'Auth: Manages SSO email address domain mapping to an SSO Identity Provider.';


--
-- Name: sso_providers; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.sso_providers (
    id uuid NOT NULL,
    resource_id text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    disabled boolean,
    CONSTRAINT "resource_id not empty" CHECK (((resource_id = NULL::text) OR (char_length(resource_id) > 0)))
);


--
-- Name: TABLE sso_providers; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.sso_providers IS 'Auth: Manages SSO identity provider information; see saml_providers for SAML.';


--
-- Name: COLUMN sso_providers.resource_id; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON COLUMN auth.sso_providers.resource_id IS 'Auth: Uniquely identifies a SSO provider according to a user-chosen resource ID (case insensitive), useful in infrastructure as code.';


--
-- Name: users; Type: TABLE; Schema: auth; Owner: -
--

CREATE TABLE auth.users (
    instance_id uuid,
    id uuid NOT NULL,
    aud character varying(255),
    role character varying(255),
    email character varying(255),
    encrypted_password character varying(255),
    email_confirmed_at timestamp with time zone,
    invited_at timestamp with time zone,
    confirmation_token character varying(255),
    confirmation_sent_at timestamp with time zone,
    recovery_token character varying(255),
    recovery_sent_at timestamp with time zone,
    email_change_token_new character varying(255),
    email_change character varying(255),
    email_change_sent_at timestamp with time zone,
    last_sign_in_at timestamp with time zone,
    raw_app_meta_data jsonb,
    raw_user_meta_data jsonb,
    is_super_admin boolean,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    phone text DEFAULT NULL::character varying,
    phone_confirmed_at timestamp with time zone,
    phone_change text DEFAULT ''::character varying,
    phone_change_token character varying(255) DEFAULT ''::character varying,
    phone_change_sent_at timestamp with time zone,
    confirmed_at timestamp with time zone GENERATED ALWAYS AS (LEAST(email_confirmed_at, phone_confirmed_at)) STORED,
    email_change_token_current character varying(255) DEFAULT ''::character varying,
    email_change_confirm_status smallint DEFAULT 0,
    banned_until timestamp with time zone,
    reauthentication_token character varying(255) DEFAULT ''::character varying,
    reauthentication_sent_at timestamp with time zone,
    is_sso_user boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    is_anonymous boolean DEFAULT false NOT NULL,
    CONSTRAINT users_email_change_confirm_status_check CHECK (((email_change_confirm_status >= 0) AND (email_change_confirm_status <= 2)))
);


--
-- Name: TABLE users; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON TABLE auth.users IS 'Auth: Stores user login data within a secure schema.';


--
-- Name: COLUMN users.is_sso_user; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON COLUMN auth.users.is_sso_user IS 'Auth: Set this column to true when the account comes from SSO. These accounts can have duplicate emails.';


--
-- Name: accounts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.accounts (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid NOT NULL,
    type text NOT NULL,
    provider text NOT NULL,
    provider_account_id text NOT NULL,
    refresh_token text,
    access_token text,
    expires_at bigint,
    token_type text,
    scope text,
    id_token text,
    session_state text,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now()
);


--
-- Name: analytics; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.analytics (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid,
    session_id text,
    page_visited text NOT NULL,
    time_spent_seconds integer DEFAULT 0,
    actions_performed integer DEFAULT 0,
    content_id uuid,
    content_type text,
    engagement_score numeric(3,2) DEFAULT 0.00,
    completion_rate numeric(3,2) DEFAULT 0.00,
    device_type text,
    browser_info text,
    ip_address inet,
    conversion_event text,
    revenue_impact numeric(10,2) DEFAULT 0.00,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now()
);


--
-- Name: api_keys; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.api_keys (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    key_name character varying(255) NOT NULL,
    key_description text,
    key_type character varying(100) NOT NULL,
    key_category character varying(100) NOT NULL,
    api_key_hash character varying(255) NOT NULL,
    api_key_prefix character varying(16) NOT NULL,
    key_secret_hash character varying(255),
    key_salt character varying(255),
    user_id uuid,
    created_by uuid,
    owned_by_organization character varying(255),
    permissions jsonb DEFAULT '{}'::jsonb,
    allowed_ips inet[],
    allowed_domains text[],
    allowed_user_agents text[],
    access_level character varying(50) DEFAULT 'standard'::character varying,
    rate_limit_per_minute integer DEFAULT 100,
    rate_limit_per_hour integer DEFAULT 1000,
    rate_limit_per_day integer DEFAULT 10000,
    quota_monthly_requests integer DEFAULT 100000,
    quota_monthly_tokens integer DEFAULT 1000000,
    total_requests bigint DEFAULT 0,
    total_tokens_used bigint DEFAULT 0,
    requests_this_month integer DEFAULT 0,
    tokens_used_this_month integer DEFAULT 0,
    last_request_at timestamp with time zone,
    last_token_usage_at timestamp with time zone,
    is_active boolean DEFAULT true,
    is_revoked boolean DEFAULT false,
    revoked_at timestamp with time zone,
    revoked_reason text,
    revoked_by uuid,
    expires_at timestamp with time zone,
    rotation_enabled boolean DEFAULT false,
    rotation_interval_days integer DEFAULT 90,
    last_rotated_at timestamp with time zone,
    next_rotation_at timestamp with time zone,
    audit_enabled boolean DEFAULT true,
    compliance_tags text[] DEFAULT '{}'::text[],
    data_classification character varying(50) DEFAULT 'internal'::character varying,
    webhook_url character varying(500),
    webhook_secret character varying(255),
    webhook_events text[],
    integration_config jsonb DEFAULT '{}'::jsonb,
    response_time_threshold_ms integer DEFAULT 5000,
    error_rate_threshold numeric(5,2) DEFAULT 5.0,
    health_check_enabled boolean DEFAULT false,
    health_check_interval_minutes integer DEFAULT 15,
    last_health_check timestamp with time zone,
    health_status character varying(50) DEFAULT 'unknown'::character varying,
    cost_per_request numeric(10,6) DEFAULT 0.001,
    cost_per_token numeric(10,6) DEFAULT 0.000001,
    monthly_cost_limit numeric(10,2),
    billing_account_id character varying(255),
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    CONSTRAINT api_keys_access_level_check CHECK (((access_level)::text = ANY ((ARRAY['readonly'::character varying, 'standard'::character varying, 'elevated'::character varying, 'admin'::character varying, 'system'::character varying])::text[]))),
    CONSTRAINT api_keys_data_classification_check CHECK (((data_classification)::text = ANY ((ARRAY['public'::character varying, 'internal'::character varying, 'confidential'::character varying, 'restricted'::character varying])::text[]))),
    CONSTRAINT api_keys_expiration_check CHECK (((expires_at IS NULL) OR (expires_at > created_at))),
    CONSTRAINT api_keys_health_status_check CHECK (((health_status)::text = ANY ((ARRAY['healthy'::character varying, 'warning'::character varying, 'error'::character varying, 'unknown'::character varying])::text[]))),
    CONSTRAINT api_keys_key_category_check CHECK (((key_category)::text = ANY ((ARRAY['content_generation'::character varying, 'analytics'::character varying, 'billing'::character varying, 'user_management'::character varying, 'system_admin'::character varying, 'third_party'::character varying, 'custom'::character varying])::text[]))),
    CONSTRAINT api_keys_key_type_check CHECK (((key_type)::text = ANY ((ARRAY['user_api'::character varying, 'service_account'::character varying, 'webhook'::character varying, 'integration'::character varying, 'admin'::character varying, 'temporary'::character varying, 'test'::character varying])::text[]))),
    CONSTRAINT api_keys_quota_check CHECK (((quota_monthly_requests > 0) AND (quota_monthly_tokens > 0))),
    CONSTRAINT api_keys_rate_limit_check CHECK (((rate_limit_per_minute > 0) AND (rate_limit_per_hour > 0) AND (rate_limit_per_day > 0))),
    CONSTRAINT api_keys_rotation_check CHECK (((rotation_interval_days >= 1) AND (rotation_interval_days <= 365)))
);


--
-- Name: audit_logs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.audit_logs (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    event_type character varying(100) NOT NULL,
    event_category character varying(100) NOT NULL,
    event_severity character varying(50) DEFAULT 'info'::character varying NOT NULL,
    user_id uuid,
    session_id character varying(255),
    user_email character varying(255),
    user_role character varying(100),
    ip_address inet,
    user_agent text,
    location_data jsonb DEFAULT '{}'::jsonb,
    event_description text NOT NULL,
    event_details jsonb DEFAULT '{}'::jsonb,
    affected_resource_type character varying(100),
    affected_resource_id uuid,
    affected_resource_name character varying(255),
    application_version character varying(50),
    environment character varying(50) DEFAULT 'production'::character varying,
    module character varying(100),
    function_name character varying(255),
    stack_trace text,
    execution_time_ms integer,
    memory_usage_mb numeric(10,2),
    cpu_usage_percent numeric(5,2),
    security_level character varying(50) DEFAULT 'standard'::character varying,
    compliance_tags text[] DEFAULT '{}'::text[],
    retention_period_days integer DEFAULT 2555,
    is_sensitive boolean DEFAULT false,
    old_values jsonb DEFAULT '{}'::jsonb,
    new_values jsonb DEFAULT '{}'::jsonb,
    change_summary text,
    parent_event_id uuid,
    correlation_id character varying(255),
    transaction_id character varying(255),
    processing_status character varying(50) DEFAULT 'pending'::character varying,
    processing_notes text,
    processed_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    CONSTRAINT audit_logs_environment_check CHECK (((environment)::text = ANY ((ARRAY['development'::character varying, 'staging'::character varying, 'production'::character varying])::text[]))),
    CONSTRAINT audit_logs_event_category_check CHECK (((event_category)::text = ANY ((ARRAY['authentication'::character varying, 'authorization'::character varying, 'content_management'::character varying, 'billing'::character varying, 'administration'::character varying, 'system_operations'::character varying, 'security'::character varying, 'compliance'::character varying, 'data_operations'::character varying, 'integration'::character varying, 'reporting'::character varying, 'performance'::character varying])::text[]))),
    CONSTRAINT audit_logs_event_severity_check CHECK (((event_severity)::text = ANY ((ARRAY['debug'::character varying, 'info'::character varying, 'warning'::character varying, 'error'::character varying, 'critical'::character varying])::text[]))),
    CONSTRAINT audit_logs_event_type_check CHECK (((event_type)::text = ANY ((ARRAY['user_login'::character varying, 'user_logout'::character varying, 'user_registration'::character varying, 'user_deletion'::character varying, 'content_creation'::character varying, 'content_modification'::character varying, 'content_deletion'::character varying, 'billing_change'::character varying, 'subscription_change'::character varying, 'payment_processed'::character varying, 'admin_action'::character varying, 'system_event'::character varying, 'security_event'::character varying, 'data_export'::character varying, 'api_access'::character varying, 'file_upload'::character varying, 'file_download'::character varying, 'permission_change'::character varying, 'integration_connect'::character varying, 'integration_disconnect'::character varying, 'report_generated'::character varying, 'token_usage'::character varying, 'quota_exceeded'::character varying, 'error_occurred'::character varying, 'backup_created'::character varying])::text[]))),
    CONSTRAINT audit_logs_processing_status_check CHECK (((processing_status)::text = ANY ((ARRAY['pending'::character varying, 'processed'::character varying, 'failed'::character varying, 'archived'::character varying])::text[]))),
    CONSTRAINT audit_logs_retention_check CHECK (((retention_period_days >= 30) AND (retention_period_days <= 3650))),
    CONSTRAINT audit_logs_security_level_check CHECK (((security_level)::text = ANY ((ARRAY['public'::character varying, 'internal'::character varying, 'confidential'::character varying, 'restricted'::character varying])::text[]))),
    CONSTRAINT audit_logs_severity_check CHECK (((((event_severity)::text = 'debug'::text) AND ((event_category)::text = ANY ((ARRAY['system_operations'::character varying, 'performance'::character varying])::text[]))) OR ((event_severity)::text = ANY ((ARRAY['info'::character varying, 'warning'::character varying, 'error'::character varying, 'critical'::character varying])::text[]))))
);


--
-- Name: autowriter_usage; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.autowriter_usage (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid,
    plan_name text DEFAULT 'Launch'::text NOT NULL,
    monthly_allocation integer DEFAULT 12000 NOT NULL,
    tokens_left integer DEFAULT 12000 NOT NULL,
    tokens_used integer DEFAULT 0 NOT NULL,
    period_label text DEFAULT 'Current Period'::text NOT NULL,
    period_start timestamp with time zone DEFAULT now(),
    period_end timestamp with time zone DEFAULT (now() + '1 mon'::interval),
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    CONSTRAINT autowriter_usage_plan_name_check CHECK ((plan_name = ANY (ARRAY['Launch'::text, 'Grow'::text, 'Dominate'::text])))
);


--
-- Name: billing_periods; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.billing_periods (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid,
    plan_name text NOT NULL,
    period_start timestamp with time zone NOT NULL,
    period_end timestamp with time zone NOT NULL,
    tokens_allocated integer NOT NULL,
    tokens_used integer DEFAULT 0 NOT NULL,
    tokens_remaining integer NOT NULL,
    rollover_tokens integer DEFAULT 0,
    billing_amount numeric(10,2) NOT NULL,
    payment_status text DEFAULT 'pending'::text NOT NULL,
    stripe_subscription_id text,
    stripe_invoice_id text,
    stripe_payment_intent_id text,
    next_billing_date timestamp with time zone,
    auto_renew boolean DEFAULT true,
    cancellation_date timestamp with time zone,
    refund_amount numeric(10,2) DEFAULT 0.00,
    notes text,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    CONSTRAINT billing_periods_payment_status_check CHECK ((payment_status = ANY (ARRAY['pending'::text, 'paid'::text, 'failed'::text, 'refunded'::text]))),
    CONSTRAINT billing_periods_plan_name_check CHECK ((plan_name = ANY (ARRAY['Launch'::text, 'Grow'::text, 'Dominate'::text])))
);


--
-- Name: content_downloads; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.content_downloads (
    id uuid DEFAULT extensions.uuid_generate_v4() NOT NULL,
    user_id uuid NOT NULL,
    draft_id uuid NOT NULL,
    download_type text NOT NULL,
    section_types text[],
    downloaded_at timestamp with time zone DEFAULT now(),
    ip_address inet,
    user_agent text,
    CONSTRAINT content_downloads_download_type_check CHECK ((download_type = ANY (ARRAY['markdown'::text, 'pdf'::text, 'rtf'::text, 'txt'::text])))
);


--
-- Name: content_drafts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.content_drafts (
    id uuid DEFAULT extensions.uuid_generate_v4() NOT NULL,
    user_id uuid NOT NULL,
    title text NOT NULL,
    content_type text NOT NULL,
    topic text NOT NULL,
    audience text,
    goal text,
    tone text DEFAULT 'friendly'::text,
    length_setting text DEFAULT 'standard'::text,
    reading_level text DEFAULT '10th grade'::text,
    main_content text NOT NULL,
    sections jsonb DEFAULT '{}'::jsonb,
    generation_config jsonb DEFAULT '{}'::jsonb,
    word_count integer,
    estimated_tokens integer,
    version integer DEFAULT 1,
    previous_version_id uuid,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    expires_at timestamp with time zone DEFAULT (now() + '7 days'::interval),
    is_edited boolean DEFAULT false,
    reminder_sent_day5 boolean DEFAULT false,
    reminder_sent_day7 boolean DEFAULT false,
    tags text[],
    search_vector tsvector,
    CONSTRAINT content_drafts_content_type_check CHECK ((content_type = ANY (ARRAY['blog'::text, 'newsletter'::text])))
);


--
-- Name: content_history; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.content_history (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid,
    content_type text NOT NULL,
    title text NOT NULL,
    content text NOT NULL,
    word_count integer DEFAULT 0 NOT NULL,
    tokens_used integer DEFAULT 0 NOT NULL,
    generation_cost numeric(10,4) DEFAULT 0.00 NOT NULL,
    status text DEFAULT 'generated'::text NOT NULL,
    source_prompt text,
    model_used text DEFAULT 'gpt-4'::text,
    generation_time_ms integer,
    quality_score numeric(3,2),
    tags text[] DEFAULT '{}'::text[],
    metadata jsonb DEFAULT '{}'::jsonb,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    CONSTRAINT content_history_content_type_check CHECK ((content_type = ANY (ARRAY['blog_post'::text, 'newsletter'::text, 'social_media'::text, 'email'::text, 'article'::text, 'product_description'::text, 'other'::text]))),
    CONSTRAINT content_history_quality_score_check CHECK (((quality_score >= (0)::numeric) AND (quality_score <= (5)::numeric))),
    CONSTRAINT content_history_status_check CHECK ((status = ANY (ARRAY['generated'::text, 'edited'::text, 'published'::text, 'archived'::text])))
);


--
-- Name: user_profiles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_profiles (
    id uuid NOT NULL,
    email text NOT NULL,
    full_name text,
    stripe_customer_id text,
    subscription_status text DEFAULT 'trial'::text,
    trial_started_at timestamp with time zone DEFAULT now(),
    trial_expires_at timestamp with time zone DEFAULT (now() + '7 days'::interval),
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    CONSTRAINT user_profiles_subscription_status_check CHECK ((subscription_status = ANY (ARRAY['trial'::text, 'active'::text, 'canceled'::text, 'expired'::text])))
);


--
-- Name: content_reminder_queue; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.content_reminder_queue AS
 SELECT cd.id AS draft_id,
    cd.user_id,
    cd.title,
    cd.content_type,
    cd.created_at,
    cd.expires_at,
    up.email,
    up.full_name,
        CASE
            WHEN ((cd.expires_at <= (now() + '2 days'::interval)) AND (NOT cd.reminder_sent_day7)) THEN 'day7'::text
            WHEN ((cd.expires_at <= (now() + '3 days'::interval)) AND (NOT cd.reminder_sent_day5)) THEN 'day5'::text
            ELSE NULL::text
        END AS reminder_type,
    EXTRACT(days FROM (cd.expires_at - now())) AS days_remaining
   FROM (public.content_drafts cd
     JOIN public.user_profiles up ON ((cd.user_id = up.id)))
  WHERE ((cd.expires_at > now()) AND (((cd.expires_at <= (now() + '3 days'::interval)) AND (NOT cd.reminder_sent_day5)) OR ((cd.expires_at <= (now() + '2 days'::interval)) AND (NOT cd.reminder_sent_day7))));


--
-- Name: content_sections; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.content_sections (
    id uuid DEFAULT extensions.uuid_generate_v4() NOT NULL,
    draft_id uuid NOT NULL,
    section_type text NOT NULL,
    section_title text NOT NULL,
    content text NOT NULL,
    order_index integer DEFAULT 0,
    word_count integer,
    character_count integer,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    CONSTRAINT content_sections_section_type_check CHECK ((section_type = ANY (ARRAY['main'::text, 'tldr'::text, 'tweets'::text, 'reels'::text, 'stories'::text, 'reddit'::text, 'email_blasts'::text, 'blog_comments'::text, 'seo'::text, 'beehiiv'::text])))
);


--
-- Name: download_tokens; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.download_tokens (
    token text NOT NULL,
    file_path text NOT NULL,
    expires_at timestamp with time zone DEFAULT now()
);


--
-- Name: downloads; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.downloads (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid,
    title text NOT NULL,
    content_type text NOT NULL,
    file_name text NOT NULL,
    file_size integer,
    word_count integer,
    file_url text,
    content_preview text,
    tags text[],
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    CONSTRAINT downloads_content_type_check CHECK ((content_type = ANY (ARRAY['blog_post'::text, 'newsletter'::text, 'social_media'::text, 'email'::text, 'other'::text])))
);


--
-- Name: drafts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.drafts (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid,
    title text NOT NULL,
    content text NOT NULL,
    content_type text DEFAULT 'blog_post'::text NOT NULL,
    word_count integer DEFAULT 0,
    status text DEFAULT 'draft'::text NOT NULL,
    tags text[] DEFAULT '{}'::text[],
    metadata jsonb DEFAULT '{}'::jsonb,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    CONSTRAINT drafts_content_type_check CHECK ((content_type = ANY (ARRAY['blog_post'::text, 'newsletter'::text, 'social_media'::text, 'email'::text, 'other'::text]))),
    CONSTRAINT drafts_status_check CHECK ((status = ANY (ARRAY['draft'::text, 'published'::text, 'archived'::text])))
);


--
-- Name: email_reminders; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.email_reminders (
    id uuid DEFAULT extensions.uuid_generate_v4() NOT NULL,
    user_id uuid NOT NULL,
    draft_id uuid,
    reminder_type text NOT NULL,
    email_subject text NOT NULL,
    email_body text NOT NULL,
    sent_at timestamp with time zone DEFAULT now(),
    delivery_status text DEFAULT 'sent'::text,
    opened_at timestamp with time zone,
    clicked_at timestamp with time zone,
    CONSTRAINT email_reminders_delivery_status_check CHECK ((delivery_status = ANY (ARRAY['sent'::text, 'delivered'::text, 'bounced'::text, 'failed'::text]))),
    CONSTRAINT email_reminders_reminder_type_check CHECK ((reminder_type = ANY (ARRAY['welcome'::text, 'day5'::text, 'day7'::text, 'expired'::text])))
);


--
-- Name: generated_content; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.generated_content (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    content_id text DEFAULT (gen_random_uuid())::text NOT NULL,
    file_name text NOT NULL,
    title text NOT NULL,
    signed_url text,
    file_path text,
    content text,
    status text DEFAULT 'draft'::text,
    created_at timestamp with time zone DEFAULT now(),
    expires_at timestamp with time zone,
    audience text,
    goal text,
    sections jsonb DEFAULT '{}'::jsonb,
    user_id uuid,
    content_type text,
    topic text,
    main_content text
);


--
-- Name: generated_content_files; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.generated_content_files (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    content_id uuid NOT NULL,
    bucket text NOT NULL,
    object_path text NOT NULL,
    mime_type text,
    size_bytes bigint,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone NOT NULL
);


--
-- Name: integration_logs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.integration_logs (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    integration_id uuid,
    user_id uuid,
    log_type text NOT NULL,
    log_level text DEFAULT 'info'::text NOT NULL,
    message text NOT NULL,
    operation text,
    content_id uuid,
    content_type text,
    request_data jsonb,
    response_data jsonb,
    error_details jsonb,
    created_at timestamp with time zone DEFAULT now()
);


--
-- Name: integrations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.integrations (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid,
    integration_name text NOT NULL,
    integration_type text NOT NULL,
    provider_name text NOT NULL,
    provider_url text,
    connection_status text DEFAULT 'disconnected'::text NOT NULL,
    last_sync_at timestamp with time zone,
    last_sync_status text,
    sync_frequency text DEFAULT 'manual'::text,
    auth_method text NOT NULL,
    credentials_encrypted jsonb,
    oauth_token jsonb,
    token_expires_at timestamp with time zone,
    config_settings jsonb,
    webhook_url text,
    webhook_secret text,
    api_calls_today integer DEFAULT 0,
    api_calls_limit integer,
    rate_limit_reset_at timestamp with time zone,
    last_error text,
    error_count integer DEFAULT 0,
    last_error_at timestamp with time zone,
    content_sync_enabled boolean DEFAULT false,
    auto_publish boolean DEFAULT false,
    sync_direction text DEFAULT 'bidirectional'::text,
    description text,
    tags text[],
    metadata jsonb,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    connected_at timestamp with time zone,
    CONSTRAINT valid_auth_method CHECK ((auth_method = ANY (ARRAY['api_key'::text, 'oauth2'::text, 'username_password'::text, 'webhook'::text]))),
    CONSTRAINT valid_connection_status CHECK ((connection_status = ANY (ARRAY['disconnected'::text, 'connecting'::text, 'connected'::text, 'failed'::text, 'expired'::text]))),
    CONSTRAINT valid_integration_type CHECK ((integration_type = ANY (ARRAY['social_media'::text, 'cms'::text, 'analytics'::text, 'email'::text, 'storage'::text, 'ai_service'::text]))),
    CONSTRAINT valid_sync_direction CHECK ((sync_direction = ANY (ARRAY['inbound'::text, 'outbound'::text, 'bidirectional'::text])))
);


--
-- Name: notification_preferences; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.notification_preferences (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid,
    email_notifications boolean DEFAULT true,
    email_frequency text DEFAULT 'immediate'::text,
    in_app_notifications boolean DEFAULT true,
    push_notifications boolean DEFAULT false,
    content_notifications boolean DEFAULT true,
    billing_notifications boolean DEFAULT true,
    security_notifications boolean DEFAULT true,
    promotional_notifications boolean DEFAULT false,
    quiet_hours_enabled boolean DEFAULT false,
    quiet_hours_start time without time zone DEFAULT '22:00:00'::time without time zone,
    quiet_hours_end time without time zone DEFAULT '08:00:00'::time without time zone,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now()
);


--
-- Name: notifications; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.notifications (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid,
    title text NOT NULL,
    message text NOT NULL,
    notification_type text NOT NULL,
    delivery_method text DEFAULT 'in_app'::text NOT NULL,
    status text DEFAULT 'pending'::text NOT NULL,
    priority text DEFAULT 'normal'::text NOT NULL,
    is_read boolean DEFAULT false,
    read_at timestamp with time zone,
    is_dismissed boolean DEFAULT false,
    dismissed_at timestamp with time zone,
    content_id uuid,
    content_type text,
    action_url text,
    action_text text,
    category text,
    tags text[],
    metadata jsonb,
    created_at timestamp with time zone DEFAULT now(),
    scheduled_at timestamp with time zone,
    sent_at timestamp with time zone,
    expires_at timestamp with time zone,
    CONSTRAINT valid_category CHECK ((category = ANY (ARRAY['account'::text, 'content'::text, 'billing'::text, 'security'::text, 'updates'::text]))),
    CONSTRAINT valid_delivery_method CHECK ((delivery_method = ANY (ARRAY['in_app'::text, 'email'::text, 'push'::text, 'sms'::text]))),
    CONSTRAINT valid_notification_type CHECK ((notification_type = ANY (ARRAY['system'::text, 'content'::text, 'billing'::text, 'security'::text, 'promotion'::text]))),
    CONSTRAINT valid_priority CHECK ((priority = ANY (ARRAY['low'::text, 'normal'::text, 'high'::text, 'urgent'::text]))),
    CONSTRAINT valid_status CHECK ((status = ANY (ARRAY['pending'::text, 'sent'::text, 'delivered'::text, 'read'::text, 'failed'::text])))
);


--
-- Name: reports; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.reports (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    report_name character varying(255) NOT NULL,
    report_type character varying(100) NOT NULL,
    report_category character varying(100) NOT NULL,
    description text,
    user_id uuid,
    created_by uuid,
    report_config jsonb DEFAULT '{}'::jsonb NOT NULL,
    filters jsonb DEFAULT '{}'::jsonb,
    date_range jsonb DEFAULT '{}'::jsonb,
    export_format character varying(50) DEFAULT 'pdf'::character varying,
    is_scheduled boolean DEFAULT false,
    schedule_frequency character varying(50),
    schedule_config jsonb DEFAULT '{}'::jsonb,
    next_run_at timestamp with time zone,
    last_run_at timestamp with time zone,
    generation_status character varying(50) DEFAULT 'pending'::character varying,
    generation_started_at timestamp with time zone,
    generation_completed_at timestamp with time zone,
    generation_duration_ms integer,
    report_data jsonb DEFAULT '{}'::jsonb,
    report_summary text,
    file_path character varying(500),
    file_size_bytes bigint,
    download_count integer DEFAULT 0,
    is_public boolean DEFAULT false,
    shared_with uuid[] DEFAULT '{}'::uuid[],
    access_level character varying(50) DEFAULT 'private'::character varying,
    data_freshness_hours integer DEFAULT 24,
    last_data_update timestamp with time zone,
    data_source character varying(255),
    validation_status character varying(50) DEFAULT 'pending'::character varying,
    generation_time_ms integer,
    data_points_count integer,
    chart_count integer,
    table_count integer,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    CONSTRAINT reports_access_level_check CHECK (((access_level)::text = ANY ((ARRAY['private'::character varying, 'shared'::character varying, 'public'::character varying, 'admin'::character varying])::text[]))),
    CONSTRAINT reports_export_format_check CHECK (((export_format)::text = ANY ((ARRAY['pdf'::character varying, 'csv'::character varying, 'excel'::character varying, 'json'::character varying, 'html'::character varying])::text[]))),
    CONSTRAINT reports_generation_check CHECK ((((generation_status)::text = 'pending'::text) OR (((generation_status)::text = ANY ((ARRAY['generating'::character varying, 'completed'::character varying, 'failed'::character varying, 'cancelled'::character varying])::text[])) AND (generation_started_at IS NOT NULL)))),
    CONSTRAINT reports_generation_status_check CHECK (((generation_status)::text = ANY ((ARRAY['pending'::character varying, 'generating'::character varying, 'completed'::character varying, 'failed'::character varying, 'cancelled'::character varying])::text[]))),
    CONSTRAINT reports_report_type_check CHECK (((report_type)::text = ANY ((ARRAY['analytics'::character varying, 'usage'::character varying, 'billing'::character varying, 'content'::character varying, 'performance'::character varying, 'custom'::character varying])::text[]))),
    CONSTRAINT reports_schedule_check CHECK (((is_scheduled = false) OR ((is_scheduled = true) AND (schedule_frequency IS NOT NULL) AND (next_run_at IS NOT NULL)))),
    CONSTRAINT reports_schedule_frequency_check CHECK (((schedule_frequency)::text = ANY ((ARRAY['daily'::character varying, 'weekly'::character varying, 'monthly'::character varying, 'quarterly'::character varying, 'yearly'::character varying])::text[]))),
    CONSTRAINT reports_validation_status_check CHECK (((validation_status)::text = ANY ((ARRAY['pending'::character varying, 'validated'::character varying, 'failed'::character varying, 'outdated'::character varying])::text[])))
);


--
-- Name: sessions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sessions (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    session_token text NOT NULL,
    user_id uuid NOT NULL,
    expires timestamp with time zone NOT NULL,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now()
);


--
-- Name: system_config; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.system_config (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    config_key character varying(255) NOT NULL,
    config_name character varying(255) NOT NULL,
    config_description text,
    config_category character varying(100) NOT NULL,
    config_value text,
    config_value_json jsonb DEFAULT '{}'::jsonb,
    config_value_type character varying(50) NOT NULL,
    is_active boolean DEFAULT true,
    is_encrypted boolean DEFAULT false,
    is_sensitive boolean DEFAULT false,
    requires_restart boolean DEFAULT false,
    environment character varying(50) DEFAULT 'production'::character varying,
    deployment_region character varying(100),
    service_name character varying(100) DEFAULT 'autowriter'::character varying,
    access_level character varying(50) DEFAULT 'admin'::character varying,
    allowed_roles text[] DEFAULT ARRAY['admin'::text],
    requires_authentication boolean DEFAULT true,
    validation_regex character varying(500),
    min_value numeric,
    max_value numeric,
    allowed_values text[],
    default_value text,
    created_by uuid,
    updated_by uuid,
    change_reason text,
    change_ticket character varying(100),
    version integer DEFAULT 1,
    previous_value text,
    previous_value_json jsonb,
    rollback_available boolean DEFAULT false,
    is_scheduled boolean DEFAULT false,
    schedule_type character varying(50),
    schedule_config jsonb DEFAULT '{}'::jsonb,
    next_update_at timestamp with time zone,
    depends_on_config text[],
    affects_services text[],
    config_group character varying(100),
    priority integer DEFAULT 5,
    health_check_enabled boolean DEFAULT false,
    health_check_interval_minutes integer DEFAULT 60,
    last_health_check timestamp with time zone,
    health_status character varying(50) DEFAULT 'unknown'::character varying,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    CONSTRAINT system_config_access_v2_check CHECK (((access_level)::text = ANY ((ARRAY['public'::character varying, 'user'::character varying, 'moderator'::character varying, 'admin'::character varying, 'system'::character varying])::text[]))),
    CONSTRAINT system_config_category_v2_check CHECK (((config_category)::text = ANY ((ARRAY['feature_flags'::character varying, 'system_settings'::character varying, 'environment_config'::character varying, 'security_policies'::character varying, 'performance_tuning'::character varying, 'integration_config'::character varying, 'billing_config'::character varying, 'user_experience'::character varying, 'monitoring_config'::character varying, 'backup_config'::character varying, 'notification_config'::character varying, 'custom'::character varying])::text[]))),
    CONSTRAINT system_config_env_v2_check CHECK (((environment)::text = ANY ((ARRAY['development'::character varying, 'staging'::character varying, 'production'::character varying, 'all'::character varying])::text[]))),
    CONSTRAINT system_config_health_v2_check CHECK (((health_status)::text = ANY ((ARRAY['healthy'::character varying, 'warning'::character varying, 'error'::character varying, 'unknown'::character varying])::text[]))),
    CONSTRAINT system_config_priority_v2_check CHECK (((priority >= 1) AND (priority <= 10))),
    CONSTRAINT system_config_schedule_v2_check CHECK (((schedule_type)::text = ANY ((ARRAY['cron'::character varying, 'interval'::character varying, 'event_based'::character varying])::text[]))),
    CONSTRAINT system_config_value_v2_check CHECK (((config_value_type)::text = ANY ((ARRAY['string'::character varying, 'integer'::character varying, 'boolean'::character varying, 'decimal'::character varying, 'json'::character varying, 'array'::character varying, 'timestamp'::character varying, 'file_path'::character varying])::text[])))
);


--
-- Name: templates_categories; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.templates_categories (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    template_name text NOT NULL,
    template_description text,
    template_content text,
    template_type text NOT NULL,
    category text NOT NULL,
    subcategory text,
    tags text[],
    access_level text DEFAULT 'public'::text NOT NULL,
    plan_requirement text,
    usage_count integer DEFAULT 0,
    success_rate numeric(3,2) DEFAULT 0.00,
    average_rating numeric(2,1) DEFAULT 0.0,
    created_by uuid,
    is_official boolean DEFAULT false,
    estimated_words integer,
    estimated_tokens integer,
    content_structure jsonb,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    CONSTRAINT valid_access_level CHECK ((access_level = ANY (ARRAY['public'::text, 'premium'::text, 'admin_only'::text]))),
    CONSTRAINT valid_plan_requirement CHECK ((plan_requirement = ANY (ARRAY['Launch'::text, 'Grow'::text, 'Dominate'::text]))),
    CONSTRAINT valid_rating CHECK (((average_rating >= 0.0) AND (average_rating <= 5.0)))
);


--
-- Name: template_performance; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.template_performance AS
 SELECT tc.template_name,
    tc.template_type,
    tc.category,
    tc.usage_count,
    tc.success_rate,
    tc.average_rating,
    count(a.id) AS analytics_count
   FROM (public.templates_categories tc
     LEFT JOIN public.analytics a ON (((tc.id)::text = a.content_type)))
  GROUP BY tc.id, tc.template_name, tc.template_type, tc.category, tc.usage_count, tc.success_rate, tc.average_rating;


--
-- Name: token_usage; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.token_usage (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id text NOT NULL,
    content_id uuid,
    tokens_used integer NOT NULL,
    operation_type text DEFAULT 'content_generation'::text NOT NULL,
    content_type text,
    content_title text,
    prompt_tokens integer DEFAULT 0,
    completion_tokens integer DEFAULT 0,
    created_at timestamp with time zone DEFAULT now()
);


--
-- Name: user_drafts_summary; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.user_drafts_summary AS
 SELECT id,
    user_id,
    title,
    content_type,
    topic,
    created_at,
    updated_at,
    expires_at,
    is_edited,
    version,
    word_count,
    ( SELECT count(*) AS count
           FROM public.content_sections cs
          WHERE ((cs.draft_id = cd.id) AND (cs.section_type = 'tweets'::text))) AS tweets_count,
    ( SELECT count(*) AS count
           FROM public.content_sections cs
          WHERE ((cs.draft_id = cd.id) AND (cs.section_type = 'reels'::text))) AS reels_count,
    ( SELECT count(*) AS count
           FROM public.content_sections cs
          WHERE ((cs.draft_id = cd.id) AND (cs.section_type = 'stories'::text))) AS stories_count,
    EXTRACT(days FROM (expires_at - now())) AS days_until_expiration,
        CASE
            WHEN (expires_at < now()) THEN 'expired'::text
            WHEN (expires_at < (now() + '2 days'::interval)) THEN 'expiring_soon'::text
            ELSE 'active'::text
        END AS status
   FROM public.content_drafts cd
  WHERE (expires_at > now())
  ORDER BY created_at DESC;


--
-- Name: user_tokens; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_tokens (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id text NOT NULL,
    total_tokens integer DEFAULT 12000,
    used_tokens integer DEFAULT 0,
    subscription_type text DEFAULT 'launch'::text,
    monthly_limit integer DEFAULT 12000,
    monthly_used integer DEFAULT 0,
    monthly_reset_date date DEFAULT (CURRENT_DATE + '1 mon'::interval),
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now()
);


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    email text NOT NULL,
    name text,
    username text,
    avatar_id text DEFAULT 'abstract-1'::text,
    bio text,
    company text,
    website text,
    location text,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now()
);


--
-- Name: verification_tokens; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.verification_tokens (
    identifier text NOT NULL,
    token text NOT NULL,
    expires timestamp with time zone NOT NULL,
    created_at timestamp with time zone DEFAULT now()
);


--
-- Name: messages; Type: TABLE; Schema: realtime; Owner: -
--

CREATE TABLE realtime.messages (
    topic text NOT NULL,
    extension text NOT NULL,
    payload jsonb,
    event text,
    private boolean DEFAULT false,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    inserted_at timestamp without time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL
)
PARTITION BY RANGE (inserted_at);


--
-- Name: schema_migrations; Type: TABLE; Schema: realtime; Owner: -
--

CREATE TABLE realtime.schema_migrations (
    version bigint NOT NULL,
    inserted_at timestamp(0) without time zone
);


--
-- Name: subscription; Type: TABLE; Schema: realtime; Owner: -
--

CREATE TABLE realtime.subscription (
    id bigint NOT NULL,
    subscription_id uuid NOT NULL,
    entity regclass NOT NULL,
    filters realtime.user_defined_filter[] DEFAULT '{}'::realtime.user_defined_filter[] NOT NULL,
    claims jsonb NOT NULL,
    claims_role regrole GENERATED ALWAYS AS (realtime.to_regrole((claims ->> 'role'::text))) STORED NOT NULL,
    created_at timestamp without time zone DEFAULT timezone('utc'::text, now()) NOT NULL
);


--
-- Name: subscription_id_seq; Type: SEQUENCE; Schema: realtime; Owner: -
--

ALTER TABLE realtime.subscription ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME realtime.subscription_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: buckets; Type: TABLE; Schema: storage; Owner: -
--

CREATE TABLE storage.buckets (
    id text NOT NULL,
    name text NOT NULL,
    owner uuid,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    public boolean DEFAULT false,
    avif_autodetection boolean DEFAULT false,
    file_size_limit bigint,
    allowed_mime_types text[],
    owner_id text,
    type storage.buckettype DEFAULT 'STANDARD'::storage.buckettype NOT NULL
);


--
-- Name: COLUMN buckets.owner; Type: COMMENT; Schema: storage; Owner: -
--

COMMENT ON COLUMN storage.buckets.owner IS 'Field is deprecated, use owner_id instead';


--
-- Name: buckets_analytics; Type: TABLE; Schema: storage; Owner: -
--

CREATE TABLE storage.buckets_analytics (
    id text NOT NULL,
    type storage.buckettype DEFAULT 'ANALYTICS'::storage.buckettype NOT NULL,
    format text DEFAULT 'ICEBERG'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: migrations; Type: TABLE; Schema: storage; Owner: -
--

CREATE TABLE storage.migrations (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    hash character varying(40) NOT NULL,
    executed_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: objects; Type: TABLE; Schema: storage; Owner: -
--

CREATE TABLE storage.objects (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    bucket_id text,
    name text,
    owner uuid,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    last_accessed_at timestamp with time zone DEFAULT now(),
    metadata jsonb,
    path_tokens text[] GENERATED ALWAYS AS (string_to_array(name, '/'::text)) STORED,
    version text,
    owner_id text,
    user_metadata jsonb,
    level integer
);


--
-- Name: COLUMN objects.owner; Type: COMMENT; Schema: storage; Owner: -
--

COMMENT ON COLUMN storage.objects.owner IS 'Field is deprecated, use owner_id instead';


--
-- Name: prefixes; Type: TABLE; Schema: storage; Owner: -
--

CREATE TABLE storage.prefixes (
    bucket_id text NOT NULL,
    name text NOT NULL COLLATE pg_catalog."C",
    level integer GENERATED ALWAYS AS (storage.get_level(name)) STORED NOT NULL,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now()
);


--
-- Name: s3_multipart_uploads; Type: TABLE; Schema: storage; Owner: -
--

CREATE TABLE storage.s3_multipart_uploads (
    id text NOT NULL,
    in_progress_size bigint DEFAULT 0 NOT NULL,
    upload_signature text NOT NULL,
    bucket_id text NOT NULL,
    key text NOT NULL COLLATE pg_catalog."C",
    version text NOT NULL,
    owner_id text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    user_metadata jsonb
);


--
-- Name: s3_multipart_uploads_parts; Type: TABLE; Schema: storage; Owner: -
--

CREATE TABLE storage.s3_multipart_uploads_parts (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    upload_id text NOT NULL,
    size bigint DEFAULT 0 NOT NULL,
    part_number integer NOT NULL,
    bucket_id text NOT NULL,
    key text NOT NULL COLLATE pg_catalog."C",
    etag text NOT NULL,
    owner_id text,
    version text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: schema_migrations; Type: TABLE; Schema: supabase_migrations; Owner: -
--

CREATE TABLE supabase_migrations.schema_migrations (
    version text NOT NULL,
    statements text[],
    name text
);


--
-- Name: seed_files; Type: TABLE; Schema: supabase_migrations; Owner: -
--

CREATE TABLE supabase_migrations.seed_files (
    path text NOT NULL,
    hash text NOT NULL
);


--
-- Name: refresh_tokens id; Type: DEFAULT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.refresh_tokens ALTER COLUMN id SET DEFAULT nextval('auth.refresh_tokens_id_seq'::regclass);


--
-- Name: mfa_amr_claims amr_id_pk; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT amr_id_pk PRIMARY KEY (id);


--
-- Name: audit_log_entries audit_log_entries_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.audit_log_entries
    ADD CONSTRAINT audit_log_entries_pkey PRIMARY KEY (id);


--
-- Name: flow_state flow_state_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.flow_state
    ADD CONSTRAINT flow_state_pkey PRIMARY KEY (id);


--
-- Name: identities identities_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_pkey PRIMARY KEY (id);


--
-- Name: identities identities_provider_id_provider_unique; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_provider_id_provider_unique UNIQUE (provider_id, provider);


--
-- Name: instances instances_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.instances
    ADD CONSTRAINT instances_pkey PRIMARY KEY (id);


--
-- Name: mfa_amr_claims mfa_amr_claims_session_id_authentication_method_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT mfa_amr_claims_session_id_authentication_method_pkey UNIQUE (session_id, authentication_method);


--
-- Name: mfa_challenges mfa_challenges_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_challenges
    ADD CONSTRAINT mfa_challenges_pkey PRIMARY KEY (id);


--
-- Name: mfa_factors mfa_factors_last_challenged_at_key; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_last_challenged_at_key UNIQUE (last_challenged_at);


--
-- Name: mfa_factors mfa_factors_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_pkey PRIMARY KEY (id);


--
-- Name: oauth_clients oauth_clients_client_id_key; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.oauth_clients
    ADD CONSTRAINT oauth_clients_client_id_key UNIQUE (client_id);


--
-- Name: oauth_clients oauth_clients_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.oauth_clients
    ADD CONSTRAINT oauth_clients_pkey PRIMARY KEY (id);


--
-- Name: one_time_tokens one_time_tokens_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.one_time_tokens
    ADD CONSTRAINT one_time_tokens_pkey PRIMARY KEY (id);


--
-- Name: refresh_tokens refresh_tokens_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_pkey PRIMARY KEY (id);


--
-- Name: refresh_tokens refresh_tokens_token_unique; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_token_unique UNIQUE (token);


--
-- Name: saml_providers saml_providers_entity_id_key; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_entity_id_key UNIQUE (entity_id);


--
-- Name: saml_providers saml_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_pkey PRIMARY KEY (id);


--
-- Name: saml_relay_states saml_relay_states_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_pkey PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: sso_domains sso_domains_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.sso_domains
    ADD CONSTRAINT sso_domains_pkey PRIMARY KEY (id);


--
-- Name: sso_providers sso_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.sso_providers
    ADD CONSTRAINT sso_providers_pkey PRIMARY KEY (id);


--
-- Name: users users_phone_key; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.users
    ADD CONSTRAINT users_phone_key UNIQUE (phone);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: accounts accounts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.accounts
    ADD CONSTRAINT accounts_pkey PRIMARY KEY (id);


--
-- Name: accounts accounts_provider_provider_account_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.accounts
    ADD CONSTRAINT accounts_provider_provider_account_id_key UNIQUE (provider, provider_account_id);


--
-- Name: analytics analytics_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.analytics
    ADD CONSTRAINT analytics_pkey PRIMARY KEY (id);


--
-- Name: api_keys api_keys_api_key_hash_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.api_keys
    ADD CONSTRAINT api_keys_api_key_hash_key UNIQUE (api_key_hash);


--
-- Name: api_keys api_keys_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.api_keys
    ADD CONSTRAINT api_keys_pkey PRIMARY KEY (id);


--
-- Name: audit_logs audit_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.audit_logs
    ADD CONSTRAINT audit_logs_pkey PRIMARY KEY (id);


--
-- Name: autowriter_usage autowriter_usage_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.autowriter_usage
    ADD CONSTRAINT autowriter_usage_pkey PRIMARY KEY (id);


--
-- Name: billing_periods billing_periods_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.billing_periods
    ADD CONSTRAINT billing_periods_pkey PRIMARY KEY (id);


--
-- Name: content_downloads content_downloads_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.content_downloads
    ADD CONSTRAINT content_downloads_pkey PRIMARY KEY (id);


--
-- Name: content_drafts content_drafts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.content_drafts
    ADD CONSTRAINT content_drafts_pkey PRIMARY KEY (id);


--
-- Name: content_history content_history_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.content_history
    ADD CONSTRAINT content_history_pkey PRIMARY KEY (id);


--
-- Name: content_sections content_sections_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.content_sections
    ADD CONSTRAINT content_sections_pkey PRIMARY KEY (id);


--
-- Name: download_tokens download_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.download_tokens
    ADD CONSTRAINT download_tokens_pkey PRIMARY KEY (token);


--
-- Name: downloads downloads_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.downloads
    ADD CONSTRAINT downloads_pkey PRIMARY KEY (id);


--
-- Name: drafts drafts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.drafts
    ADD CONSTRAINT drafts_pkey PRIMARY KEY (id);


--
-- Name: email_reminders email_reminders_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.email_reminders
    ADD CONSTRAINT email_reminders_pkey PRIMARY KEY (id);


--
-- Name: generated_content generated_content_content_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.generated_content
    ADD CONSTRAINT generated_content_content_id_key UNIQUE (content_id);


--
-- Name: generated_content_files generated_content_files_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.generated_content_files
    ADD CONSTRAINT generated_content_files_pkey PRIMARY KEY (id);


--
-- Name: generated_content generated_content_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.generated_content
    ADD CONSTRAINT generated_content_pkey PRIMARY KEY (id);


--
-- Name: integration_logs integration_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.integration_logs
    ADD CONSTRAINT integration_logs_pkey PRIMARY KEY (id);


--
-- Name: integrations integrations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.integrations
    ADD CONSTRAINT integrations_pkey PRIMARY KEY (id);


--
-- Name: notification_preferences notification_preferences_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification_preferences
    ADD CONSTRAINT notification_preferences_pkey PRIMARY KEY (id);


--
-- Name: notification_preferences notification_preferences_user_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification_preferences
    ADD CONSTRAINT notification_preferences_user_id_key UNIQUE (user_id);


--
-- Name: notifications notifications_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_pkey PRIMARY KEY (id);


--
-- Name: reports reports_name_user_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reports
    ADD CONSTRAINT reports_name_user_unique UNIQUE (report_name, user_id);


--
-- Name: reports reports_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reports
    ADD CONSTRAINT reports_pkey PRIMARY KEY (id);


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: sessions sessions_session_token_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_session_token_key UNIQUE (session_token);


--
-- Name: system_config system_config_config_key_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.system_config
    ADD CONSTRAINT system_config_config_key_key UNIQUE (config_key);


--
-- Name: system_config system_config_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.system_config
    ADD CONSTRAINT system_config_pkey PRIMARY KEY (id);


--
-- Name: templates_categories templates_categories_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.templates_categories
    ADD CONSTRAINT templates_categories_pkey PRIMARY KEY (id);


--
-- Name: token_usage token_usage_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.token_usage
    ADD CONSTRAINT token_usage_pkey PRIMARY KEY (id);


--
-- Name: user_profiles user_profiles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_profiles
    ADD CONSTRAINT user_profiles_pkey PRIMARY KEY (id);


--
-- Name: user_profiles user_profiles_stripe_customer_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_profiles
    ADD CONSTRAINT user_profiles_stripe_customer_id_key UNIQUE (stripe_customer_id);


--
-- Name: user_tokens user_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_tokens
    ADD CONSTRAINT user_tokens_pkey PRIMARY KEY (id);


--
-- Name: user_tokens user_tokens_user_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_tokens
    ADD CONSTRAINT user_tokens_user_id_key UNIQUE (user_id);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: verification_tokens verification_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.verification_tokens
    ADD CONSTRAINT verification_tokens_pkey PRIMARY KEY (identifier, token);


--
-- Name: verification_tokens verification_tokens_token_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.verification_tokens
    ADD CONSTRAINT verification_tokens_token_key UNIQUE (token);


--
-- Name: messages messages_pkey; Type: CONSTRAINT; Schema: realtime; Owner: -
--

ALTER TABLE ONLY realtime.messages
    ADD CONSTRAINT messages_pkey PRIMARY KEY (id, inserted_at);


--
-- Name: subscription pk_subscription; Type: CONSTRAINT; Schema: realtime; Owner: -
--

ALTER TABLE ONLY realtime.subscription
    ADD CONSTRAINT pk_subscription PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: realtime; Owner: -
--

ALTER TABLE ONLY realtime.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: buckets_analytics buckets_analytics_pkey; Type: CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.buckets_analytics
    ADD CONSTRAINT buckets_analytics_pkey PRIMARY KEY (id);


--
-- Name: buckets buckets_pkey; Type: CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.buckets
    ADD CONSTRAINT buckets_pkey PRIMARY KEY (id);


--
-- Name: migrations migrations_name_key; Type: CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.migrations
    ADD CONSTRAINT migrations_name_key UNIQUE (name);


--
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- Name: objects objects_pkey; Type: CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.objects
    ADD CONSTRAINT objects_pkey PRIMARY KEY (id);


--
-- Name: prefixes prefixes_pkey; Type: CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.prefixes
    ADD CONSTRAINT prefixes_pkey PRIMARY KEY (bucket_id, level, name);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_pkey; Type: CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_pkey PRIMARY KEY (id);


--
-- Name: s3_multipart_uploads s3_multipart_uploads_pkey; Type: CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.s3_multipart_uploads
    ADD CONSTRAINT s3_multipart_uploads_pkey PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: supabase_migrations; Owner: -
--

ALTER TABLE ONLY supabase_migrations.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: seed_files seed_files_pkey; Type: CONSTRAINT; Schema: supabase_migrations; Owner: -
--

ALTER TABLE ONLY supabase_migrations.seed_files
    ADD CONSTRAINT seed_files_pkey PRIMARY KEY (path);


--
-- Name: audit_logs_instance_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX audit_logs_instance_id_idx ON auth.audit_log_entries USING btree (instance_id);


--
-- Name: confirmation_token_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX confirmation_token_idx ON auth.users USING btree (confirmation_token) WHERE ((confirmation_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: email_change_token_current_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX email_change_token_current_idx ON auth.users USING btree (email_change_token_current) WHERE ((email_change_token_current)::text !~ '^[0-9 ]*$'::text);


--
-- Name: email_change_token_new_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX email_change_token_new_idx ON auth.users USING btree (email_change_token_new) WHERE ((email_change_token_new)::text !~ '^[0-9 ]*$'::text);


--
-- Name: factor_id_created_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX factor_id_created_at_idx ON auth.mfa_factors USING btree (user_id, created_at);


--
-- Name: flow_state_created_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX flow_state_created_at_idx ON auth.flow_state USING btree (created_at DESC);


--
-- Name: identities_email_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX identities_email_idx ON auth.identities USING btree (email text_pattern_ops);


--
-- Name: INDEX identities_email_idx; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON INDEX auth.identities_email_idx IS 'Auth: Ensures indexed queries on the email column';


--
-- Name: identities_user_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX identities_user_id_idx ON auth.identities USING btree (user_id);


--
-- Name: idx_auth_code; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX idx_auth_code ON auth.flow_state USING btree (auth_code);


--
-- Name: idx_user_id_auth_method; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX idx_user_id_auth_method ON auth.flow_state USING btree (user_id, authentication_method);


--
-- Name: mfa_challenge_created_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX mfa_challenge_created_at_idx ON auth.mfa_challenges USING btree (created_at DESC);


--
-- Name: mfa_factors_user_friendly_name_unique; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX mfa_factors_user_friendly_name_unique ON auth.mfa_factors USING btree (friendly_name, user_id) WHERE (TRIM(BOTH FROM friendly_name) <> ''::text);


--
-- Name: mfa_factors_user_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX mfa_factors_user_id_idx ON auth.mfa_factors USING btree (user_id);


--
-- Name: oauth_clients_client_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX oauth_clients_client_id_idx ON auth.oauth_clients USING btree (client_id);


--
-- Name: oauth_clients_deleted_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX oauth_clients_deleted_at_idx ON auth.oauth_clients USING btree (deleted_at);


--
-- Name: one_time_tokens_relates_to_hash_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX one_time_tokens_relates_to_hash_idx ON auth.one_time_tokens USING hash (relates_to);


--
-- Name: one_time_tokens_token_hash_hash_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX one_time_tokens_token_hash_hash_idx ON auth.one_time_tokens USING hash (token_hash);


--
-- Name: one_time_tokens_user_id_token_type_key; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX one_time_tokens_user_id_token_type_key ON auth.one_time_tokens USING btree (user_id, token_type);


--
-- Name: reauthentication_token_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX reauthentication_token_idx ON auth.users USING btree (reauthentication_token) WHERE ((reauthentication_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: recovery_token_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX recovery_token_idx ON auth.users USING btree (recovery_token) WHERE ((recovery_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: refresh_tokens_instance_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX refresh_tokens_instance_id_idx ON auth.refresh_tokens USING btree (instance_id);


--
-- Name: refresh_tokens_instance_id_user_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX refresh_tokens_instance_id_user_id_idx ON auth.refresh_tokens USING btree (instance_id, user_id);


--
-- Name: refresh_tokens_parent_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX refresh_tokens_parent_idx ON auth.refresh_tokens USING btree (parent);


--
-- Name: refresh_tokens_session_id_revoked_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX refresh_tokens_session_id_revoked_idx ON auth.refresh_tokens USING btree (session_id, revoked);


--
-- Name: refresh_tokens_updated_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX refresh_tokens_updated_at_idx ON auth.refresh_tokens USING btree (updated_at DESC);


--
-- Name: saml_providers_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX saml_providers_sso_provider_id_idx ON auth.saml_providers USING btree (sso_provider_id);


--
-- Name: saml_relay_states_created_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX saml_relay_states_created_at_idx ON auth.saml_relay_states USING btree (created_at DESC);


--
-- Name: saml_relay_states_for_email_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX saml_relay_states_for_email_idx ON auth.saml_relay_states USING btree (for_email);


--
-- Name: saml_relay_states_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX saml_relay_states_sso_provider_id_idx ON auth.saml_relay_states USING btree (sso_provider_id);


--
-- Name: sessions_not_after_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX sessions_not_after_idx ON auth.sessions USING btree (not_after DESC);


--
-- Name: sessions_user_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX sessions_user_id_idx ON auth.sessions USING btree (user_id);


--
-- Name: sso_domains_domain_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX sso_domains_domain_idx ON auth.sso_domains USING btree (lower(domain));


--
-- Name: sso_domains_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX sso_domains_sso_provider_id_idx ON auth.sso_domains USING btree (sso_provider_id);


--
-- Name: sso_providers_resource_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX sso_providers_resource_id_idx ON auth.sso_providers USING btree (lower(resource_id));


--
-- Name: sso_providers_resource_id_pattern_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX sso_providers_resource_id_pattern_idx ON auth.sso_providers USING btree (resource_id text_pattern_ops);


--
-- Name: unique_phone_factor_per_user; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX unique_phone_factor_per_user ON auth.mfa_factors USING btree (user_id, phone);


--
-- Name: user_id_created_at_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX user_id_created_at_idx ON auth.sessions USING btree (user_id, created_at);


--
-- Name: users_email_partial_key; Type: INDEX; Schema: auth; Owner: -
--

CREATE UNIQUE INDEX users_email_partial_key ON auth.users USING btree (email) WHERE (is_sso_user = false);


--
-- Name: INDEX users_email_partial_key; Type: COMMENT; Schema: auth; Owner: -
--

COMMENT ON INDEX auth.users_email_partial_key IS 'Auth: A partial unique index that applies only when is_sso_user is false';


--
-- Name: users_instance_id_email_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX users_instance_id_email_idx ON auth.users USING btree (instance_id, lower((email)::text));


--
-- Name: users_instance_id_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX users_instance_id_idx ON auth.users USING btree (instance_id);


--
-- Name: users_is_anonymous_idx; Type: INDEX; Schema: auth; Owner: -
--

CREATE INDEX users_is_anonymous_idx ON auth.users USING btree (is_anonymous);


--
-- Name: accounts_user_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX accounts_user_id_idx ON public.accounts USING btree (user_id);


--
-- Name: gcf_by_content; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX gcf_by_content ON public.generated_content_files USING btree (content_id);


--
-- Name: idx_analytics_content_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_analytics_content_id ON public.analytics USING btree (content_id);


--
-- Name: idx_analytics_content_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_analytics_content_type ON public.analytics USING btree (content_type);


--
-- Name: idx_analytics_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_analytics_created_at ON public.analytics USING btree (created_at);


--
-- Name: idx_analytics_page_visited; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_analytics_page_visited ON public.analytics USING btree (page_visited);


--
-- Name: idx_analytics_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_analytics_user_id ON public.analytics USING btree (user_id);


--
-- Name: idx_api_keys_access_level; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_keys_access_level ON public.api_keys USING btree (access_level);


--
-- Name: idx_api_keys_active; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_keys_active ON public.api_keys USING btree (is_active);


--
-- Name: idx_api_keys_allowed_ips; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_keys_allowed_ips ON public.api_keys USING gin (allowed_ips);


--
-- Name: idx_api_keys_category_active; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_keys_category_active ON public.api_keys USING btree (key_category, is_active, access_level);


--
-- Name: idx_api_keys_compliance_search; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_keys_compliance_search ON public.api_keys USING gin (compliance_tags);


--
-- Name: idx_api_keys_created_by; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_keys_created_by ON public.api_keys USING btree (created_by);


--
-- Name: idx_api_keys_description_search; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_keys_description_search ON public.api_keys USING gin (to_tsvector('english'::regconfig, key_description));


--
-- Name: idx_api_keys_expiration; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_keys_expiration ON public.api_keys USING btree (expires_at);


--
-- Name: idx_api_keys_hash; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_keys_hash ON public.api_keys USING btree (api_key_hash);


--
-- Name: idx_api_keys_health; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_keys_health ON public.api_keys USING btree (health_status, last_health_check);


--
-- Name: idx_api_keys_key_category; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_keys_key_category ON public.api_keys USING btree (key_category);


--
-- Name: idx_api_keys_key_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_keys_key_type ON public.api_keys USING btree (key_type);


--
-- Name: idx_api_keys_last_request; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_keys_last_request ON public.api_keys USING btree (last_request_at);


--
-- Name: idx_api_keys_name_search; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_keys_name_search ON public.api_keys USING gin (to_tsvector('english'::regconfig, (key_name)::text));


--
-- Name: idx_api_keys_permissions_search; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_keys_permissions_search ON public.api_keys USING gin (permissions);


--
-- Name: idx_api_keys_prefix; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_keys_prefix ON public.api_keys USING btree (api_key_prefix);


--
-- Name: idx_api_keys_quota; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_keys_quota ON public.api_keys USING btree (quota_monthly_requests, quota_monthly_tokens);


--
-- Name: idx_api_keys_rate_limit; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_keys_rate_limit ON public.api_keys USING btree (rate_limit_per_minute, rate_limit_per_hour, rate_limit_per_day);


--
-- Name: idx_api_keys_usage; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_keys_usage ON public.api_keys USING btree (total_requests, total_tokens_used);


--
-- Name: idx_api_keys_usage_monitoring; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_keys_usage_monitoring ON public.api_keys USING btree (requests_this_month, tokens_used_this_month, quota_monthly_requests);


--
-- Name: idx_api_keys_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_keys_user_id ON public.api_keys USING btree (user_id);


--
-- Name: idx_api_keys_user_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_keys_user_type ON public.api_keys USING btree (user_id, key_type, is_active);


--
-- Name: idx_audit_logs_category_severity_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_logs_category_severity_time ON public.audit_logs USING btree (event_category, event_severity, created_at);


--
-- Name: idx_audit_logs_compliance_tags; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_logs_compliance_tags ON public.audit_logs USING gin (compliance_tags);


--
-- Name: idx_audit_logs_correlation_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_logs_correlation_id ON public.audit_logs USING btree (correlation_id);


--
-- Name: idx_audit_logs_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_logs_created_at ON public.audit_logs USING btree (created_at);


--
-- Name: idx_audit_logs_description_search; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_logs_description_search ON public.audit_logs USING gin (to_tsvector('english'::regconfig, event_description));


--
-- Name: idx_audit_logs_details_search; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_logs_details_search ON public.audit_logs USING gin (event_details);


--
-- Name: idx_audit_logs_event_category; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_logs_event_category ON public.audit_logs USING btree (event_category);


--
-- Name: idx_audit_logs_event_severity; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_logs_event_severity ON public.audit_logs USING btree (event_severity);


--
-- Name: idx_audit_logs_event_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_logs_event_type ON public.audit_logs USING btree (event_type);


--
-- Name: idx_audit_logs_execution_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_logs_execution_time ON public.audit_logs USING btree (execution_time_ms);


--
-- Name: idx_audit_logs_is_sensitive; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_logs_is_sensitive ON public.audit_logs USING btree (is_sensitive);


--
-- Name: idx_audit_logs_memory_usage; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_logs_memory_usage ON public.audit_logs USING btree (memory_usage_mb);


--
-- Name: idx_audit_logs_new_values_search; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_logs_new_values_search ON public.audit_logs USING gin (new_values);


--
-- Name: idx_audit_logs_old_values_search; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_logs_old_values_search ON public.audit_logs USING gin (old_values);


--
-- Name: idx_audit_logs_parent_event; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_logs_parent_event ON public.audit_logs USING btree (parent_event_id);


--
-- Name: idx_audit_logs_processing_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_logs_processing_status ON public.audit_logs USING btree (processing_status);


--
-- Name: idx_audit_logs_resource_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_logs_resource_name ON public.audit_logs USING btree (affected_resource_name);


--
-- Name: idx_audit_logs_resource_type_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_logs_resource_type_id ON public.audit_logs USING btree (affected_resource_type, affected_resource_id);


--
-- Name: idx_audit_logs_resource_type_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_logs_resource_type_time ON public.audit_logs USING btree (affected_resource_type, created_at);


--
-- Name: idx_audit_logs_security_level; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_logs_security_level ON public.audit_logs USING btree (security_level);


--
-- Name: idx_audit_logs_security_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_logs_security_time ON public.audit_logs USING btree (security_level, created_at);


--
-- Name: idx_audit_logs_session_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_logs_session_id ON public.audit_logs USING btree (session_id);


--
-- Name: idx_audit_logs_transaction_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_logs_transaction_id ON public.audit_logs USING btree (transaction_id);


--
-- Name: idx_audit_logs_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_logs_user_id ON public.audit_logs USING btree (user_id);


--
-- Name: idx_audit_logs_user_type_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_logs_user_type_time ON public.audit_logs USING btree (user_id, event_type, created_at);


--
-- Name: idx_autowriter_usage_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_autowriter_usage_created_at ON public.autowriter_usage USING btree (created_at);


--
-- Name: idx_autowriter_usage_plan_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_autowriter_usage_plan_name ON public.autowriter_usage USING btree (plan_name);


--
-- Name: idx_autowriter_usage_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_autowriter_usage_user_id ON public.autowriter_usage USING btree (user_id);


--
-- Name: idx_billing_periods_payment_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_billing_periods_payment_status ON public.billing_periods USING btree (payment_status);


--
-- Name: idx_billing_periods_period_end; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_billing_periods_period_end ON public.billing_periods USING btree (period_end);


--
-- Name: idx_billing_periods_period_start; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_billing_periods_period_start ON public.billing_periods USING btree (period_start);


--
-- Name: idx_billing_periods_plan_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_billing_periods_plan_name ON public.billing_periods USING btree (plan_name);


--
-- Name: idx_billing_periods_stripe_subscription_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_billing_periods_stripe_subscription_id ON public.billing_periods USING btree (stripe_subscription_id);


--
-- Name: idx_billing_periods_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_billing_periods_user_id ON public.billing_periods USING btree (user_id);


--
-- Name: idx_content_drafts_content_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_content_drafts_content_type ON public.content_drafts USING btree (content_type);


--
-- Name: idx_content_drafts_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_content_drafts_created_at ON public.content_drafts USING btree (created_at DESC);


--
-- Name: idx_content_drafts_expires_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_content_drafts_expires_at ON public.content_drafts USING btree (expires_at);


--
-- Name: idx_content_drafts_search; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_content_drafts_search ON public.content_drafts USING gin (search_vector);


--
-- Name: idx_content_drafts_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_content_drafts_user_id ON public.content_drafts USING btree (user_id);


--
-- Name: idx_content_history_content_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_content_history_content_type ON public.content_history USING btree (content_type);


--
-- Name: idx_content_history_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_content_history_created_at ON public.content_history USING btree (created_at);


--
-- Name: idx_content_history_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_content_history_status ON public.content_history USING btree (status);


--
-- Name: idx_content_history_tokens_used; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_content_history_tokens_used ON public.content_history USING btree (tokens_used);


--
-- Name: idx_content_history_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_content_history_user_id ON public.content_history USING btree (user_id);


--
-- Name: idx_content_sections_draft_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_content_sections_draft_id ON public.content_sections USING btree (draft_id);


--
-- Name: idx_content_sections_order; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_content_sections_order ON public.content_sections USING btree (draft_id, order_index);


--
-- Name: idx_content_sections_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_content_sections_type ON public.content_sections USING btree (section_type);


--
-- Name: idx_downloads_content_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_downloads_content_type ON public.downloads USING btree (content_type);


--
-- Name: idx_downloads_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_downloads_created_at ON public.downloads USING btree (created_at);


--
-- Name: idx_downloads_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_downloads_user_id ON public.downloads USING btree (user_id);


--
-- Name: idx_drafts_content_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_drafts_content_type ON public.drafts USING btree (content_type);


--
-- Name: idx_drafts_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_drafts_created_at ON public.drafts USING btree (created_at);


--
-- Name: idx_drafts_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_drafts_status ON public.drafts USING btree (status);


--
-- Name: idx_drafts_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_drafts_user_id ON public.drafts USING btree (user_id);


--
-- Name: idx_email_reminders_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_email_reminders_type ON public.email_reminders USING btree (reminder_type);


--
-- Name: idx_email_reminders_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_email_reminders_user_id ON public.email_reminders USING btree (user_id);


--
-- Name: idx_integration_logs_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_integration_logs_created_at ON public.integration_logs USING btree (created_at);


--
-- Name: idx_integration_logs_integration_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_integration_logs_integration_id ON public.integration_logs USING btree (integration_id);


--
-- Name: idx_integration_logs_level; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_integration_logs_level ON public.integration_logs USING btree (log_level);


--
-- Name: idx_integration_logs_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_integration_logs_type ON public.integration_logs USING btree (log_type);


--
-- Name: idx_integration_logs_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_integration_logs_user_id ON public.integration_logs USING btree (user_id);


--
-- Name: idx_integrations_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_integrations_created_at ON public.integrations USING btree (created_at);


--
-- Name: idx_integrations_last_sync; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_integrations_last_sync ON public.integrations USING btree (last_sync_at);


--
-- Name: idx_integrations_provider; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_integrations_provider ON public.integrations USING btree (provider_name);


--
-- Name: idx_integrations_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_integrations_status ON public.integrations USING btree (connection_status);


--
-- Name: idx_integrations_tags; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_integrations_tags ON public.integrations USING gin (tags);


--
-- Name: idx_integrations_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_integrations_type ON public.integrations USING btree (integration_type);


--
-- Name: idx_integrations_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_integrations_user_id ON public.integrations USING btree (user_id);


--
-- Name: idx_notifications_category; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notifications_category ON public.notifications USING btree (category);


--
-- Name: idx_notifications_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notifications_created_at ON public.notifications USING btree (created_at);


--
-- Name: idx_notifications_is_read; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notifications_is_read ON public.notifications USING btree (is_read);


--
-- Name: idx_notifications_priority; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notifications_priority ON public.notifications USING btree (priority);


--
-- Name: idx_notifications_scheduled_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notifications_scheduled_at ON public.notifications USING btree (scheduled_at);


--
-- Name: idx_notifications_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notifications_status ON public.notifications USING btree (status);


--
-- Name: idx_notifications_tags; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notifications_tags ON public.notifications USING gin (tags);


--
-- Name: idx_notifications_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notifications_type ON public.notifications USING btree (notification_type);


--
-- Name: idx_notifications_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notifications_user_id ON public.notifications USING btree (user_id);


--
-- Name: idx_reports_access_level; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_reports_access_level ON public.reports USING btree (access_level);


--
-- Name: idx_reports_config_search; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_reports_config_search ON public.reports USING gin (report_config);


--
-- Name: idx_reports_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_reports_created_at ON public.reports USING btree (created_at);


--
-- Name: idx_reports_created_by; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_reports_created_by ON public.reports USING btree (created_by);


--
-- Name: idx_reports_data_freshness; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_reports_data_freshness ON public.reports USING btree (data_freshness_hours, last_data_update);


--
-- Name: idx_reports_description_search; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_reports_description_search ON public.reports USING gin (to_tsvector('english'::regconfig, description));


--
-- Name: idx_reports_filters_search; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_reports_filters_search ON public.reports USING gin (filters);


--
-- Name: idx_reports_generation_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_reports_generation_time ON public.reports USING btree (generation_time_ms);


--
-- Name: idx_reports_last_run; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_reports_last_run ON public.reports USING btree (last_run_at);


--
-- Name: idx_reports_name_search; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_reports_name_search ON public.reports USING gin (to_tsvector('english'::regconfig, (report_name)::text));


--
-- Name: idx_reports_public; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_reports_public ON public.reports USING btree (is_public) WHERE (is_public = true);


--
-- Name: idx_reports_schedule_frequency; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_reports_schedule_frequency ON public.reports USING btree (schedule_frequency, next_run_at);


--
-- Name: idx_reports_scheduled; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_reports_scheduled ON public.reports USING btree (is_scheduled, next_run_at) WHERE (is_scheduled = true);


--
-- Name: idx_reports_scheduled_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_reports_scheduled_status ON public.reports USING btree (is_scheduled, generation_status, next_run_at);


--
-- Name: idx_reports_shared_with; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_reports_shared_with ON public.reports USING gin (shared_with);


--
-- Name: idx_reports_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_reports_status ON public.reports USING btree (generation_status);


--
-- Name: idx_reports_type_category; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_reports_type_category ON public.reports USING btree (report_type, report_category);


--
-- Name: idx_reports_updated_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_reports_updated_at ON public.reports USING btree (updated_at);


--
-- Name: idx_reports_user_category_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_reports_user_category_status ON public.reports USING btree (user_id, report_category, generation_status);


--
-- Name: idx_reports_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_reports_user_id ON public.reports USING btree (user_id);


--
-- Name: idx_reports_user_type_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_reports_user_type_status ON public.reports USING btree (user_id, report_type, generation_status);


--
-- Name: idx_system_config_access_env; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_system_config_access_env ON public.system_config USING btree (access_level, environment, is_active);


--
-- Name: idx_system_config_access_level; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_system_config_access_level ON public.system_config USING btree (access_level);


--
-- Name: idx_system_config_active; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_system_config_active ON public.system_config USING btree (is_active);


--
-- Name: idx_system_config_allowed_roles; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_system_config_allowed_roles ON public.system_config USING gin (allowed_roles);


--
-- Name: idx_system_config_authentication; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_system_config_authentication ON public.system_config USING btree (requires_authentication);


--
-- Name: idx_system_config_category; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_system_config_category ON public.system_config USING btree (config_category);


--
-- Name: idx_system_config_description_search; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_system_config_description_search ON public.system_config USING gin (to_tsvector('english'::regconfig, config_description));


--
-- Name: idx_system_config_env_category; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_system_config_env_category ON public.system_config USING btree (environment, config_category, is_active);


--
-- Name: idx_system_config_environment; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_system_config_environment ON public.system_config USING btree (environment);


--
-- Name: idx_system_config_health; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_system_config_health ON public.system_config USING btree (health_status, last_health_check);


--
-- Name: idx_system_config_key; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_system_config_key ON public.system_config USING btree (config_key);


--
-- Name: idx_system_config_name_search; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_system_config_name_search ON public.system_config USING gin (to_tsvector('english'::regconfig, (config_name)::text));


--
-- Name: idx_system_config_priority; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_system_config_priority ON public.system_config USING btree (priority, config_category);


--
-- Name: idx_system_config_scheduled; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_system_config_scheduled ON public.system_config USING btree (is_scheduled, next_update_at) WHERE (is_scheduled = true);


--
-- Name: idx_system_config_service_env; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_system_config_service_env ON public.system_config USING btree (service_name, environment, is_active);


--
-- Name: idx_system_config_value_search; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_system_config_value_search ON public.system_config USING gin (config_value_json);


--
-- Name: idx_templates_access_level; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_templates_access_level ON public.templates_categories USING btree (access_level);


--
-- Name: idx_templates_category; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_templates_category ON public.templates_categories USING btree (category);


--
-- Name: idx_templates_created_by; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_templates_created_by ON public.templates_categories USING btree (created_by);


--
-- Name: idx_templates_plan_requirement; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_templates_plan_requirement ON public.templates_categories USING btree (plan_requirement);


--
-- Name: idx_templates_tags; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_templates_tags ON public.templates_categories USING gin (tags);


--
-- Name: idx_templates_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_templates_type ON public.templates_categories USING btree (template_type);


--
-- Name: idx_token_usage_content_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_token_usage_content_id ON public.token_usage USING btree (content_id);


--
-- Name: idx_token_usage_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_token_usage_created_at ON public.token_usage USING btree (created_at);


--
-- Name: idx_token_usage_operation_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_token_usage_operation_type ON public.token_usage USING btree (operation_type);


--
-- Name: idx_token_usage_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_token_usage_user_id ON public.token_usage USING btree (user_id);


--
-- Name: idx_user_profiles_stripe_customer; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_user_profiles_stripe_customer ON public.user_profiles USING btree (stripe_customer_id);


--
-- Name: idx_user_profiles_trial_expires; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_user_profiles_trial_expires ON public.user_profiles USING btree (trial_expires_at);


--
-- Name: idx_user_tokens_subscription; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_user_tokens_subscription ON public.user_tokens USING btree (subscription_type);


--
-- Name: idx_user_tokens_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_user_tokens_user_id ON public.user_tokens USING btree (user_id);


--
-- Name: idx_users_email; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_users_email ON public.users USING btree (email);


--
-- Name: idx_users_username; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_users_username ON public.users USING btree (username);


--
-- Name: sessions_session_token_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX sessions_session_token_idx ON public.sessions USING btree (session_token);


--
-- Name: sessions_user_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX sessions_user_id_idx ON public.sessions USING btree (user_id);


--
-- Name: verification_tokens_token_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX verification_tokens_token_idx ON public.verification_tokens USING btree (token);


--
-- Name: ix_realtime_subscription_entity; Type: INDEX; Schema: realtime; Owner: -
--

CREATE INDEX ix_realtime_subscription_entity ON realtime.subscription USING btree (entity);


--
-- Name: subscription_subscription_id_entity_filters_key; Type: INDEX; Schema: realtime; Owner: -
--

CREATE UNIQUE INDEX subscription_subscription_id_entity_filters_key ON realtime.subscription USING btree (subscription_id, entity, filters);


--
-- Name: bname; Type: INDEX; Schema: storage; Owner: -
--

CREATE UNIQUE INDEX bname ON storage.buckets USING btree (name);


--
-- Name: bucketid_objname; Type: INDEX; Schema: storage; Owner: -
--

CREATE UNIQUE INDEX bucketid_objname ON storage.objects USING btree (bucket_id, name);


--
-- Name: idx_multipart_uploads_list; Type: INDEX; Schema: storage; Owner: -
--

CREATE INDEX idx_multipart_uploads_list ON storage.s3_multipart_uploads USING btree (bucket_id, key, created_at);


--
-- Name: idx_name_bucket_level_unique; Type: INDEX; Schema: storage; Owner: -
--

CREATE UNIQUE INDEX idx_name_bucket_level_unique ON storage.objects USING btree (name COLLATE "C", bucket_id, level);


--
-- Name: idx_objects_bucket_id_name; Type: INDEX; Schema: storage; Owner: -
--

CREATE INDEX idx_objects_bucket_id_name ON storage.objects USING btree (bucket_id, name COLLATE "C");


--
-- Name: idx_objects_lower_name; Type: INDEX; Schema: storage; Owner: -
--

CREATE INDEX idx_objects_lower_name ON storage.objects USING btree ((path_tokens[level]), lower(name) text_pattern_ops, bucket_id, level);


--
-- Name: idx_prefixes_lower_name; Type: INDEX; Schema: storage; Owner: -
--

CREATE INDEX idx_prefixes_lower_name ON storage.prefixes USING btree (bucket_id, level, ((string_to_array(name, '/'::text))[level]), lower(name) text_pattern_ops);


--
-- Name: name_prefix_search; Type: INDEX; Schema: storage; Owner: -
--

CREATE INDEX name_prefix_search ON storage.objects USING btree (name text_pattern_ops);


--
-- Name: objects_bucket_id_level_idx; Type: INDEX; Schema: storage; Owner: -
--

CREATE UNIQUE INDEX objects_bucket_id_level_idx ON storage.objects USING btree (bucket_id, level, name COLLATE "C");


--
-- Name: users on_auth_user_created; Type: TRIGGER; Schema: auth; Owner: -
--

CREATE TRIGGER on_auth_user_created AFTER INSERT ON auth.users FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();


--
-- Name: users trigger_handle_new_user; Type: TRIGGER; Schema: auth; Owner: -
--

CREATE TRIGGER trigger_handle_new_user AFTER INSERT ON auth.users FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();


--
-- Name: analytics analytics_updated_at_trigger; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER analytics_updated_at_trigger BEFORE UPDATE ON public.analytics FOR EACH ROW EXECUTE FUNCTION public.update_analytics_updated_at();


--
-- Name: billing_periods calculate_billing_tokens_remaining; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER calculate_billing_tokens_remaining BEFORE INSERT OR UPDATE ON public.billing_periods FOR EACH ROW EXECUTE FUNCTION public.calculate_billing_tokens_remaining();


--
-- Name: content_history calculate_content_history_word_count; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER calculate_content_history_word_count BEFORE INSERT OR UPDATE ON public.content_history FOR EACH ROW EXECUTE FUNCTION public.calculate_content_history_word_count();


--
-- Name: drafts calculate_drafts_word_count; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER calculate_drafts_word_count BEFORE INSERT OR UPDATE ON public.drafts FOR EACH ROW EXECUTE FUNCTION public.calculate_drafts_word_count();


--
-- Name: integrations integration_updated_at_trigger; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER integration_updated_at_trigger BEFORE UPDATE ON public.integrations FOR EACH ROW EXECUTE FUNCTION public.update_integration_updated_at();


--
-- Name: notifications notification_status_trigger; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER notification_status_trigger BEFORE UPDATE ON public.notifications FOR EACH ROW EXECUTE FUNCTION public.update_notification_read_status();


--
-- Name: templates_categories templates_updated_at_trigger; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER templates_updated_at_trigger BEFORE UPDATE ON public.templates_categories FOR EACH ROW EXECUTE FUNCTION public.update_templates_updated_at();


--
-- Name: generated_content trig_set_file_name; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trig_set_file_name BEFORE INSERT ON public.generated_content FOR EACH ROW EXECUTE FUNCTION public.set_file_name();


--
-- Name: api_keys trigger_api_keys_permissions; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trigger_api_keys_permissions BEFORE INSERT OR UPDATE ON public.api_keys FOR EACH ROW EXECUTE FUNCTION public.validate_api_key_permissions();


--
-- Name: api_keys trigger_api_keys_rotation; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trigger_api_keys_rotation BEFORE INSERT OR UPDATE ON public.api_keys FOR EACH ROW EXECUTE FUNCTION public.calculate_next_rotation_date();


--
-- Name: api_keys trigger_api_keys_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trigger_api_keys_updated_at BEFORE UPDATE ON public.api_keys FOR EACH ROW EXECUTE FUNCTION public.update_api_keys_updated_at();


--
-- Name: audit_logs trigger_audit_logs_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trigger_audit_logs_updated_at BEFORE UPDATE ON public.audit_logs FOR EACH ROW EXECUTE FUNCTION public.update_audit_logs_updated_at();


--
-- Name: audit_logs trigger_audit_logs_validation; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trigger_audit_logs_validation BEFORE INSERT OR UPDATE ON public.audit_logs FOR EACH ROW EXECUTE FUNCTION public.validate_audit_log_data();


--
-- Name: content_drafts trigger_content_drafts_search_vector; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trigger_content_drafts_search_vector BEFORE INSERT OR UPDATE ON public.content_drafts FOR EACH ROW EXECUTE FUNCTION public.update_content_search_vector();


--
-- Name: content_drafts trigger_content_drafts_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trigger_content_drafts_updated_at BEFORE UPDATE ON public.content_drafts FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();


--
-- Name: content_sections trigger_content_sections_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trigger_content_sections_updated_at BEFORE UPDATE ON public.content_sections FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();


--
-- Name: reports trigger_reports_download_count; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trigger_reports_download_count BEFORE UPDATE ON public.reports FOR EACH ROW EXECUTE FUNCTION public.increment_report_download_count();


--
-- Name: reports trigger_reports_generation_duration; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trigger_reports_generation_duration BEFORE UPDATE ON public.reports FOR EACH ROW EXECUTE FUNCTION public.calculate_report_generation_duration();


--
-- Name: reports trigger_reports_schedule_validation; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trigger_reports_schedule_validation BEFORE INSERT OR UPDATE ON public.reports FOR EACH ROW EXECUTE FUNCTION public.validate_report_schedule();


--
-- Name: reports trigger_reports_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trigger_reports_updated_at BEFORE UPDATE ON public.reports FOR EACH ROW EXECUTE FUNCTION public.update_reports_updated_at();


--
-- Name: system_config trigger_system_config_changes_v2; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trigger_system_config_changes_v2 BEFORE UPDATE ON public.system_config FOR EACH ROW EXECUTE FUNCTION public.track_system_config_changes_v2();


--
-- Name: system_config trigger_system_config_updated_at_v2; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trigger_system_config_updated_at_v2 BEFORE UPDATE ON public.system_config FOR EACH ROW EXECUTE FUNCTION public.update_system_config_updated_at_v2();


--
-- Name: system_config trigger_system_config_validation_v2; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trigger_system_config_validation_v2 BEFORE INSERT OR UPDATE ON public.system_config FOR EACH ROW EXECUTE FUNCTION public.validate_system_config_value_v2();


--
-- Name: user_profiles trigger_user_profiles_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trigger_user_profiles_updated_at BEFORE UPDATE ON public.user_profiles FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();


--
-- Name: accounts update_accounts_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER update_accounts_updated_at BEFORE UPDATE ON public.accounts FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: autowriter_usage update_autowriter_usage_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER update_autowriter_usage_updated_at BEFORE UPDATE ON public.autowriter_usage FOR EACH ROW EXECUTE FUNCTION public.update_autowriter_usage_updated_at();


--
-- Name: billing_periods update_billing_periods_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER update_billing_periods_updated_at BEFORE UPDATE ON public.billing_periods FOR EACH ROW EXECUTE FUNCTION public.update_billing_periods_updated_at();


--
-- Name: content_history update_content_history_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER update_content_history_updated_at BEFORE UPDATE ON public.content_history FOR EACH ROW EXECUTE FUNCTION public.update_content_history_updated_at();


--
-- Name: downloads update_downloads_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER update_downloads_updated_at BEFORE UPDATE ON public.downloads FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: drafts update_drafts_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER update_drafts_updated_at BEFORE UPDATE ON public.drafts FOR EACH ROW EXECUTE FUNCTION public.update_drafts_updated_at();


--
-- Name: sessions update_sessions_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER update_sessions_updated_at BEFORE UPDATE ON public.sessions FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: user_tokens update_user_tokens_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER update_user_tokens_updated_at BEFORE UPDATE ON public.user_tokens FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: subscription tr_check_filters; Type: TRIGGER; Schema: realtime; Owner: -
--

CREATE TRIGGER tr_check_filters BEFORE INSERT OR UPDATE ON realtime.subscription FOR EACH ROW EXECUTE FUNCTION realtime.subscription_check_filters();


--
-- Name: buckets enforce_bucket_name_length_trigger; Type: TRIGGER; Schema: storage; Owner: -
--

CREATE TRIGGER enforce_bucket_name_length_trigger BEFORE INSERT OR UPDATE OF name ON storage.buckets FOR EACH ROW EXECUTE FUNCTION storage.enforce_bucket_name_length();


--
-- Name: objects objects_delete_delete_prefix; Type: TRIGGER; Schema: storage; Owner: -
--

CREATE TRIGGER objects_delete_delete_prefix AFTER DELETE ON storage.objects FOR EACH ROW EXECUTE FUNCTION storage.delete_prefix_hierarchy_trigger();


--
-- Name: objects objects_insert_create_prefix; Type: TRIGGER; Schema: storage; Owner: -
--

CREATE TRIGGER objects_insert_create_prefix BEFORE INSERT ON storage.objects FOR EACH ROW EXECUTE FUNCTION storage.objects_insert_prefix_trigger();


--
-- Name: objects objects_update_create_prefix; Type: TRIGGER; Schema: storage; Owner: -
--

CREATE TRIGGER objects_update_create_prefix BEFORE UPDATE ON storage.objects FOR EACH ROW WHEN (((new.name <> old.name) OR (new.bucket_id <> old.bucket_id))) EXECUTE FUNCTION storage.objects_update_prefix_trigger();


--
-- Name: prefixes prefixes_create_hierarchy; Type: TRIGGER; Schema: storage; Owner: -
--

CREATE TRIGGER prefixes_create_hierarchy BEFORE INSERT ON storage.prefixes FOR EACH ROW WHEN ((pg_trigger_depth() < 1)) EXECUTE FUNCTION storage.prefixes_insert_trigger();


--
-- Name: prefixes prefixes_delete_hierarchy; Type: TRIGGER; Schema: storage; Owner: -
--

CREATE TRIGGER prefixes_delete_hierarchy AFTER DELETE ON storage.prefixes FOR EACH ROW EXECUTE FUNCTION storage.delete_prefix_hierarchy_trigger();


--
-- Name: objects update_objects_updated_at; Type: TRIGGER; Schema: storage; Owner: -
--

CREATE TRIGGER update_objects_updated_at BEFORE UPDATE ON storage.objects FOR EACH ROW EXECUTE FUNCTION storage.update_updated_at_column();


--
-- Name: identities identities_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: mfa_amr_claims mfa_amr_claims_session_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT mfa_amr_claims_session_id_fkey FOREIGN KEY (session_id) REFERENCES auth.sessions(id) ON DELETE CASCADE;


--
-- Name: mfa_challenges mfa_challenges_auth_factor_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_challenges
    ADD CONSTRAINT mfa_challenges_auth_factor_id_fkey FOREIGN KEY (factor_id) REFERENCES auth.mfa_factors(id) ON DELETE CASCADE;


--
-- Name: mfa_factors mfa_factors_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: one_time_tokens one_time_tokens_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.one_time_tokens
    ADD CONSTRAINT one_time_tokens_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: refresh_tokens refresh_tokens_session_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_session_id_fkey FOREIGN KEY (session_id) REFERENCES auth.sessions(id) ON DELETE CASCADE;


--
-- Name: saml_providers saml_providers_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: saml_relay_states saml_relay_states_flow_state_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_flow_state_id_fkey FOREIGN KEY (flow_state_id) REFERENCES auth.flow_state(id) ON DELETE CASCADE;


--
-- Name: saml_relay_states saml_relay_states_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: sessions sessions_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: sso_domains sso_domains_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: -
--

ALTER TABLE ONLY auth.sso_domains
    ADD CONSTRAINT sso_domains_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: analytics analytics_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.analytics
    ADD CONSTRAINT analytics_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: api_keys api_keys_created_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.api_keys
    ADD CONSTRAINT api_keys_created_by_fkey FOREIGN KEY (created_by) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: api_keys api_keys_revoked_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.api_keys
    ADD CONSTRAINT api_keys_revoked_by_fkey FOREIGN KEY (revoked_by) REFERENCES auth.users(id) ON DELETE SET NULL;


--
-- Name: api_keys api_keys_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.api_keys
    ADD CONSTRAINT api_keys_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: audit_logs audit_logs_parent_event_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.audit_logs
    ADD CONSTRAINT audit_logs_parent_event_id_fkey FOREIGN KEY (parent_event_id) REFERENCES public.audit_logs(id);


--
-- Name: audit_logs audit_logs_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.audit_logs
    ADD CONSTRAINT audit_logs_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE SET NULL;


--
-- Name: autowriter_usage autowriter_usage_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.autowriter_usage
    ADD CONSTRAINT autowriter_usage_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: billing_periods billing_periods_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.billing_periods
    ADD CONSTRAINT billing_periods_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: content_downloads content_downloads_draft_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.content_downloads
    ADD CONSTRAINT content_downloads_draft_id_fkey FOREIGN KEY (draft_id) REFERENCES public.content_drafts(id) ON DELETE CASCADE;


--
-- Name: content_downloads content_downloads_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.content_downloads
    ADD CONSTRAINT content_downloads_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: content_drafts content_drafts_previous_version_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.content_drafts
    ADD CONSTRAINT content_drafts_previous_version_id_fkey FOREIGN KEY (previous_version_id) REFERENCES public.content_drafts(id);


--
-- Name: content_drafts content_drafts_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.content_drafts
    ADD CONSTRAINT content_drafts_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: content_history content_history_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.content_history
    ADD CONSTRAINT content_history_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: content_sections content_sections_draft_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.content_sections
    ADD CONSTRAINT content_sections_draft_id_fkey FOREIGN KEY (draft_id) REFERENCES public.content_drafts(id) ON DELETE CASCADE;


--
-- Name: downloads downloads_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.downloads
    ADD CONSTRAINT downloads_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: drafts drafts_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.drafts
    ADD CONSTRAINT drafts_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: email_reminders email_reminders_draft_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.email_reminders
    ADD CONSTRAINT email_reminders_draft_id_fkey FOREIGN KEY (draft_id) REFERENCES public.content_drafts(id) ON DELETE CASCADE;


--
-- Name: email_reminders email_reminders_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.email_reminders
    ADD CONSTRAINT email_reminders_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: generated_content_files generated_content_files_content_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.generated_content_files
    ADD CONSTRAINT generated_content_files_content_id_fkey FOREIGN KEY (content_id) REFERENCES public.generated_content(id) ON DELETE CASCADE;


--
-- Name: integration_logs integration_logs_integration_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.integration_logs
    ADD CONSTRAINT integration_logs_integration_id_fkey FOREIGN KEY (integration_id) REFERENCES public.integrations(id) ON DELETE CASCADE;


--
-- Name: integration_logs integration_logs_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.integration_logs
    ADD CONSTRAINT integration_logs_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: integrations integrations_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.integrations
    ADD CONSTRAINT integrations_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: notification_preferences notification_preferences_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification_preferences
    ADD CONSTRAINT notification_preferences_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: notifications notifications_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: reports reports_created_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reports
    ADD CONSTRAINT reports_created_by_fkey FOREIGN KEY (created_by) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: reports reports_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.reports
    ADD CONSTRAINT reports_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: system_config system_config_created_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.system_config
    ADD CONSTRAINT system_config_created_by_fkey FOREIGN KEY (created_by) REFERENCES auth.users(id) ON DELETE SET NULL;


--
-- Name: system_config system_config_updated_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.system_config
    ADD CONSTRAINT system_config_updated_by_fkey FOREIGN KEY (updated_by) REFERENCES auth.users(id) ON DELETE SET NULL;


--
-- Name: templates_categories templates_categories_created_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.templates_categories
    ADD CONSTRAINT templates_categories_created_by_fkey FOREIGN KEY (created_by) REFERENCES auth.users(id) ON DELETE SET NULL;


--
-- Name: user_profiles user_profiles_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_profiles
    ADD CONSTRAINT user_profiles_id_fkey FOREIGN KEY (id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: objects objects_bucketId_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.objects
    ADD CONSTRAINT "objects_bucketId_fkey" FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: prefixes prefixes_bucketId_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.prefixes
    ADD CONSTRAINT "prefixes_bucketId_fkey" FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads s3_multipart_uploads_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.s3_multipart_uploads
    ADD CONSTRAINT s3_multipart_uploads_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_upload_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: -
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_upload_id_fkey FOREIGN KEY (upload_id) REFERENCES storage.s3_multipart_uploads(id) ON DELETE CASCADE;


--
-- Name: audit_log_entries; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.audit_log_entries ENABLE ROW LEVEL SECURITY;

--
-- Name: flow_state; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.flow_state ENABLE ROW LEVEL SECURITY;

--
-- Name: identities; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.identities ENABLE ROW LEVEL SECURITY;

--
-- Name: instances; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.instances ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_amr_claims; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.mfa_amr_claims ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_challenges; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.mfa_challenges ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_factors; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.mfa_factors ENABLE ROW LEVEL SECURITY;

--
-- Name: one_time_tokens; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.one_time_tokens ENABLE ROW LEVEL SECURITY;

--
-- Name: refresh_tokens; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.refresh_tokens ENABLE ROW LEVEL SECURITY;

--
-- Name: saml_providers; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.saml_providers ENABLE ROW LEVEL SECURITY;

--
-- Name: saml_relay_states; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.saml_relay_states ENABLE ROW LEVEL SECURITY;

--
-- Name: schema_migrations; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.schema_migrations ENABLE ROW LEVEL SECURITY;

--
-- Name: sessions; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.sessions ENABLE ROW LEVEL SECURITY;

--
-- Name: sso_domains; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.sso_domains ENABLE ROW LEVEL SECURITY;

--
-- Name: sso_providers; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.sso_providers ENABLE ROW LEVEL SECURITY;

--
-- Name: users; Type: ROW SECURITY; Schema: auth; Owner: -
--

ALTER TABLE auth.users ENABLE ROW LEVEL SECURITY;

--
-- Name: system_config Admin configs require admin role; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admin configs require admin role" ON public.system_config USING (((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text));


--
-- Name: audit_logs Admins can delete audit logs; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins can delete audit logs" ON public.audit_logs FOR DELETE USING (((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text));


--
-- Name: templates_categories Admins can manage all templates; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins can manage all templates" ON public.templates_categories USING ((EXISTS ( SELECT 1
   FROM auth.users
  WHERE ((users.id = auth.uid()) AND ((users.email)::text IN ( SELECT unnest(string_to_array(current_setting('app.admin_emails'::text, true), ','::text)) AS unnest))))));


--
-- Name: audit_logs Admins can update audit logs; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins can update audit logs" ON public.audit_logs FOR UPDATE USING (((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text));


--
-- Name: analytics Admins can view all analytics; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins can view all analytics" ON public.analytics USING ((EXISTS ( SELECT 1
   FROM auth.users
  WHERE ((users.id = auth.uid()) AND ((users.email)::text = 'anlouis4@gmail.com'::text)))));


--
-- Name: integrations Admins can view all integrations; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins can view all integrations" ON public.integrations USING ((EXISTS ( SELECT 1
   FROM auth.users
  WHERE ((users.id = auth.uid()) AND ((users.email)::text = 'anlouis4@gmail.com'::text)))));


--
-- Name: notifications Admins can view all notifications; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Admins can view all notifications" ON public.notifications USING ((EXISTS ( SELECT 1
   FROM auth.users
  WHERE ((users.id = auth.uid()) AND ((users.email)::text = 'anlouis4@gmail.com'::text)))));


--
-- Name: system_config Public configs viewable by all; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Public configs viewable by all" ON public.system_config FOR SELECT USING ((((access_level)::text = 'public'::text) OR ((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text)));


--
-- Name: accounts Service role full access to accounts; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Service role full access to accounts" ON public.accounts USING ((auth.role() = 'service_role'::text));


--
-- Name: sessions Service role full access to sessions; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Service role full access to sessions" ON public.sessions USING ((auth.role() = 'service_role'::text));


--
-- Name: verification_tokens Service role full access to verification_tokens; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Service role full access to verification_tokens" ON public.verification_tokens USING ((auth.role() = 'service_role'::text));


--
-- Name: integration_logs System can create logs for users; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "System can create logs for users" ON public.integration_logs FOR INSERT WITH CHECK (true);


--
-- Name: notifications System can create notifications for users; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "System can create notifications for users" ON public.notifications FOR INSERT WITH CHECK (true);


--
-- Name: audit_logs System can insert audit logs; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "System can insert audit logs" ON public.audit_logs FOR INSERT WITH CHECK (((auth.role() = 'service_role'::text) OR ((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text)));


--
-- Name: system_config User configs require authentication; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "User configs require authentication" ON public.system_config FOR SELECT USING (((((access_level)::text = 'user'::text) AND (auth.uid() IS NOT NULL)) OR ((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text)));


--
-- Name: api_keys Users can create own API keys; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can create own API keys" ON public.api_keys FOR INSERT WITH CHECK (((auth.uid() = user_id) OR ((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text)));


--
-- Name: content_sections Users can create own content sections; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can create own content sections" ON public.content_sections FOR INSERT WITH CHECK ((EXISTS ( SELECT 1
   FROM public.content_drafts
  WHERE ((content_drafts.id = content_sections.draft_id) AND (content_drafts.user_id = auth.uid())))));


--
-- Name: content_downloads Users can create own downloads; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can create own downloads" ON public.content_downloads FOR INSERT WITH CHECK ((auth.uid() = user_id));


--
-- Name: content_drafts Users can create own drafts; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can create own drafts" ON public.content_drafts FOR INSERT WITH CHECK ((auth.uid() = user_id));


--
-- Name: reports Users can create reports; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can create reports" ON public.reports FOR INSERT WITH CHECK (((auth.uid() = user_id) OR ((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text)));


--
-- Name: templates_categories Users can create their own templates; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can create their own templates" ON public.templates_categories FOR INSERT WITH CHECK ((created_by = auth.uid()));


--
-- Name: api_keys Users can delete own API keys; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can delete own API keys" ON public.api_keys FOR DELETE USING (((auth.uid() = user_id) OR (auth.uid() = created_by) OR ((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text)));


--
-- Name: billing_periods Users can delete own billing; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can delete own billing" ON public.billing_periods FOR DELETE USING ((auth.uid() = user_id));


--
-- Name: content_history Users can delete own content; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can delete own content" ON public.content_history FOR DELETE USING ((auth.uid() = user_id));


--
-- Name: content_sections Users can delete own content sections; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can delete own content sections" ON public.content_sections FOR DELETE USING ((EXISTS ( SELECT 1
   FROM public.content_drafts
  WHERE ((content_drafts.id = content_sections.draft_id) AND (content_drafts.user_id = auth.uid())))));


--
-- Name: content_drafts Users can delete own drafts; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can delete own drafts" ON public.content_drafts FOR DELETE USING ((auth.uid() = user_id));


--
-- Name: drafts Users can delete own drafts; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can delete own drafts" ON public.drafts FOR DELETE USING ((auth.uid() = user_id));


--
-- Name: reports Users can delete own reports; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can delete own reports" ON public.reports FOR DELETE USING (((auth.uid() = user_id) OR (auth.uid() = created_by) OR ((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text)));


--
-- Name: integrations Users can delete their own integrations; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can delete their own integrations" ON public.integrations FOR DELETE USING ((auth.uid() = user_id));


--
-- Name: billing_periods Users can insert own billing; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can insert own billing" ON public.billing_periods FOR INSERT WITH CHECK ((auth.uid() = user_id));


--
-- Name: content_history Users can insert own content; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can insert own content" ON public.content_history FOR INSERT WITH CHECK ((auth.uid() = user_id));


--
-- Name: drafts Users can insert own drafts; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can insert own drafts" ON public.drafts FOR INSERT WITH CHECK ((auth.uid() = user_id));


--
-- Name: user_profiles Users can insert own profile; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can insert own profile" ON public.user_profiles FOR INSERT WITH CHECK ((auth.uid() = id));


--
-- Name: users Users can insert own profile; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can insert own profile" ON public.users FOR INSERT WITH CHECK ((auth.email() = email));


--
-- Name: autowriter_usage Users can insert own usage; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can insert own usage" ON public.autowriter_usage FOR INSERT WITH CHECK ((auth.uid() = user_id));


--
-- Name: analytics Users can insert their own analytics; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can insert their own analytics" ON public.analytics FOR INSERT WITH CHECK ((auth.uid() = user_id));


--
-- Name: integrations Users can insert their own integrations; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can insert their own integrations" ON public.integrations FOR INSERT WITH CHECK ((auth.uid() = user_id));


--
-- Name: notifications Users can insert their own notifications; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can insert their own notifications" ON public.notifications FOR INSERT WITH CHECK ((auth.uid() = user_id));


--
-- Name: notification_preferences Users can manage their own notification preferences; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can manage their own notification preferences" ON public.notification_preferences USING ((auth.uid() = user_id));


--
-- Name: api_keys Users can update own API keys; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can update own API keys" ON public.api_keys FOR UPDATE USING (((auth.uid() = user_id) OR (auth.uid() = created_by) OR ((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text)));


--
-- Name: billing_periods Users can update own billing; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can update own billing" ON public.billing_periods FOR UPDATE USING ((auth.uid() = user_id));


--
-- Name: content_history Users can update own content; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can update own content" ON public.content_history FOR UPDATE USING ((auth.uid() = user_id));


--
-- Name: content_sections Users can update own content sections; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can update own content sections" ON public.content_sections FOR UPDATE USING ((EXISTS ( SELECT 1
   FROM public.content_drafts
  WHERE ((content_drafts.id = content_sections.draft_id) AND (content_drafts.user_id = auth.uid())))));


--
-- Name: content_drafts Users can update own drafts; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can update own drafts" ON public.content_drafts FOR UPDATE USING ((auth.uid() = user_id));


--
-- Name: drafts Users can update own drafts; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can update own drafts" ON public.drafts FOR UPDATE USING ((auth.uid() = user_id));


--
-- Name: user_profiles Users can update own profile; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can update own profile" ON public.user_profiles FOR UPDATE USING ((auth.uid() = id));


--
-- Name: users Users can update own profile; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can update own profile" ON public.users FOR UPDATE USING ((auth.email() = email));


--
-- Name: reports Users can update own reports; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can update own reports" ON public.reports FOR UPDATE USING (((auth.uid() = user_id) OR (auth.uid() = created_by) OR ((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text)));


--
-- Name: autowriter_usage Users can update own usage; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can update own usage" ON public.autowriter_usage FOR UPDATE USING ((auth.uid() = user_id));


--
-- Name: analytics Users can update their own analytics; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can update their own analytics" ON public.analytics FOR UPDATE USING ((auth.uid() = user_id));


--
-- Name: integrations Users can update their own integrations; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can update their own integrations" ON public.integrations FOR UPDATE USING ((auth.uid() = user_id));


--
-- Name: notifications Users can update their own notifications; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can update their own notifications" ON public.notifications FOR UPDATE USING ((auth.uid() = user_id));


--
-- Name: templates_categories Users can update their own templates; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can update their own templates" ON public.templates_categories FOR UPDATE USING ((created_by = auth.uid()));


--
-- Name: api_keys Users can view own API keys; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can view own API keys" ON public.api_keys FOR SELECT USING (((auth.uid() = user_id) OR (auth.uid() = created_by) OR ((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text)));


--
-- Name: audit_logs Users can view own audit logs; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can view own audit logs" ON public.audit_logs FOR SELECT USING (((auth.uid() = user_id) OR ((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text)));


--
-- Name: billing_periods Users can view own billing; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can view own billing" ON public.billing_periods FOR SELECT USING ((auth.uid() = user_id));


--
-- Name: content_history Users can view own content; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can view own content" ON public.content_history FOR SELECT USING ((auth.uid() = user_id));


--
-- Name: content_sections Users can view own content sections; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can view own content sections" ON public.content_sections FOR SELECT USING ((EXISTS ( SELECT 1
   FROM public.content_drafts
  WHERE ((content_drafts.id = content_sections.draft_id) AND (content_drafts.user_id = auth.uid())))));


--
-- Name: content_downloads Users can view own downloads; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can view own downloads" ON public.content_downloads FOR SELECT USING ((auth.uid() = user_id));


--
-- Name: content_drafts Users can view own drafts; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can view own drafts" ON public.content_drafts FOR SELECT USING ((auth.uid() = user_id));


--
-- Name: drafts Users can view own drafts; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can view own drafts" ON public.drafts FOR SELECT USING ((auth.uid() = user_id));


--
-- Name: email_reminders Users can view own email reminders; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can view own email reminders" ON public.email_reminders FOR SELECT USING ((auth.uid() = user_id));


--
-- Name: user_profiles Users can view own profile; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can view own profile" ON public.user_profiles FOR SELECT USING ((auth.uid() = id));


--
-- Name: users Users can view own profile; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can view own profile" ON public.users FOR SELECT USING ((auth.email() = email));


--
-- Name: reports Users can view own reports; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can view own reports" ON public.reports FOR SELECT USING (((auth.uid() = user_id) OR (auth.uid() = created_by) OR (auth.uid() = ANY (shared_with)) OR (is_public = true) OR ((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text)));


--
-- Name: autowriter_usage Users can view own usage; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can view own usage" ON public.autowriter_usage FOR SELECT USING ((auth.uid() = user_id));


--
-- Name: templates_categories Users can view premium templates if they have access; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can view premium templates if they have access" ON public.templates_categories FOR SELECT USING (((access_level = 'premium'::text) AND (EXISTS ( SELECT 1
   FROM (auth.users u
     JOIN public.autowriter_usage au ON ((u.id = au.user_id)))
  WHERE ((u.id = auth.uid()) AND (au.plan_name = COALESCE(templates_categories.plan_requirement, 'Launch'::text)))))));


--
-- Name: templates_categories Users can view public templates; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can view public templates" ON public.templates_categories FOR SELECT USING ((access_level = 'public'::text));


--
-- Name: analytics Users can view their own analytics; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can view their own analytics" ON public.analytics FOR SELECT USING ((auth.uid() = user_id));


--
-- Name: integration_logs Users can view their own integration logs; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can view their own integration logs" ON public.integration_logs FOR SELECT USING ((auth.uid() = user_id));


--
-- Name: integrations Users can view their own integrations; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can view their own integrations" ON public.integrations FOR SELECT USING ((auth.uid() = user_id));


--
-- Name: notifications Users can view their own notifications; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can view their own notifications" ON public.notifications FOR SELECT USING ((auth.uid() = user_id));


--
-- Name: templates_categories Users can view their own templates; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can view their own templates" ON public.templates_categories FOR SELECT USING ((created_by = auth.uid()));


--
-- Name: accounts; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.accounts ENABLE ROW LEVEL SECURITY;

--
-- Name: analytics; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.analytics ENABLE ROW LEVEL SECURITY;

--
-- Name: api_keys; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.api_keys ENABLE ROW LEVEL SECURITY;

--
-- Name: audit_logs; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.audit_logs ENABLE ROW LEVEL SECURITY;

--
-- Name: autowriter_usage; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.autowriter_usage ENABLE ROW LEVEL SECURITY;

--
-- Name: billing_periods; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.billing_periods ENABLE ROW LEVEL SECURITY;

--
-- Name: content_downloads; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.content_downloads ENABLE ROW LEVEL SECURITY;

--
-- Name: content_drafts; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.content_drafts ENABLE ROW LEVEL SECURITY;

--
-- Name: content_history; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.content_history ENABLE ROW LEVEL SECURITY;

--
-- Name: content_sections; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.content_sections ENABLE ROW LEVEL SECURITY;

--
-- Name: drafts; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.drafts ENABLE ROW LEVEL SECURITY;

--
-- Name: email_reminders; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.email_reminders ENABLE ROW LEVEL SECURITY;

--
-- Name: integration_logs; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.integration_logs ENABLE ROW LEVEL SECURITY;

--
-- Name: integrations; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.integrations ENABLE ROW LEVEL SECURITY;

--
-- Name: notification_preferences; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.notification_preferences ENABLE ROW LEVEL SECURITY;

--
-- Name: notifications; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.notifications ENABLE ROW LEVEL SECURITY;

--
-- Name: reports; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.reports ENABLE ROW LEVEL SECURITY;

--
-- Name: sessions; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.sessions ENABLE ROW LEVEL SECURITY;

--
-- Name: system_config; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.system_config ENABLE ROW LEVEL SECURITY;

--
-- Name: templates_categories; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.templates_categories ENABLE ROW LEVEL SECURITY;

--
-- Name: token_usage; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.token_usage ENABLE ROW LEVEL SECURITY;

--
-- Name: token_usage token_usage_policy; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY token_usage_policy ON public.token_usage USING (true);


--
-- Name: user_profiles; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.user_profiles ENABLE ROW LEVEL SECURITY;

--
-- Name: user_tokens; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.user_tokens ENABLE ROW LEVEL SECURITY;

--
-- Name: user_tokens user_tokens_policy; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY user_tokens_policy ON public.user_tokens USING (true);


--
-- Name: users; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;

--
-- Name: verification_tokens; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.verification_tokens ENABLE ROW LEVEL SECURITY;

--
-- Name: messages; Type: ROW SECURITY; Schema: realtime; Owner: -
--

ALTER TABLE realtime.messages ENABLE ROW LEVEL SECURITY;

--
-- Name: buckets; Type: ROW SECURITY; Schema: storage; Owner: -
--

ALTER TABLE storage.buckets ENABLE ROW LEVEL SECURITY;

--
-- Name: buckets_analytics; Type: ROW SECURITY; Schema: storage; Owner: -
--

ALTER TABLE storage.buckets_analytics ENABLE ROW LEVEL SECURITY;

--
-- Name: migrations; Type: ROW SECURITY; Schema: storage; Owner: -
--

ALTER TABLE storage.migrations ENABLE ROW LEVEL SECURITY;

--
-- Name: objects; Type: ROW SECURITY; Schema: storage; Owner: -
--

ALTER TABLE storage.objects ENABLE ROW LEVEL SECURITY;

--
-- Name: prefixes; Type: ROW SECURITY; Schema: storage; Owner: -
--

ALTER TABLE storage.prefixes ENABLE ROW LEVEL SECURITY;

--
-- Name: s3_multipart_uploads; Type: ROW SECURITY; Schema: storage; Owner: -
--

ALTER TABLE storage.s3_multipart_uploads ENABLE ROW LEVEL SECURITY;

--
-- Name: s3_multipart_uploads_parts; Type: ROW SECURITY; Schema: storage; Owner: -
--

ALTER TABLE storage.s3_multipart_uploads_parts ENABLE ROW LEVEL SECURITY;

--
-- Name: supabase_realtime; Type: PUBLICATION; Schema: -; Owner: -
--

CREATE PUBLICATION supabase_realtime WITH (publish = 'insert, update, delete, truncate');


--
-- Name: issue_graphql_placeholder; Type: EVENT TRIGGER; Schema: -; Owner: -
--

CREATE EVENT TRIGGER issue_graphql_placeholder ON sql_drop
         WHEN TAG IN ('DROP EXTENSION')
   EXECUTE FUNCTION extensions.set_graphql_placeholder();


--
-- Name: issue_pg_cron_access; Type: EVENT TRIGGER; Schema: -; Owner: -
--

CREATE EVENT TRIGGER issue_pg_cron_access ON ddl_command_end
         WHEN TAG IN ('CREATE EXTENSION')
   EXECUTE FUNCTION extensions.grant_pg_cron_access();


--
-- Name: issue_pg_graphql_access; Type: EVENT TRIGGER; Schema: -; Owner: -
--

CREATE EVENT TRIGGER issue_pg_graphql_access ON ddl_command_end
         WHEN TAG IN ('CREATE FUNCTION')
   EXECUTE FUNCTION extensions.grant_pg_graphql_access();


--
-- Name: issue_pg_net_access; Type: EVENT TRIGGER; Schema: -; Owner: -
--

CREATE EVENT TRIGGER issue_pg_net_access ON ddl_command_end
         WHEN TAG IN ('CREATE EXTENSION')
   EXECUTE FUNCTION extensions.grant_pg_net_access();


--
-- Name: pgrst_ddl_watch; Type: EVENT TRIGGER; Schema: -; Owner: -
--

CREATE EVENT TRIGGER pgrst_ddl_watch ON ddl_command_end
   EXECUTE FUNCTION extensions.pgrst_ddl_watch();


--
-- Name: pgrst_drop_watch; Type: EVENT TRIGGER; Schema: -; Owner: -
--

CREATE EVENT TRIGGER pgrst_drop_watch ON sql_drop
   EXECUTE FUNCTION extensions.pgrst_drop_watch();


--
-- PostgreSQL database dump complete
--

\unrestrict 74o3Y67QMXakm27qPCoVobYhTJOfnL8JhEkTDFQOQw5zwvMtFGhG6yx20KzOd62

