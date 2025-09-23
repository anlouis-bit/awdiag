--
-- PostgreSQL database dump
--

\restrict FTcgkiv1WLcbRqUnHGmAZaxwqF1dHy89Yhxq2zHefdkqGQc0fhGTfzVatJvwya2

-- Dumped from database version 17.4
-- Dumped by pg_dump version 17.6 (Ubuntu 17.6-1.pgdg24.04+1)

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
-- Name: auth; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA auth;


ALTER SCHEMA auth OWNER TO supabase_admin;

--
-- Name: extensions; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA extensions;


ALTER SCHEMA extensions OWNER TO postgres;

--
-- Name: graphql; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA graphql;


ALTER SCHEMA graphql OWNER TO supabase_admin;

--
-- Name: graphql_public; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA graphql_public;


ALTER SCHEMA graphql_public OWNER TO supabase_admin;

--
-- Name: pgbouncer; Type: SCHEMA; Schema: -; Owner: pgbouncer
--

CREATE SCHEMA pgbouncer;


ALTER SCHEMA pgbouncer OWNER TO pgbouncer;

--
-- Name: realtime; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA realtime;


ALTER SCHEMA realtime OWNER TO supabase_admin;

--
-- Name: storage; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA storage;


ALTER SCHEMA storage OWNER TO supabase_admin;

--
-- Name: supabase_migrations; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA supabase_migrations;


ALTER SCHEMA supabase_migrations OWNER TO postgres;

--
-- Name: vault; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA vault;


ALTER SCHEMA vault OWNER TO supabase_admin;

--
-- Name: pg_graphql; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_graphql WITH SCHEMA graphql;


--
-- Name: EXTENSION pg_graphql; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pg_graphql IS 'pg_graphql: GraphQL support';


--
-- Name: pg_stat_statements; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_stat_statements WITH SCHEMA extensions;


--
-- Name: EXTENSION pg_stat_statements; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pg_stat_statements IS 'track planning and execution statistics of all SQL statements executed';


--
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA extensions;


--
-- Name: EXTENSION pgcrypto; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pgcrypto IS 'cryptographic functions';


--
-- Name: supabase_vault; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS supabase_vault WITH SCHEMA vault;


--
-- Name: EXTENSION supabase_vault; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION supabase_vault IS 'Supabase Vault Extension';


--
-- Name: uuid-ossp; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA extensions;


--
-- Name: EXTENSION "uuid-ossp"; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION "uuid-ossp" IS 'generate universally unique identifiers (UUIDs)';


--
-- Name: aal_level; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.aal_level AS ENUM (
    'aal1',
    'aal2',
    'aal3'
);


ALTER TYPE auth.aal_level OWNER TO supabase_auth_admin;

--
-- Name: code_challenge_method; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.code_challenge_method AS ENUM (
    's256',
    'plain'
);


ALTER TYPE auth.code_challenge_method OWNER TO supabase_auth_admin;

--
-- Name: factor_status; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.factor_status AS ENUM (
    'unverified',
    'verified'
);


ALTER TYPE auth.factor_status OWNER TO supabase_auth_admin;

--
-- Name: factor_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.factor_type AS ENUM (
    'totp',
    'webauthn',
    'phone'
);


ALTER TYPE auth.factor_type OWNER TO supabase_auth_admin;

--
-- Name: oauth_registration_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_registration_type AS ENUM (
    'dynamic',
    'manual'
);


ALTER TYPE auth.oauth_registration_type OWNER TO supabase_auth_admin;

--
-- Name: one_time_token_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.one_time_token_type AS ENUM (
    'confirmation_token',
    'reauthentication_token',
    'recovery_token',
    'email_change_token_new',
    'email_change_token_current',
    'phone_change_token'
);


ALTER TYPE auth.one_time_token_type OWNER TO supabase_auth_admin;

--
-- Name: action; Type: TYPE; Schema: realtime; Owner: supabase_admin
--

CREATE TYPE realtime.action AS ENUM (
    'INSERT',
    'UPDATE',
    'DELETE',
    'TRUNCATE',
    'ERROR'
);


ALTER TYPE realtime.action OWNER TO supabase_admin;

--
-- Name: equality_op; Type: TYPE; Schema: realtime; Owner: supabase_admin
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


ALTER TYPE realtime.equality_op OWNER TO supabase_admin;

--
-- Name: user_defined_filter; Type: TYPE; Schema: realtime; Owner: supabase_admin
--

CREATE TYPE realtime.user_defined_filter AS (
	column_name text,
	op realtime.equality_op,
	value text
);


ALTER TYPE realtime.user_defined_filter OWNER TO supabase_admin;

--
-- Name: wal_column; Type: TYPE; Schema: realtime; Owner: supabase_admin
--

CREATE TYPE realtime.wal_column AS (
	name text,
	type_name text,
	type_oid oid,
	value jsonb,
	is_pkey boolean,
	is_selectable boolean
);


ALTER TYPE realtime.wal_column OWNER TO supabase_admin;

--
-- Name: wal_rls; Type: TYPE; Schema: realtime; Owner: supabase_admin
--

CREATE TYPE realtime.wal_rls AS (
	wal jsonb,
	is_rls_enabled boolean,
	subscription_ids uuid[],
	errors text[]
);


ALTER TYPE realtime.wal_rls OWNER TO supabase_admin;

--
-- Name: buckettype; Type: TYPE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TYPE storage.buckettype AS ENUM (
    'STANDARD',
    'ANALYTICS'
);


ALTER TYPE storage.buckettype OWNER TO supabase_storage_admin;

--
-- Name: email(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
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


ALTER FUNCTION auth.email() OWNER TO supabase_auth_admin;

--
-- Name: FUNCTION email(); Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON FUNCTION auth.email() IS 'Deprecated. Use auth.jwt() -> ''email'' instead.';


--
-- Name: jwt(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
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


ALTER FUNCTION auth.jwt() OWNER TO supabase_auth_admin;

--
-- Name: role(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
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


ALTER FUNCTION auth.role() OWNER TO supabase_auth_admin;

--
-- Name: FUNCTION role(); Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON FUNCTION auth.role() IS 'Deprecated. Use auth.jwt() -> ''role'' instead.';


--
-- Name: uid(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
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


ALTER FUNCTION auth.uid() OWNER TO supabase_auth_admin;

--
-- Name: FUNCTION uid(); Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON FUNCTION auth.uid() IS 'Deprecated. Use auth.jwt() -> ''sub'' instead.';


--
-- Name: grant_pg_cron_access(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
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


ALTER FUNCTION extensions.grant_pg_cron_access() OWNER TO supabase_admin;

--
-- Name: FUNCTION grant_pg_cron_access(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.grant_pg_cron_access() IS 'Grants access to pg_cron';


--
-- Name: grant_pg_graphql_access(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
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


ALTER FUNCTION extensions.grant_pg_graphql_access() OWNER TO supabase_admin;

--
-- Name: FUNCTION grant_pg_graphql_access(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.grant_pg_graphql_access() IS 'Grants access to pg_graphql';


--
-- Name: grant_pg_net_access(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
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


ALTER FUNCTION extensions.grant_pg_net_access() OWNER TO supabase_admin;

--
-- Name: FUNCTION grant_pg_net_access(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.grant_pg_net_access() IS 'Grants access to pg_net';


--
-- Name: pgrst_ddl_watch(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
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


ALTER FUNCTION extensions.pgrst_ddl_watch() OWNER TO supabase_admin;

--
-- Name: pgrst_drop_watch(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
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


ALTER FUNCTION extensions.pgrst_drop_watch() OWNER TO supabase_admin;

--
-- Name: set_graphql_placeholder(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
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


ALTER FUNCTION extensions.set_graphql_placeholder() OWNER TO supabase_admin;

--
-- Name: FUNCTION set_graphql_placeholder(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.set_graphql_placeholder() IS 'Reintroduces placeholder function for graphql_public.graphql';


--
-- Name: get_auth(text); Type: FUNCTION; Schema: pgbouncer; Owner: supabase_admin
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


ALTER FUNCTION pgbouncer.get_auth(p_usename text) OWNER TO supabase_admin;

--
-- Name: _slugify(text); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public._slugify(txt text) RETURNS text
    LANGUAGE sql IMMUTABLE
    AS $$
  select regexp_replace(lower(coalesce(txt,'')), '[^a-z0-9]+', '-', 'g')
$$;


ALTER FUNCTION public._slugify(txt text) OWNER TO postgres;

--
-- Name: calculate_billing_tokens_remaining(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.calculate_billing_tokens_remaining() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.tokens_remaining = NEW.tokens_allocated - NEW.tokens_used + NEW.rollover_tokens;
    RETURN NEW;
END;
$$;


ALTER FUNCTION public.calculate_billing_tokens_remaining() OWNER TO postgres;

--
-- Name: calculate_content_history_word_count(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.calculate_content_history_word_count() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.word_count = array_length(regexp_split_to_array(trim(NEW.content), '\s+'), 1);
    RETURN NEW;
END;
$$;


ALTER FUNCTION public.calculate_content_history_word_count() OWNER TO postgres;

--
-- Name: calculate_drafts_word_count(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.calculate_drafts_word_count() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.word_count = array_length(regexp_split_to_array(trim(NEW.content), '\s+'), 1);
    RETURN NEW;
END;
$$;


ALTER FUNCTION public.calculate_drafts_word_count() OWNER TO postgres;

--
-- Name: calculate_engagement_score(integer, integer, numeric); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.calculate_engagement_score(p_time_spent integer, p_actions_performed integer, p_completion_rate numeric) OWNER TO postgres;

--
-- Name: calculate_next_rotation_date(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.calculate_next_rotation_date() OWNER TO postgres;

--
-- Name: calculate_report_generation_duration(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.calculate_report_generation_duration() OWNER TO postgres;

--
-- Name: calculate_template_success_rate(uuid); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.calculate_template_success_rate(p_template_id uuid) OWNER TO postgres;

--
-- Name: check_api_rate_limit(uuid); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.check_api_rate_limit(p_integration_id uuid) OWNER TO postgres;

--
-- Name: check_api_rate_limit(uuid, character varying); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.check_api_rate_limit(p_key_id uuid, p_request_type character varying) OWNER TO postgres;

--
-- Name: cleanup_expired_audit_logs(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.cleanup_expired_audit_logs() OWNER TO postgres;

--
-- Name: cleanup_expired_content(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.cleanup_expired_content() OWNER TO postgres;

--
-- Name: create_sample_content(uuid); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.create_sample_content(p_user_id uuid) OWNER TO postgres;

--
-- Name: delete_expired_content(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.delete_expired_content() RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
  DELETE FROM public.content_drafts 
  WHERE expires_at < NOW();
END;
$$;


ALTER FUNCTION public.delete_expired_content() OWNER TO postgres;

--
-- Name: generate_api_key_hash(text, text); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.generate_api_key_hash(p_api_key text, p_salt text) OWNER TO postgres;

--
-- Name: get_api_key_statistics(uuid); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_api_key_statistics(p_user_id uuid) OWNER TO postgres;

--
-- Name: get_config_by_category_v2(character varying, character varying); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_config_by_category_v2(category_param character varying, env_param character varying) OWNER TO postgres;

--
-- Name: get_config_json_v2(character varying, jsonb); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_config_json_v2(config_key_param character varying, default_value jsonb) OWNER TO postgres;

--
-- Name: get_config_value_v2(character varying); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_config_value_v2(config_key_param character varying) OWNER TO postgres;

--
-- Name: get_next_report_run_time(character varying, timestamp with time zone); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_next_report_run_time(p_frequency character varying, p_last_run timestamp with time zone) OWNER TO postgres;

--
-- Name: get_report_statistics(uuid); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_report_statistics(p_user_id uuid) OWNER TO postgres;

--
-- Name: get_reports_due_for_generation(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_reports_due_for_generation() OWNER TO postgres;

--
-- Name: get_resource_audit_trail(character varying, uuid, timestamp with time zone, timestamp with time zone); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_resource_audit_trail(p_resource_type character varying, p_resource_id uuid, p_start_date timestamp with time zone, p_end_date timestamp with time zone) OWNER TO postgres;

--
-- Name: get_token_limit_for_plan(text); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_token_limit_for_plan(plan_type text) OWNER TO postgres;

--
-- Name: get_unread_notification_count(uuid); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_unread_notification_count(p_user_id uuid) OWNER TO postgres;

--
-- Name: get_user_activity_summary(uuid, integer); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.get_user_activity_summary(p_user_id uuid, p_days integer) OWNER TO postgres;

--
-- Name: handle_new_user(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.handle_new_user() OWNER TO postgres;

--
-- Name: handle_updated_at(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.handle_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$;


ALTER FUNCTION public.handle_updated_at() OWNER TO postgres;

--
-- Name: increment_api_calls(uuid); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.increment_api_calls(p_integration_id uuid) OWNER TO postgres;

--
-- Name: increment_api_usage(uuid, integer, integer); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.increment_api_usage(p_key_id uuid, p_requests integer, p_tokens integer) OWNER TO postgres;

--
-- Name: increment_report_download_count(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.increment_report_download_count() OWNER TO postgres;

--
-- Name: is_feature_enabled_v2(character varying); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.is_feature_enabled_v2(feature_name character varying) OWNER TO postgres;

--
-- Name: log_content_event(character varying, uuid, character varying, uuid, character varying, text, jsonb, jsonb, text); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.log_content_event(p_event_type character varying, p_user_id uuid, p_resource_type character varying, p_resource_id uuid, p_resource_name character varying, p_event_description text, p_old_values jsonb, p_new_values jsonb, p_change_summary text) OWNER TO postgres;

--
-- Name: log_security_event(character varying, text, character varying, uuid, inet, jsonb, text); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.log_security_event(p_event_type character varying, p_event_description text, p_event_severity character varying, p_user_id uuid, p_ip_address inet, p_event_details jsonb, p_stack_trace text) OWNER TO postgres;

--
-- Name: log_user_auth_event(character varying, uuid, text, inet, text, jsonb); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.log_user_auth_event(p_event_type character varying, p_user_id uuid, p_event_description text, p_ip_address inet, p_user_agent text, p_event_details jsonb) OWNER TO postgres;

--
-- Name: mark_notifications_read(uuid, uuid[]); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.mark_notifications_read(p_user_id uuid, p_notification_ids uuid[]) OWNER TO postgres;

--
-- Name: reset_monthly_api_usage(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.reset_monthly_api_usage() OWNER TO postgres;

--
-- Name: rotate_api_key(uuid, text, uuid); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.rotate_api_key(p_key_id uuid, p_new_api_key text, p_rotated_by uuid) OWNER TO postgres;

--
-- Name: save_generated_content(uuid, text, text, text, text, text, text, jsonb, jsonb, text[]); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.save_generated_content(p_user_id uuid, p_title text, p_content_type text, p_topic text, p_main_content text, p_audience text, p_goal text, p_sections jsonb, p_generation_config jsonb, p_tags text[]) OWNER TO postgres;

--
-- Name: set_file_name(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.set_file_name() OWNER TO postgres;

--
-- Name: set_usage_window(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.set_usage_window() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  NEW.usage_window := to_char(NEW.created_at, 'YYYY-MM');
  RETURN NEW;
END;
$$;


ALTER FUNCTION public.set_usage_window() OWNER TO postgres;

--
-- Name: test_integration_connection(uuid); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.test_integration_connection(p_integration_id uuid) OWNER TO postgres;

--
-- Name: track_system_config_changes_v2(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.track_system_config_changes_v2() OWNER TO postgres;

--
-- Name: update_analytics_updated_at(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.update_analytics_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


ALTER FUNCTION public.update_analytics_updated_at() OWNER TO postgres;

--
-- Name: update_api_keys_updated_at(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.update_api_keys_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


ALTER FUNCTION public.update_api_keys_updated_at() OWNER TO postgres;

--
-- Name: update_audit_logs_updated_at(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.update_audit_logs_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


ALTER FUNCTION public.update_audit_logs_updated_at() OWNER TO postgres;

--
-- Name: update_autowriter_usage_updated_at(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.update_autowriter_usage_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


ALTER FUNCTION public.update_autowriter_usage_updated_at() OWNER TO postgres;

--
-- Name: update_billing_periods_updated_at(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.update_billing_periods_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


ALTER FUNCTION public.update_billing_periods_updated_at() OWNER TO postgres;

--
-- Name: update_config_with_audit_v2(character varying, text, uuid, text, character varying); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.update_config_with_audit_v2(config_key_param character varying, new_value text, user_id uuid, change_reason_param text, ticket_param character varying) OWNER TO postgres;

--
-- Name: update_content_draft(uuid, uuid, boolean, text, jsonb); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.update_content_draft(p_draft_id uuid, p_user_id uuid, p_create_version boolean, p_main_content text, p_sections jsonb) OWNER TO postgres;

--
-- Name: update_content_history_updated_at(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.update_content_history_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


ALTER FUNCTION public.update_content_history_updated_at() OWNER TO postgres;

--
-- Name: update_content_search_vector(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.update_content_search_vector() OWNER TO postgres;

--
-- Name: update_drafts_updated_at(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.update_drafts_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


ALTER FUNCTION public.update_drafts_updated_at() OWNER TO postgres;

--
-- Name: update_integration_updated_at(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.update_integration_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


ALTER FUNCTION public.update_integration_updated_at() OWNER TO postgres;

--
-- Name: update_notification_read_status(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.update_notification_read_status() OWNER TO postgres;

--
-- Name: update_reports_updated_at(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.update_reports_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


ALTER FUNCTION public.update_reports_updated_at() OWNER TO postgres;

--
-- Name: update_system_config_updated_at_v2(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.update_system_config_updated_at_v2() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


ALTER FUNCTION public.update_system_config_updated_at_v2() OWNER TO postgres;

--
-- Name: update_templates_updated_at(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.update_templates_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


ALTER FUNCTION public.update_templates_updated_at() OWNER TO postgres;

--
-- Name: update_updated_at_column(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.update_updated_at_column() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


ALTER FUNCTION public.update_updated_at_column() OWNER TO postgres;

--
-- Name: validate_api_key(text, inet[], inet); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.validate_api_key(p_api_key_hash text, p_allowed_ips inet[], p_client_ip inet) OWNER TO postgres;

--
-- Name: validate_api_key_permissions(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.validate_api_key_permissions() OWNER TO postgres;

--
-- Name: validate_audit_log_data(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.validate_audit_log_data() OWNER TO postgres;

--
-- Name: validate_report_schedule(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.validate_report_schedule() OWNER TO postgres;

--
-- Name: validate_system_config_value_v2(); Type: FUNCTION; Schema: public; Owner: postgres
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


ALTER FUNCTION public.validate_system_config_value_v2() OWNER TO postgres;

--
-- Name: apply_rls(jsonb, integer); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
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


ALTER FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) OWNER TO supabase_admin;

--
-- Name: broadcast_changes(text, text, text, text, text, record, record, text); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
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


ALTER FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text) OWNER TO supabase_admin;

--
-- Name: build_prepared_statement_sql(text, regclass, realtime.wal_column[]); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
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


ALTER FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) OWNER TO supabase_admin;

--
-- Name: cast(text, regtype); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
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


ALTER FUNCTION realtime."cast"(val text, type_ regtype) OWNER TO supabase_admin;

--
-- Name: check_equality_op(realtime.equality_op, regtype, text, text); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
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


ALTER FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) OWNER TO supabase_admin;

--
-- Name: is_visible_through_filters(realtime.wal_column[], realtime.user_defined_filter[]); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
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


ALTER FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) OWNER TO supabase_admin;

--
-- Name: list_changes(name, name, integer, integer); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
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


ALTER FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) OWNER TO supabase_admin;

--
-- Name: quote_wal2json(regclass); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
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


ALTER FUNCTION realtime.quote_wal2json(entity regclass) OWNER TO supabase_admin;

--
-- Name: send(jsonb, text, text, boolean); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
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


ALTER FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean) OWNER TO supabase_admin;

--
-- Name: subscription_check_filters(); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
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


ALTER FUNCTION realtime.subscription_check_filters() OWNER TO supabase_admin;

--
-- Name: to_regrole(text); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.to_regrole(role_name text) RETURNS regrole
    LANGUAGE sql IMMUTABLE
    AS $$ select role_name::regrole $$;


ALTER FUNCTION realtime.to_regrole(role_name text) OWNER TO supabase_admin;

--
-- Name: topic(); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.topic() RETURNS text
    LANGUAGE sql STABLE
    AS $$
select nullif(current_setting('realtime.topic', true), '')::text;
$$;


ALTER FUNCTION realtime.topic() OWNER TO supabase_realtime_admin;

--
-- Name: add_prefixes(text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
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


ALTER FUNCTION storage.add_prefixes(_bucket_id text, _name text) OWNER TO supabase_storage_admin;

--
-- Name: can_insert_object(text, text, uuid, jsonb); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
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


ALTER FUNCTION storage.can_insert_object(bucketid text, name text, owner uuid, metadata jsonb) OWNER TO supabase_storage_admin;

--
-- Name: delete_prefix(text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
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


ALTER FUNCTION storage.delete_prefix(_bucket_id text, _name text) OWNER TO supabase_storage_admin;

--
-- Name: delete_prefix_hierarchy_trigger(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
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


ALTER FUNCTION storage.delete_prefix_hierarchy_trigger() OWNER TO supabase_storage_admin;

--
-- Name: enforce_bucket_name_length(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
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


ALTER FUNCTION storage.enforce_bucket_name_length() OWNER TO supabase_storage_admin;

--
-- Name: extension(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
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


ALTER FUNCTION storage.extension(name text) OWNER TO supabase_storage_admin;

--
-- Name: filename(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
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


ALTER FUNCTION storage.filename(name text) OWNER TO supabase_storage_admin;

--
-- Name: foldername(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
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


ALTER FUNCTION storage.foldername(name text) OWNER TO supabase_storage_admin;

--
-- Name: get_level(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.get_level(name text) RETURNS integer
    LANGUAGE sql IMMUTABLE STRICT
    AS $$
SELECT array_length(string_to_array("name", '/'), 1);
$$;


ALTER FUNCTION storage.get_level(name text) OWNER TO supabase_storage_admin;

--
-- Name: get_prefix(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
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


ALTER FUNCTION storage.get_prefix(name text) OWNER TO supabase_storage_admin;

--
-- Name: get_prefixes(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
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


ALTER FUNCTION storage.get_prefixes(name text) OWNER TO supabase_storage_admin;

--
-- Name: get_size_by_bucket(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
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


ALTER FUNCTION storage.get_size_by_bucket() OWNER TO supabase_storage_admin;

--
-- Name: list_multipart_uploads_with_delimiter(text, text, text, integer, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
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


ALTER FUNCTION storage.list_multipart_uploads_with_delimiter(bucket_id text, prefix_param text, delimiter_param text, max_keys integer, next_key_token text, next_upload_token text) OWNER TO supabase_storage_admin;

--
-- Name: list_objects_with_delimiter(text, text, text, integer, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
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


ALTER FUNCTION storage.list_objects_with_delimiter(bucket_id text, prefix_param text, delimiter_param text, max_keys integer, start_after text, next_token text) OWNER TO supabase_storage_admin;

--
-- Name: objects_insert_prefix_trigger(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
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


ALTER FUNCTION storage.objects_insert_prefix_trigger() OWNER TO supabase_storage_admin;

--
-- Name: objects_update_prefix_trigger(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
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


ALTER FUNCTION storage.objects_update_prefix_trigger() OWNER TO supabase_storage_admin;

--
-- Name: operation(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.operation() RETURNS text
    LANGUAGE plpgsql STABLE
    AS $$
BEGIN
    RETURN current_setting('storage.operation', true);
END;
$$;


ALTER FUNCTION storage.operation() OWNER TO supabase_storage_admin;

--
-- Name: prefixes_insert_trigger(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.prefixes_insert_trigger() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    PERFORM "storage"."add_prefixes"(NEW."bucket_id", NEW."name");
    RETURN NEW;
END;
$$;


ALTER FUNCTION storage.prefixes_insert_trigger() OWNER TO supabase_storage_admin;

--
-- Name: search(text, text, integer, integer, integer, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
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


ALTER FUNCTION storage.search(prefix text, bucketname text, limits integer, levels integer, offsets integer, search text, sortcolumn text, sortorder text) OWNER TO supabase_storage_admin;

--
-- Name: search_legacy_v1(text, text, integer, integer, integer, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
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


ALTER FUNCTION storage.search_legacy_v1(prefix text, bucketname text, limits integer, levels integer, offsets integer, search text, sortcolumn text, sortorder text) OWNER TO supabase_storage_admin;

--
-- Name: search_v1_optimised(text, text, integer, integer, integer, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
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


ALTER FUNCTION storage.search_v1_optimised(prefix text, bucketname text, limits integer, levels integer, offsets integer, search text, sortcolumn text, sortorder text) OWNER TO supabase_storage_admin;

--
-- Name: search_v2(text, text, integer, integer, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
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


ALTER FUNCTION storage.search_v2(prefix text, bucket_name text, limits integer, levels integer, start_after text) OWNER TO supabase_storage_admin;

--
-- Name: update_updated_at_column(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.update_updated_at_column() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = now();
    RETURN NEW; 
END;
$$;


ALTER FUNCTION storage.update_updated_at_column() OWNER TO supabase_storage_admin;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: audit_log_entries; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.audit_log_entries (
    instance_id uuid,
    id uuid NOT NULL,
    payload json,
    created_at timestamp with time zone,
    ip_address character varying(64) DEFAULT ''::character varying NOT NULL
);


ALTER TABLE auth.audit_log_entries OWNER TO supabase_auth_admin;

--
-- Name: TABLE audit_log_entries; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.audit_log_entries IS 'Auth: Audit trail for user actions.';


--
-- Name: flow_state; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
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


ALTER TABLE auth.flow_state OWNER TO supabase_auth_admin;

--
-- Name: TABLE flow_state; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.flow_state IS 'stores metadata for pkce logins';


--
-- Name: identities; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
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


ALTER TABLE auth.identities OWNER TO supabase_auth_admin;

--
-- Name: TABLE identities; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.identities IS 'Auth: Stores identities associated to a user.';


--
-- Name: COLUMN identities.email; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.identities.email IS 'Auth: Email is a generated column that references the optional email property in the identity_data';


--
-- Name: instances; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.instances (
    id uuid NOT NULL,
    uuid uuid,
    raw_base_config text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone
);


ALTER TABLE auth.instances OWNER TO supabase_auth_admin;

--
-- Name: TABLE instances; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.instances IS 'Auth: Manages users across multiple sites.';


--
-- Name: mfa_amr_claims; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.mfa_amr_claims (
    session_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    authentication_method text NOT NULL,
    id uuid NOT NULL
);


ALTER TABLE auth.mfa_amr_claims OWNER TO supabase_auth_admin;

--
-- Name: TABLE mfa_amr_claims; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.mfa_amr_claims IS 'auth: stores authenticator method reference claims for multi factor authentication';


--
-- Name: mfa_challenges; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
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


ALTER TABLE auth.mfa_challenges OWNER TO supabase_auth_admin;

--
-- Name: TABLE mfa_challenges; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.mfa_challenges IS 'auth: stores metadata about challenge requests made';


--
-- Name: mfa_factors; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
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


ALTER TABLE auth.mfa_factors OWNER TO supabase_auth_admin;

--
-- Name: TABLE mfa_factors; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.mfa_factors IS 'auth: stores metadata about factors';


--
-- Name: oauth_clients; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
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


ALTER TABLE auth.oauth_clients OWNER TO supabase_auth_admin;

--
-- Name: one_time_tokens; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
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


ALTER TABLE auth.one_time_tokens OWNER TO supabase_auth_admin;

--
-- Name: refresh_tokens; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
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


ALTER TABLE auth.refresh_tokens OWNER TO supabase_auth_admin;

--
-- Name: TABLE refresh_tokens; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.refresh_tokens IS 'Auth: Store of tokens used to refresh JWT tokens once they expire.';


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE; Schema: auth; Owner: supabase_auth_admin
--

CREATE SEQUENCE auth.refresh_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE auth.refresh_tokens_id_seq OWNER TO supabase_auth_admin;

--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: auth; Owner: supabase_auth_admin
--

ALTER SEQUENCE auth.refresh_tokens_id_seq OWNED BY auth.refresh_tokens.id;


--
-- Name: saml_providers; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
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


ALTER TABLE auth.saml_providers OWNER TO supabase_auth_admin;

--
-- Name: TABLE saml_providers; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.saml_providers IS 'Auth: Manages SAML Identity Provider connections.';


--
-- Name: saml_relay_states; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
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


ALTER TABLE auth.saml_relay_states OWNER TO supabase_auth_admin;

--
-- Name: TABLE saml_relay_states; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.saml_relay_states IS 'Auth: Contains SAML Relay State information for each Service Provider initiated login.';


--
-- Name: schema_migrations; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.schema_migrations (
    version character varying(255) NOT NULL
);


ALTER TABLE auth.schema_migrations OWNER TO supabase_auth_admin;

--
-- Name: TABLE schema_migrations; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.schema_migrations IS 'Auth: Manages updates to the auth system.';


--
-- Name: sessions; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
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


ALTER TABLE auth.sessions OWNER TO supabase_auth_admin;

--
-- Name: TABLE sessions; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.sessions IS 'Auth: Stores session data associated to a user.';


--
-- Name: COLUMN sessions.not_after; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sessions.not_after IS 'Auth: Not after is a nullable column that contains a timestamp after which the session should be regarded as expired.';


--
-- Name: sso_domains; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.sso_domains (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    domain text NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    CONSTRAINT "domain not empty" CHECK ((char_length(domain) > 0))
);


ALTER TABLE auth.sso_domains OWNER TO supabase_auth_admin;

--
-- Name: TABLE sso_domains; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.sso_domains IS 'Auth: Manages SSO email address domain mapping to an SSO Identity Provider.';


--
-- Name: sso_providers; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.sso_providers (
    id uuid NOT NULL,
    resource_id text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    disabled boolean,
    CONSTRAINT "resource_id not empty" CHECK (((resource_id = NULL::text) OR (char_length(resource_id) > 0)))
);


ALTER TABLE auth.sso_providers OWNER TO supabase_auth_admin;

--
-- Name: TABLE sso_providers; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.sso_providers IS 'Auth: Manages SSO identity provider information; see saml_providers for SAML.';


--
-- Name: COLUMN sso_providers.resource_id; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sso_providers.resource_id IS 'Auth: Uniquely identifies a SSO provider according to a user-chosen resource ID (case insensitive), useful in infrastructure as code.';


--
-- Name: users; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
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


ALTER TABLE auth.users OWNER TO supabase_auth_admin;

--
-- Name: TABLE users; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.users IS 'Auth: Stores user login data within a secure schema.';


--
-- Name: COLUMN users.is_sso_user; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.users.is_sso_user IS 'Auth: Set this column to true when the account comes from SSO. These accounts can have duplicate emails.';


--
-- Name: accounts; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.accounts OWNER TO postgres;

--
-- Name: analytics; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.analytics OWNER TO postgres;

--
-- Name: api_keys; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.api_keys OWNER TO postgres;

--
-- Name: audit_logs; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.audit_logs OWNER TO postgres;

--
-- Name: autowriter_usage; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.autowriter_usage OWNER TO postgres;

--
-- Name: billing_periods; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.billing_periods OWNER TO postgres;

--
-- Name: content_downloads; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.content_downloads OWNER TO postgres;

--
-- Name: content_drafts; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.content_drafts OWNER TO postgres;

--
-- Name: content_history; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.content_history OWNER TO postgres;

--
-- Name: user_profiles; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.user_profiles OWNER TO postgres;

--
-- Name: content_reminder_queue; Type: VIEW; Schema: public; Owner: postgres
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


ALTER VIEW public.content_reminder_queue OWNER TO postgres;

--
-- Name: content_sections; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.content_sections OWNER TO postgres;

--
-- Name: download_tokens; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.download_tokens (
    token text NOT NULL,
    file_path text NOT NULL,
    expires_at timestamp with time zone DEFAULT now()
);


ALTER TABLE public.download_tokens OWNER TO postgres;

--
-- Name: downloads; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.downloads OWNER TO postgres;

--
-- Name: drafts; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.drafts OWNER TO postgres;

--
-- Name: email_reminders; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.email_reminders OWNER TO postgres;

--
-- Name: generated_content; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.generated_content OWNER TO postgres;

--
-- Name: generated_content_files; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.generated_content_files OWNER TO postgres;

--
-- Name: integration_logs; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.integration_logs OWNER TO postgres;

--
-- Name: integrations; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.integrations OWNER TO postgres;

--
-- Name: notification_preferences; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.notification_preferences OWNER TO postgres;

--
-- Name: notifications; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.notifications OWNER TO postgres;

--
-- Name: reports; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.reports OWNER TO postgres;

--
-- Name: sessions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sessions (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    session_token text NOT NULL,
    user_id uuid NOT NULL,
    expires timestamp with time zone NOT NULL,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now()
);


ALTER TABLE public.sessions OWNER TO postgres;

--
-- Name: system_config; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.system_config OWNER TO postgres;

--
-- Name: templates_categories; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.templates_categories OWNER TO postgres;

--
-- Name: template_performance; Type: VIEW; Schema: public; Owner: postgres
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


ALTER VIEW public.template_performance OWNER TO postgres;

--
-- Name: token_usage; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.token_usage OWNER TO postgres;

--
-- Name: user_drafts_summary; Type: VIEW; Schema: public; Owner: postgres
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


ALTER VIEW public.user_drafts_summary OWNER TO postgres;

--
-- Name: user_tokens; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.user_tokens OWNER TO postgres;

--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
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


ALTER TABLE public.users OWNER TO postgres;

--
-- Name: verification_tokens; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.verification_tokens (
    identifier text NOT NULL,
    token text NOT NULL,
    expires timestamp with time zone NOT NULL,
    created_at timestamp with time zone DEFAULT now()
);


ALTER TABLE public.verification_tokens OWNER TO postgres;

--
-- Name: messages; Type: TABLE; Schema: realtime; Owner: supabase_realtime_admin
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


ALTER TABLE realtime.messages OWNER TO supabase_realtime_admin;

--
-- Name: schema_migrations; Type: TABLE; Schema: realtime; Owner: supabase_admin
--

CREATE TABLE realtime.schema_migrations (
    version bigint NOT NULL,
    inserted_at timestamp(0) without time zone
);


ALTER TABLE realtime.schema_migrations OWNER TO supabase_admin;

--
-- Name: subscription; Type: TABLE; Schema: realtime; Owner: supabase_admin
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


ALTER TABLE realtime.subscription OWNER TO supabase_admin;

--
-- Name: subscription_id_seq; Type: SEQUENCE; Schema: realtime; Owner: supabase_admin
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
-- Name: buckets; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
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


ALTER TABLE storage.buckets OWNER TO supabase_storage_admin;

--
-- Name: COLUMN buckets.owner; Type: COMMENT; Schema: storage; Owner: supabase_storage_admin
--

COMMENT ON COLUMN storage.buckets.owner IS 'Field is deprecated, use owner_id instead';


--
-- Name: buckets_analytics; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.buckets_analytics (
    id text NOT NULL,
    type storage.buckettype DEFAULT 'ANALYTICS'::storage.buckettype NOT NULL,
    format text DEFAULT 'ICEBERG'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE storage.buckets_analytics OWNER TO supabase_storage_admin;

--
-- Name: migrations; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.migrations (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    hash character varying(40) NOT NULL,
    executed_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE storage.migrations OWNER TO supabase_storage_admin;

--
-- Name: objects; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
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


ALTER TABLE storage.objects OWNER TO supabase_storage_admin;

--
-- Name: COLUMN objects.owner; Type: COMMENT; Schema: storage; Owner: supabase_storage_admin
--

COMMENT ON COLUMN storage.objects.owner IS 'Field is deprecated, use owner_id instead';


--
-- Name: prefixes; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.prefixes (
    bucket_id text NOT NULL,
    name text NOT NULL COLLATE pg_catalog."C",
    level integer GENERATED ALWAYS AS (storage.get_level(name)) STORED NOT NULL,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now()
);


ALTER TABLE storage.prefixes OWNER TO supabase_storage_admin;

--
-- Name: s3_multipart_uploads; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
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


ALTER TABLE storage.s3_multipart_uploads OWNER TO supabase_storage_admin;

--
-- Name: s3_multipart_uploads_parts; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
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


ALTER TABLE storage.s3_multipart_uploads_parts OWNER TO supabase_storage_admin;

--
-- Name: schema_migrations; Type: TABLE; Schema: supabase_migrations; Owner: postgres
--

CREATE TABLE supabase_migrations.schema_migrations (
    version text NOT NULL,
    statements text[],
    name text
);


ALTER TABLE supabase_migrations.schema_migrations OWNER TO postgres;

--
-- Name: seed_files; Type: TABLE; Schema: supabase_migrations; Owner: postgres
--

CREATE TABLE supabase_migrations.seed_files (
    path text NOT NULL,
    hash text NOT NULL
);


ALTER TABLE supabase_migrations.seed_files OWNER TO postgres;

--
-- Name: refresh_tokens id; Type: DEFAULT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens ALTER COLUMN id SET DEFAULT nextval('auth.refresh_tokens_id_seq'::regclass);


--
-- Data for Name: audit_log_entries; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.audit_log_entries (instance_id, id, payload, created_at, ip_address) FROM stdin;
00000000-0000-0000-0000-000000000000	0adff20d-e947-4140-a8c6-3b37c6df17c1	{"action":"user_confirmation_requested","actor_id":"89adee60-4455-4266-9915-132f6bb12cd5","actor_username":"anlois5@gmail.com","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-18 03:12:03.145275+00	
00000000-0000-0000-0000-000000000000	b06a3b4c-a0e6-400d-bb1b-49ab2289ec2d	{"action":"user_confirmation_requested","actor_id":"b85b4977-336d-490f-a516-c08a0179ee4b","actor_username":"anlouis@hotmail.com","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-19 00:10:51.865511+00	
00000000-0000-0000-0000-000000000000	1ab909d7-8d02-4966-a4b9-dfcf2924b59e	{"action":"user_signedup","actor_id":"b85b4977-336d-490f-a516-c08a0179ee4b","actor_username":"anlouis@hotmail.com","actor_via_sso":false,"log_type":"team","traits":{"provider":"email"}}	2025-08-19 00:12:09.008094+00	
00000000-0000-0000-0000-000000000000	d964fe68-6ebc-486e-b8d4-5060667f2759	{"action":"user_recovery_requested","actor_id":"b85b4977-336d-490f-a516-c08a0179ee4b","actor_username":"anlouis@hotmail.com","actor_via_sso":false,"log_type":"user"}	2025-08-19 00:13:02.029288+00	
00000000-0000-0000-0000-000000000000	0d583042-32a3-433b-927b-4aaed59235cb	{"action":"login","actor_id":"b85b4977-336d-490f-a516-c08a0179ee4b","actor_username":"anlouis@hotmail.com","actor_via_sso":false,"log_type":"account"}	2025-08-19 00:13:33.169139+00	
00000000-0000-0000-0000-000000000000	dee02aa7-f8d5-454d-9b0f-44960cf5507e	{"action":"user_recovery_requested","actor_id":"b85b4977-336d-490f-a516-c08a0179ee4b","actor_username":"anlouis@hotmail.com","actor_via_sso":false,"log_type":"user"}	2025-08-19 00:14:33.050293+00	
00000000-0000-0000-0000-000000000000	a99c32d3-482c-4fc4-b518-a40d5c417d11	{"action":"user_recovery_requested","actor_id":"b85b4977-336d-490f-a516-c08a0179ee4b","actor_username":"anlouis@hotmail.com","actor_via_sso":false,"log_type":"user"}	2025-08-19 00:16:28.265266+00	
00000000-0000-0000-0000-000000000000	93a766d8-8561-4dd1-b5f3-17894be6f3bc	{"action":"login","actor_id":"b85b4977-336d-490f-a516-c08a0179ee4b","actor_username":"anlouis@hotmail.com","actor_via_sso":false,"log_type":"account"}	2025-08-19 00:26:49.179422+00	
00000000-0000-0000-0000-000000000000	28ec6292-cabc-4de9-b21b-27382bc93dc9	{"action":"user_deleted","actor_id":"00000000-0000-0000-0000-000000000000","actor_username":"service_role","actor_via_sso":false,"log_type":"team","traits":{"user_email":"anlois5@gmail.com","user_id":"89adee60-4455-4266-9915-132f6bb12cd5","user_phone":""}}	2025-08-19 01:27:00.872495+00	
00000000-0000-0000-0000-000000000000	7a72cac8-559e-4867-8a58-8876555815d5	{"action":"user_confirmation_requested","actor_id":"98593426-f587-469e-81ae-7b13a879fc9a","actor_username":"anlouis5@gmail.com","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-19 01:27:17.903173+00	
00000000-0000-0000-0000-000000000000	874054ba-5a9a-4c0d-80af-c4678779018d	{"action":"user_signedup","actor_id":"98593426-f587-469e-81ae-7b13a879fc9a","actor_username":"anlouis5@gmail.com","actor_via_sso":false,"log_type":"team","traits":{"provider":"email"}}	2025-08-19 01:27:51.52219+00	
00000000-0000-0000-0000-000000000000	14b24231-ffdc-449f-8caa-3325ba01f1bf	{"action":"user_recovery_requested","actor_id":"98593426-f587-469e-81ae-7b13a879fc9a","actor_username":"anlouis5@gmail.com","actor_via_sso":false,"log_type":"user"}	2025-08-19 01:28:17.981909+00	
00000000-0000-0000-0000-000000000000	51630611-a1bb-439e-a83d-6540e9be18e3	{"action":"login","actor_id":"98593426-f587-469e-81ae-7b13a879fc9a","actor_username":"anlouis5@gmail.com","actor_via_sso":false,"log_type":"account"}	2025-08-19 01:28:42.900762+00	
00000000-0000-0000-0000-000000000000	ae7bafd0-ea18-443f-8552-5663feaeeb40	{"action":"user_confirmation_requested","actor_id":"b1bf8992-7f83-4b11-a960-a9c9dc493dcb","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-19 01:29:55.371783+00	
00000000-0000-0000-0000-000000000000	d7468b75-1148-4e77-9406-9aec88d01d57	{"action":"user_signedup","actor_id":"b1bf8992-7f83-4b11-a960-a9c9dc493dcb","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"team","traits":{"provider":"email"}}	2025-08-19 01:30:09.54622+00	
00000000-0000-0000-0000-000000000000	d646350f-a52a-4e0b-8a66-9fcb9d7fe26d	{"action":"user_confirmation_requested","actor_id":"23190261-3430-4d95-b7dc-100c42e6f419","actor_username":"anlouis2@gmail.com","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-19 01:39:12.767493+00	
00000000-0000-0000-0000-000000000000	41147c8b-44fd-4a98-98f1-7ca6e11c108e	{"action":"user_deleted","actor_id":"00000000-0000-0000-0000-000000000000","actor_username":"service_role","actor_via_sso":false,"log_type":"team","traits":{"user_email":"support@autowriter.pro","user_id":"b1bf8992-7f83-4b11-a960-a9c9dc493dcb","user_phone":""}}	2025-08-19 01:40:33.429115+00	
00000000-0000-0000-0000-000000000000	15ceba25-97e9-4e29-a3db-fa045da297cf	{"action":"user_deleted","actor_id":"00000000-0000-0000-0000-000000000000","actor_username":"service_role","actor_via_sso":false,"log_type":"team","traits":{"user_email":"anlouis@hotmail.com","user_id":"b85b4977-336d-490f-a516-c08a0179ee4b","user_phone":""}}	2025-08-19 01:40:33.448716+00	
00000000-0000-0000-0000-000000000000	2016a823-3837-472b-8110-a8898310e5ab	{"action":"user_deleted","actor_id":"00000000-0000-0000-0000-000000000000","actor_username":"service_role","actor_via_sso":false,"log_type":"team","traits":{"user_email":"anlouis5@gmail.com","user_id":"98593426-f587-469e-81ae-7b13a879fc9a","user_phone":""}}	2025-08-19 01:40:33.455805+00	
00000000-0000-0000-0000-000000000000	10053842-4c29-4f8a-9883-0c0898e5cf3b	{"action":"user_deleted","actor_id":"00000000-0000-0000-0000-000000000000","actor_username":"service_role","actor_via_sso":false,"log_type":"team","traits":{"user_email":"anlouis2@gmail.com","user_id":"23190261-3430-4d95-b7dc-100c42e6f419","user_phone":""}}	2025-08-19 01:40:50.862883+00	
00000000-0000-0000-0000-000000000000	62238792-8652-4b74-9c5d-56216a1635cd	{"action":"user_confirmation_requested","actor_id":"ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc","actor_username":"anlouis4@gmail.com","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-19 01:41:29.031194+00	
00000000-0000-0000-0000-000000000000	e03ec653-f5fa-421c-9717-0e25832b69c5	{"action":"user_signedup","actor_id":"ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc","actor_username":"anlouis4@gmail.com","actor_via_sso":false,"log_type":"team","traits":{"provider":"email"}}	2025-08-19 01:42:05.304002+00	
00000000-0000-0000-0000-000000000000	a320855a-5522-4ae8-b121-cc92a043410b	{"action":"user_confirmation_requested","actor_id":"f41d44db-613d-4d31-b2ba-8dddf0b92768","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-19 01:45:56.206809+00	
00000000-0000-0000-0000-000000000000	f97e2345-bec5-49e0-83a5-aa32cce0dd69	{"action":"user_signedup","actor_id":"f41d44db-613d-4d31-b2ba-8dddf0b92768","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"team","traits":{"provider":"email"}}	2025-08-19 01:46:12.336337+00	
00000000-0000-0000-0000-000000000000	9c1096fa-51c4-44af-b7a3-7aea111a59cb	{"action":"user_recovery_requested","actor_id":"f41d44db-613d-4d31-b2ba-8dddf0b92768","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-08-19 02:23:51.954237+00	
00000000-0000-0000-0000-000000000000	36aa4cbf-130f-4fdc-bef2-0bff206a8340	{"action":"login","actor_id":"f41d44db-613d-4d31-b2ba-8dddf0b92768","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-08-19 02:25:23.491576+00	
00000000-0000-0000-0000-000000000000	44ee9fb6-9caf-48b3-b0a7-4536ca409303	{"action":"user_deleted","actor_id":"00000000-0000-0000-0000-000000000000","actor_username":"service_role","actor_via_sso":false,"log_type":"team","traits":{"user_email":"support@autowriter.pro","user_id":"f41d44db-613d-4d31-b2ba-8dddf0b92768","user_phone":""}}	2025-08-19 03:28:05.12928+00	
00000000-0000-0000-0000-000000000000	78166ca3-e9ba-438d-9ef8-f26aa606e821	{"action":"user_confirmation_requested","actor_id":"a9e794c3-627b-452c-803d-32bc6fef880f","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-19 03:34:49.480626+00	
00000000-0000-0000-0000-000000000000	da0b858e-8539-48fc-9bdb-5ea6443a6873	{"action":"user_signedup","actor_id":"a9e794c3-627b-452c-803d-32bc6fef880f","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"team","traits":{"provider":"email"}}	2025-08-19 03:35:05.313039+00	
00000000-0000-0000-0000-000000000000	5c2b0f95-8b52-40c3-a09a-09302e02b190	{"action":"user_confirmation_requested","actor_id":"8b3b847b-a4fe-45af-ba5c-e5bdbf117a81","actor_username":"support@autowriter.com","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-19 04:06:30.885223+00	
00000000-0000-0000-0000-000000000000	d7fefbe7-7bd8-4d5d-bd2b-fe406da9970f	{"action":"user_confirmation_requested","actor_id":"8b3b847b-a4fe-45af-ba5c-e5bdbf117a81","actor_username":"support@autowriter.com","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-19 04:23:46.039589+00	
00000000-0000-0000-0000-000000000000	c453bc62-5c9f-47f0-aaa7-9d7c6f33b93f	{"action":"user_deleted","actor_id":"00000000-0000-0000-0000-000000000000","actor_username":"service_role","actor_via_sso":false,"log_type":"team","traits":{"user_email":"support@autowriter.com","user_id":"8b3b847b-a4fe-45af-ba5c-e5bdbf117a81","user_phone":""}}	2025-08-19 04:27:47.540574+00	
00000000-0000-0000-0000-000000000000	57ff316f-d1e0-4441-bc48-98040a9244c5	{"action":"user_deleted","actor_id":"00000000-0000-0000-0000-000000000000","actor_username":"service_role","actor_via_sso":false,"log_type":"team","traits":{"user_email":"support@autowriter.pro","user_id":"a9e794c3-627b-452c-803d-32bc6fef880f","user_phone":""}}	2025-08-19 04:27:47.545844+00	
00000000-0000-0000-0000-000000000000	4c6c531e-1b3d-4357-8b62-469f10ffa8ac	{"action":"user_confirmation_requested","actor_id":"67c522e3-9ffa-4a11-8139-d29e54cc70f3","actor_username":"support@autowriter.com","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-19 04:28:12.88413+00	
00000000-0000-0000-0000-000000000000	b304e8dc-0f65-40b7-b04c-9fbdd8938ffc	{"action":"user_deleted","actor_id":"00000000-0000-0000-0000-000000000000","actor_username":"service_role","actor_via_sso":false,"log_type":"team","traits":{"user_email":"support@autowriter.com","user_id":"67c522e3-9ffa-4a11-8139-d29e54cc70f3","user_phone":""}}	2025-08-20 02:54:45.780539+00	
00000000-0000-0000-0000-000000000000	8fc69b6b-17f8-494d-b785-166211524507	{"action":"user_confirmation_requested","actor_id":"a077c2c6-b141-4e09-8a46-09396f97ad98","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-20 02:55:15.075943+00	
00000000-0000-0000-0000-000000000000	3daf186a-8ae0-42da-b493-7faaf042b0b6	{"action":"user_signedup","actor_id":"a077c2c6-b141-4e09-8a46-09396f97ad98","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"team","traits":{"provider":"email"}}	2025-08-20 02:55:33.004141+00	
00000000-0000-0000-0000-000000000000	127b36e4-b020-4a5a-ae17-13c0d944a67b	{"action":"user_deleted","actor_id":"00000000-0000-0000-0000-000000000000","actor_username":"service_role","actor_via_sso":false,"log_type":"team","traits":{"user_email":"support@autowriter.pro","user_id":"a077c2c6-b141-4e09-8a46-09396f97ad98","user_phone":""}}	2025-08-20 02:58:45.049133+00	
00000000-0000-0000-0000-000000000000	7d3582bf-5dd5-4647-9e5e-4d9e62ec5a38	{"action":"user_confirmation_requested","actor_id":"9e260b07-0552-439e-af9d-65c5754ac887","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-20 03:55:30.033156+00	
00000000-0000-0000-0000-000000000000	7a608c12-646c-4221-8982-363d7b13acf7	{"action":"user_signedup","actor_id":"9e260b07-0552-439e-af9d-65c5754ac887","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"team","traits":{"provider":"email"}}	2025-08-20 03:56:01.325391+00	
00000000-0000-0000-0000-000000000000	c5629e69-1800-430f-a517-56d043be0bb0	{"action":"user_deleted","actor_id":"00000000-0000-0000-0000-000000000000","actor_username":"service_role","actor_via_sso":false,"log_type":"team","traits":{"user_email":"support@autowriter.pro","user_id":"9e260b07-0552-439e-af9d-65c5754ac887","user_phone":""}}	2025-08-20 03:57:12.168074+00	
00000000-0000-0000-0000-000000000000	637ac4f4-b6a2-4387-bb7b-3de4fc033de4	{"action":"user_confirmation_requested","actor_id":"44128a13-ff0b-47ec-aa9b-fda71c077739","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-20 21:18:59.525158+00	
00000000-0000-0000-0000-000000000000	50fc9168-f7fd-4116-8d47-3aed90e17b33	{"action":"user_signedup","actor_id":"44128a13-ff0b-47ec-aa9b-fda71c077739","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"team","traits":{"provider":"email"}}	2025-08-20 21:19:38.74309+00	
00000000-0000-0000-0000-000000000000	2a137d79-f86d-4b54-a1e4-143eb1c98acb	{"action":"user_deleted","actor_id":"00000000-0000-0000-0000-000000000000","actor_username":"service_role","actor_via_sso":false,"log_type":"team","traits":{"user_email":"support@autowriter.pro","user_id":"44128a13-ff0b-47ec-aa9b-fda71c077739","user_phone":""}}	2025-08-20 21:42:30.676143+00	
00000000-0000-0000-0000-000000000000	3ade2435-51fc-426f-975b-e52fded40cad	{"action":"user_confirmation_requested","actor_id":"13ffd53e-06f2-4f51-9bd3-45cb8f131cec","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-20 21:46:19.933755+00	
00000000-0000-0000-0000-000000000000	63c52f36-0c41-4f06-9353-17e6b045c71b	{"action":"user_signedup","actor_id":"13ffd53e-06f2-4f51-9bd3-45cb8f131cec","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"team","traits":{"provider":"email"}}	2025-08-20 21:46:42.53888+00	
00000000-0000-0000-0000-000000000000	151b1db9-fe9b-46a2-a602-5944838dcf6e	{"action":"user_confirmation_requested","actor_id":"a6936160-129a-4bdb-a23c-5952e42a423c","actor_username":"hello@pilotstack.ai","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-20 21:50:22.87696+00	
00000000-0000-0000-0000-000000000000	308c3ce1-c808-4c87-b5ce-a9367b57a82f	{"action":"user_signedup","actor_id":"a6936160-129a-4bdb-a23c-5952e42a423c","actor_username":"hello@pilotstack.ai","actor_via_sso":false,"log_type":"team","traits":{"provider":"email"}}	2025-08-20 21:50:52.968757+00	
00000000-0000-0000-0000-000000000000	8091e41e-ee25-44ff-afe5-5cc916f32780	{"action":"user_deleted","actor_id":"00000000-0000-0000-0000-000000000000","actor_username":"service_role","actor_via_sso":false,"log_type":"team","traits":{"user_email":"hello@pilotstack.ai","user_id":"a6936160-129a-4bdb-a23c-5952e42a423c","user_phone":""}}	2025-08-20 22:22:16.037938+00	
00000000-0000-0000-0000-000000000000	8bda3079-e713-4270-a8a7-a06a501389b3	{"action":"user_deleted","actor_id":"00000000-0000-0000-0000-000000000000","actor_username":"service_role","actor_via_sso":false,"log_type":"team","traits":{"user_email":"support@autowriter.pro","user_id":"13ffd53e-06f2-4f51-9bd3-45cb8f131cec","user_phone":""}}	2025-08-20 22:22:16.288658+00	
00000000-0000-0000-0000-000000000000	ee71ef78-d0d7-42f7-8678-cfd3f7564ce9	{"action":"user_confirmation_requested","actor_id":"0b030ef6-7ff1-4e91-b66b-d3586067a96d","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-20 22:22:37.386894+00	
00000000-0000-0000-0000-000000000000	aac46391-0f00-439e-9c7b-dcf386c0b2bf	{"action":"user_signedup","actor_id":"0b030ef6-7ff1-4e91-b66b-d3586067a96d","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"team","traits":{"provider":"email"}}	2025-08-20 22:22:59.837195+00	
00000000-0000-0000-0000-000000000000	115faa7f-8b3d-4475-840c-5cf925e93e0d	{"action":"user_deleted","actor_id":"00000000-0000-0000-0000-000000000000","actor_username":"service_role","actor_via_sso":false,"log_type":"team","traits":{"user_email":"support@autowriter.pro","user_id":"0b030ef6-7ff1-4e91-b66b-d3586067a96d","user_phone":""}}	2025-08-20 22:48:26.503732+00	
00000000-0000-0000-0000-000000000000	77be7e1b-1485-431f-a0aa-3939f5c55884	{"action":"user_confirmation_requested","actor_id":"bada50c4-6313-4967-823b-0e37b0c6043e","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-20 22:54:36.461689+00	
00000000-0000-0000-0000-000000000000	5351f8e5-1cb9-4375-86b8-550d1c9cca21	{"action":"user_signedup","actor_id":"bada50c4-6313-4967-823b-0e37b0c6043e","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"team","traits":{"provider":"email"}}	2025-08-20 22:55:13.429785+00	
00000000-0000-0000-0000-000000000000	4dad1783-58a8-4e41-b88b-fcc7cfc61edb	{"action":"user_confirmation_requested","actor_id":"cd925a24-eaa4-4ae7-9a2d-5b3950c1a30e","actor_username":"aurafy.me@gmail.com","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-20 23:08:51.780535+00	
00000000-0000-0000-0000-000000000000	9072b916-a652-47e4-9b41-d514aee17ebd	{"action":"user_signedup","actor_id":"cd925a24-eaa4-4ae7-9a2d-5b3950c1a30e","actor_username":"aurafy.me@gmail.com","actor_via_sso":false,"log_type":"team","traits":{"provider":"email"}}	2025-08-20 23:09:21.799382+00	
00000000-0000-0000-0000-000000000000	80d9b7b6-dcb6-4c5f-84c0-ea5661bda134	{"action":"user_deleted","actor_id":"00000000-0000-0000-0000-000000000000","actor_username":"service_role","actor_via_sso":false,"log_type":"team","traits":{"user_email":"support@autowriter.pro","user_id":"bada50c4-6313-4967-823b-0e37b0c6043e","user_phone":""}}	2025-08-21 00:03:46.07746+00	
00000000-0000-0000-0000-000000000000	5c7a2b07-7ce2-40bb-9fee-eb4c19dabdee	{"action":"user_deleted","actor_id":"00000000-0000-0000-0000-000000000000","actor_username":"service_role","actor_via_sso":false,"log_type":"team","traits":{"user_email":"aurafy.me@gmail.com","user_id":"cd925a24-eaa4-4ae7-9a2d-5b3950c1a30e","user_phone":""}}	2025-08-21 00:03:55.095865+00	
00000000-0000-0000-0000-000000000000	621596cb-114d-4f36-90ef-b08d17d8e87f	{"action":"user_confirmation_requested","actor_id":"b965c252-e2d0-4299-a50b-4cf8561e6653","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-21 00:04:27.784237+00	
00000000-0000-0000-0000-000000000000	24d11ecf-2005-4b9a-b718-307f9d361588	{"action":"user_signedup","actor_id":"b965c252-e2d0-4299-a50b-4cf8561e6653","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"team","traits":{"provider":"email"}}	2025-08-21 00:04:41.362998+00	
00000000-0000-0000-0000-000000000000	633e5e18-eaf4-47ff-8b51-4a9abaa73710	{"action":"user_confirmation_requested","actor_id":"fec11d33-a991-446b-b790-fff2cb3908e0","actor_username":"aurafy.me@gmail.com","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-21 00:06:32.335396+00	
00000000-0000-0000-0000-000000000000	f88915c8-6778-4460-ba31-1a61261e1dbf	{"action":"user_signedup","actor_id":"fec11d33-a991-446b-b790-fff2cb3908e0","actor_username":"aurafy.me@gmail.com","actor_via_sso":false,"log_type":"team","traits":{"provider":"email"}}	2025-08-21 00:07:14.865206+00	
00000000-0000-0000-0000-000000000000	c7c98bf4-6ea1-4c03-8bdb-5ebe5dd464dd	{"action":"user_deleted","actor_id":"00000000-0000-0000-0000-000000000000","actor_username":"service_role","actor_via_sso":false,"log_type":"team","traits":{"user_email":"support@autowriter.pro","user_id":"b965c252-e2d0-4299-a50b-4cf8561e6653","user_phone":""}}	2025-08-21 00:56:18.326509+00	
00000000-0000-0000-0000-000000000000	5fe6d3bd-e90f-458d-9c67-c4e28db0dc86	{"action":"user_deleted","actor_id":"00000000-0000-0000-0000-000000000000","actor_username":"service_role","actor_via_sso":false,"log_type":"team","traits":{"user_email":"aurafy.me@gmail.com","user_id":"fec11d33-a991-446b-b790-fff2cb3908e0","user_phone":""}}	2025-08-21 00:56:18.358451+00	
00000000-0000-0000-0000-000000000000	5cbf98f7-175f-4609-9120-3183e4f4e9ef	{"action":"user_confirmation_requested","actor_id":"837d4897-fda1-4005-9515-1bc8c7bb5e40","actor_username":"aurafy.me@gmail.com","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-21 00:57:37.226998+00	
00000000-0000-0000-0000-000000000000	547de007-5ce6-40d5-8a65-4beeeb5f8eb8	{"action":"user_signedup","actor_id":"837d4897-fda1-4005-9515-1bc8c7bb5e40","actor_username":"aurafy.me@gmail.com","actor_via_sso":false,"log_type":"team","traits":{"provider":"email"}}	2025-08-21 00:58:08.248468+00	
00000000-0000-0000-0000-000000000000	40f27e5b-d0bf-4a86-b71d-23e66b7f3d02	{"action":"user_recovery_requested","actor_id":"837d4897-fda1-4005-9515-1bc8c7bb5e40","actor_username":"aurafy.me@gmail.com","actor_via_sso":false,"log_type":"user"}	2025-08-21 01:03:03.568471+00	
00000000-0000-0000-0000-000000000000	94d49265-8c4e-4b35-9022-54c631343087	{"action":"login","actor_id":"837d4897-fda1-4005-9515-1bc8c7bb5e40","actor_username":"aurafy.me@gmail.com","actor_via_sso":false,"log_type":"account"}	2025-08-21 01:03:16.349491+00	
00000000-0000-0000-0000-000000000000	2f6d8f12-a2df-4bf7-9c9f-d378c3074cf8	{"action":"user_recovery_requested","actor_id":"837d4897-fda1-4005-9515-1bc8c7bb5e40","actor_username":"aurafy.me@gmail.com","actor_via_sso":false,"log_type":"user"}	2025-08-21 01:19:03.423514+00	
00000000-0000-0000-0000-000000000000	2ebb1478-9c14-4c88-b837-674465b4c8e2	{"action":"login","actor_id":"837d4897-fda1-4005-9515-1bc8c7bb5e40","actor_username":"aurafy.me@gmail.com","actor_via_sso":false,"log_type":"account"}	2025-08-21 01:19:31.326958+00	
00000000-0000-0000-0000-000000000000	6d582b79-8da6-4b9d-a217-926f6e7d6b91	{"action":"user_deleted","actor_id":"00000000-0000-0000-0000-000000000000","actor_username":"service_role","actor_via_sso":false,"log_type":"team","traits":{"user_email":"aurafy.me@gmail.com","user_id":"837d4897-fda1-4005-9515-1bc8c7bb5e40","user_phone":""}}	2025-08-21 01:20:01.853818+00	
00000000-0000-0000-0000-000000000000	e58af3c3-27f9-4976-b6b9-11e62edfe39b	{"action":"user_confirmation_requested","actor_id":"81adadc9-c1fd-4377-8977-f4b451909d89","actor_username":"aurafy.me@gmail.com","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-21 01:20:11.663554+00	
00000000-0000-0000-0000-000000000000	11743172-0685-4701-9f6e-7fd8cf6f2bd4	{"action":"user_signedup","actor_id":"81adadc9-c1fd-4377-8977-f4b451909d89","actor_username":"aurafy.me@gmail.com","actor_via_sso":false,"log_type":"team","traits":{"provider":"email"}}	2025-08-21 01:20:24.657011+00	
00000000-0000-0000-0000-000000000000	25295650-f0b8-4bad-8e9a-173759f44680	{"action":"user_deleted","actor_id":"00000000-0000-0000-0000-000000000000","actor_username":"service_role","actor_via_sso":false,"log_type":"team","traits":{"user_email":"aurafy.me@gmail.com","user_id":"81adadc9-c1fd-4377-8977-f4b451909d89","user_phone":""}}	2025-08-21 01:37:03.223265+00	
00000000-0000-0000-0000-000000000000	da5bce37-7e14-47ba-97fe-d166c73461a8	{"action":"user_confirmation_requested","actor_id":"2bb95b33-b437-4f26-be15-b07d7644e3dc","actor_username":"aurafy.me@gmail.com","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-21 01:37:15.744635+00	
00000000-0000-0000-0000-000000000000	44167a79-0182-4f4f-a669-49f989065626	{"action":"user_signedup","actor_id":"2bb95b33-b437-4f26-be15-b07d7644e3dc","actor_username":"aurafy.me@gmail.com","actor_via_sso":false,"log_type":"team","traits":{"provider":"email"}}	2025-08-21 01:37:32.298009+00	
00000000-0000-0000-0000-000000000000	0e27bae1-5c08-4135-bf52-131521ff437f	{"action":"user_recovery_requested","actor_id":"2bb95b33-b437-4f26-be15-b07d7644e3dc","actor_username":"aurafy.me@gmail.com","actor_via_sso":false,"log_type":"user"}	2025-08-21 01:39:19.811462+00	
00000000-0000-0000-0000-000000000000	75c116e5-8136-4a00-8bf7-491c44d3a1a3	{"action":"login","actor_id":"2bb95b33-b437-4f26-be15-b07d7644e3dc","actor_username":"aurafy.me@gmail.com","actor_via_sso":false,"log_type":"account"}	2025-08-21 01:39:32.515516+00	
00000000-0000-0000-0000-000000000000	18d3e8a3-13ca-42ce-9ce9-8813fff1fb29	{"action":"user_recovery_requested","actor_id":"2bb95b33-b437-4f26-be15-b07d7644e3dc","actor_username":"aurafy.me@gmail.com","actor_via_sso":false,"log_type":"user"}	2025-08-21 02:02:34.110511+00	
00000000-0000-0000-0000-000000000000	0f582429-e275-46d8-88e0-d717eb8f6ab9	{"action":"login","actor_id":"2bb95b33-b437-4f26-be15-b07d7644e3dc","actor_username":"aurafy.me@gmail.com","actor_via_sso":false,"log_type":"account"}	2025-08-21 02:02:45.671177+00	
00000000-0000-0000-0000-000000000000	097c65ea-925f-45ce-9f69-e4f6409ecd2b	{"action":"user_recovery_requested","actor_id":"2bb95b33-b437-4f26-be15-b07d7644e3dc","actor_username":"aurafy.me@gmail.com","actor_via_sso":false,"log_type":"user"}	2025-08-21 02:21:16.798841+00	
00000000-0000-0000-0000-000000000000	6bf77842-5e14-42b7-9af1-572ff847fabc	{"action":"login","actor_id":"2bb95b33-b437-4f26-be15-b07d7644e3dc","actor_username":"aurafy.me@gmail.com","actor_via_sso":false,"log_type":"account"}	2025-08-21 02:21:25.779961+00	
00000000-0000-0000-0000-000000000000	59b97b2e-f732-4ced-a635-c529ccb432a0	{"action":"user_recovery_requested","actor_id":"2bb95b33-b437-4f26-be15-b07d7644e3dc","actor_username":"aurafy.me@gmail.com","actor_via_sso":false,"log_type":"user"}	2025-08-21 02:38:41.861822+00	
00000000-0000-0000-0000-000000000000	cf5db0cb-4774-49c9-80f1-a5412ae449a6	{"action":"login","actor_id":"2bb95b33-b437-4f26-be15-b07d7644e3dc","actor_username":"aurafy.me@gmail.com","actor_via_sso":false,"log_type":"account"}	2025-08-21 02:38:52.782254+00	
00000000-0000-0000-0000-000000000000	73898e03-f47c-461d-b95a-676f95dde9d2	{"action":"user_confirmation_requested","actor_id":"5867029c-8b83-4149-ad3a-5742e4118927","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-22 20:22:58.182818+00	
00000000-0000-0000-0000-000000000000	d727b2bb-dc69-4f6d-a315-deb4482e18da	{"action":"user_confirmation_requested","actor_id":"5867029c-8b83-4149-ad3a-5742e4118927","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-22 20:24:18.730973+00	
00000000-0000-0000-0000-000000000000	d1680a2b-737f-424d-aa78-709c699554e5	{"action":"user_confirmation_requested","actor_id":"5867029c-8b83-4149-ad3a-5742e4118927","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-23 04:49:42.912943+00	
00000000-0000-0000-0000-000000000000	72c15f2b-6086-4b9c-b9af-bf6edfe91949	{"action":"user_confirmation_requested","actor_id":"5867029c-8b83-4149-ad3a-5742e4118927","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-23 13:35:53.150574+00	
00000000-0000-0000-0000-000000000000	1805b104-010d-4287-99a1-280e2c460996	{"action":"user_confirmation_requested","actor_id":"5867029c-8b83-4149-ad3a-5742e4118927","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-23 14:29:00.518471+00	
00000000-0000-0000-0000-000000000000	aa4b6ded-afcb-490e-8c6e-43760b087b88	{"action":"user_confirmation_requested","actor_id":"5867029c-8b83-4149-ad3a-5742e4118927","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-23 15:10:08.697448+00	
00000000-0000-0000-0000-000000000000	f8fb3bab-66ca-408c-87cb-9c7d89c15e06	{"action":"user_deleted","actor_id":"00000000-0000-0000-0000-000000000000","actor_username":"service_role","actor_via_sso":false,"log_type":"team","traits":{"user_email":"support@autowriter.pro","user_id":"5867029c-8b83-4149-ad3a-5742e4118927","user_phone":""}}	2025-08-23 15:11:04.893302+00	
00000000-0000-0000-0000-000000000000	99c0a3d2-2400-46e6-b18e-dfabdbd68656	{"action":"user_deleted","actor_id":"00000000-0000-0000-0000-000000000000","actor_username":"service_role","actor_via_sso":false,"log_type":"team","traits":{"user_email":"aurafy.me@gmail.com","user_id":"2bb95b33-b437-4f26-be15-b07d7644e3dc","user_phone":""}}	2025-08-23 15:11:04.932505+00	
00000000-0000-0000-0000-000000000000	a0c2f08e-abbf-401e-b81a-71da7f553498	{"action":"user_confirmation_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-23 15:11:21.327137+00	
00000000-0000-0000-0000-000000000000	c4da3e16-8171-4703-acb8-087dafc0add4	{"action":"user_signedup","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"team","traits":{"provider":"email"}}	2025-08-23 15:12:09.696245+00	
00000000-0000-0000-0000-000000000000	d6b31778-ea76-41e8-9c15-41f5f3e300ea	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-08-23 15:13:43.028446+00	
00000000-0000-0000-0000-000000000000	13365980-5849-4827-ae3f-c820d97de7e7	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-08-23 15:14:01.557476+00	
00000000-0000-0000-0000-000000000000	2a536187-ff8b-4b87-936b-dac69b77c0ba	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-08-23 15:18:03.712979+00	
00000000-0000-0000-0000-000000000000	a21cd80a-737e-4c99-9d57-5dea951741c3	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-08-23 15:18:13.573678+00	
00000000-0000-0000-0000-000000000000	7aba2136-80e8-47af-af18-70d0474a18a2	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-08-23 15:22:21.920149+00	
00000000-0000-0000-0000-000000000000	c14db5c1-c86d-4186-985d-92dadfc17edb	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-08-23 15:23:23.242838+00	
00000000-0000-0000-0000-000000000000	5755a584-cb51-4c0f-9efd-929b92788408	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-08-23 15:32:15.694398+00	
00000000-0000-0000-0000-000000000000	672566ce-c2b7-43f6-a634-19526feb7be6	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-08-23 15:32:31.009978+00	
00000000-0000-0000-0000-000000000000	329f3e6b-e78a-42fc-8b32-9760851ff55c	{"action":"user_confirmation_requested","actor_id":"b9776d2c-7739-458a-91ce-349d3968d007","actor_username":"test@example.com.com","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-23 15:58:18.98151+00	
00000000-0000-0000-0000-000000000000	cf991ab0-f0e8-4901-9425-7e283cfede0d	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-08-23 16:01:17.296954+00	
00000000-0000-0000-0000-000000000000	5dd9e252-dac8-44dc-884c-89c7d11c4f21	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-08-23 16:01:29.407368+00	
00000000-0000-0000-0000-000000000000	8703673f-4d12-4ed8-88d8-09fac2965201	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-08-23 16:08:09.687888+00	
00000000-0000-0000-0000-000000000000	c5c8387a-0f47-46c5-b4ed-f46543ecb245	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-08-23 16:08:20.040129+00	
00000000-0000-0000-0000-000000000000	5f024713-5300-41b9-ae40-6e49c9c4c5f6	{"action":"user_confirmation_requested","actor_id":"b9776d2c-7739-458a-91ce-349d3968d007","actor_username":"test@example.com.com","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-23 16:10:30.942854+00	
00000000-0000-0000-0000-000000000000	50b7613d-c77f-4079-b3e9-2bbae10ceaed	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-08-23 16:12:16.592683+00	
00000000-0000-0000-0000-000000000000	00542037-1545-42d4-a3f2-2ba424375ca1	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-08-23 16:12:24.957622+00	
00000000-0000-0000-0000-000000000000	b24801f7-8863-4c73-b8d8-7ce28b93180a	{"action":"user_confirmation_requested","actor_id":"b9776d2c-7739-458a-91ce-349d3968d007","actor_username":"test@example.com.com","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-23 16:20:20.633714+00	
00000000-0000-0000-0000-000000000000	8109eb5a-290b-4772-95eb-38b819a0bb08	{"action":"user_confirmation_requested","actor_id":"b9776d2c-7739-458a-91ce-349d3968d007","actor_username":"test@example.com.com","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-23 16:31:09.509595+00	
00000000-0000-0000-0000-000000000000	c2c63ad1-2491-44a5-bc13-91232b8c3cd3	{"action":"user_confirmation_requested","actor_id":"b9776d2c-7739-458a-91ce-349d3968d007","actor_username":"test@example.com.com","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-23 16:34:30.56636+00	
00000000-0000-0000-0000-000000000000	75642afe-a8fc-4f5b-ae66-0b8030c9d839	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-08-23 19:36:47.352736+00	
00000000-0000-0000-0000-000000000000	3b1d5468-9333-49d1-9d00-c69e2f7ded04	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-08-23 19:37:04.468652+00	
00000000-0000-0000-0000-000000000000	f6c2a6e5-8fd5-40c6-8c3d-dc8cd7063418	{"action":"user_confirmation_requested","actor_id":"b9776d2c-7739-458a-91ce-349d3968d007","actor_username":"test@example.com.com","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-23 19:40:29.747638+00	
00000000-0000-0000-0000-000000000000	304fd45c-ddc0-4e69-9792-036b2a28559b	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-08-23 19:41:36.775518+00	
00000000-0000-0000-0000-000000000000	5bb00ff3-9cfb-4dde-bd2a-77afd648e8bc	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-08-23 19:41:46.407621+00	
00000000-0000-0000-0000-000000000000	47b6937b-5102-4f1f-a68c-f68630b8c479	{"action":"user_confirmation_requested","actor_id":"b9776d2c-7739-458a-91ce-349d3968d007","actor_username":"test@example.com.com","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-23 19:51:01.984817+00	
00000000-0000-0000-0000-000000000000	c991930d-e290-49f6-9ba6-7a5933933c72	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-08-23 19:51:51.080516+00	
00000000-0000-0000-0000-000000000000	d938702d-0a6f-4962-81d4-9b7f633d3e01	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-08-23 19:52:01.913528+00	
00000000-0000-0000-0000-000000000000	eb9086a2-97ea-42d0-ba84-d88ce0b85f05	{"action":"user_confirmation_requested","actor_id":"b9776d2c-7739-458a-91ce-349d3968d007","actor_username":"test@example.com.com","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-23 19:54:22.172616+00	
00000000-0000-0000-0000-000000000000	2daf95aa-e26c-4531-9f32-f71a27d19ce2	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-08-23 19:54:36.390752+00	
00000000-0000-0000-0000-000000000000	2c6eb678-6420-4257-9f93-979e810ae1c7	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-08-23 19:54:52.617545+00	
00000000-0000-0000-0000-000000000000	e3209dc9-628c-45d3-90e2-e67cc3b9d4df	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-08-23 19:55:45.227494+00	
00000000-0000-0000-0000-000000000000	f73eb51b-9355-4a5f-acf0-48db410d69e8	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-08-23 19:55:57.221767+00	
00000000-0000-0000-0000-000000000000	5544dd1f-d0e4-463c-a84c-376da9d1a938	{"action":"user_confirmation_requested","actor_id":"b9776d2c-7739-458a-91ce-349d3968d007","actor_username":"test@example.com.com","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-23 19:59:20.645189+00	
00000000-0000-0000-0000-000000000000	737282f2-c535-4496-8f03-3a8a8366694c	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-08-23 20:02:49.725832+00	
00000000-0000-0000-0000-000000000000	d40fe84e-6bea-4b4c-8420-77f1f6c36f6c	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-08-23 20:03:01.157816+00	
00000000-0000-0000-0000-000000000000	ebb64bba-af65-49c7-9f76-a1cef16ac247	{"action":"user_confirmation_requested","actor_id":"b9776d2c-7739-458a-91ce-349d3968d007","actor_username":"test@example.com.com","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-23 20:06:44.528575+00	
00000000-0000-0000-0000-000000000000	46cee54f-7aff-4741-bc94-bc6bfc2b6de5	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-08-23 20:10:20.127117+00	
00000000-0000-0000-0000-000000000000	9f914d33-ce5f-4aa3-abbd-0085c268b8c4	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-08-23 20:10:34.134028+00	
00000000-0000-0000-0000-000000000000	16a135b7-3d55-484f-96e3-a149afdc8ef3	{"action":"user_confirmation_requested","actor_id":"b9776d2c-7739-458a-91ce-349d3968d007","actor_username":"test@example.com.com","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-23 22:07:53.165064+00	
00000000-0000-0000-0000-000000000000	828a0f5b-59eb-4b20-8d1f-796e01a1e4d2	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-08-23 22:17:11.735367+00	
00000000-0000-0000-0000-000000000000	2d811f26-92cc-4d90-b480-4fa958ec555e	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-08-23 22:17:26.75781+00	
00000000-0000-0000-0000-000000000000	3cb32bcc-b575-4e9e-b5e3-fa409d0c0811	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-08-23 22:28:05.162328+00	
00000000-0000-0000-0000-000000000000	49fc1564-3162-44a1-b779-8dc5037a91b4	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-08-23 22:28:15.774875+00	
00000000-0000-0000-0000-000000000000	3a7ab28c-eadc-4285-84f8-8204bb756334	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-08-23 22:44:18.777427+00	
00000000-0000-0000-0000-000000000000	54c3cf6c-85d6-4279-b021-b7947cd80861	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-08-23 22:45:21.894205+00	
00000000-0000-0000-0000-000000000000	2835bae5-b96a-4ded-941d-20a96662161c	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-08-23 22:45:43.66874+00	
00000000-0000-0000-0000-000000000000	7d650cea-1bd7-4150-9133-fa808041841d	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-08-23 22:47:34.314906+00	
00000000-0000-0000-0000-000000000000	788eedd2-c6da-444c-bff8-14ac94ad0152	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-08-23 22:47:50.17168+00	
00000000-0000-0000-0000-000000000000	96b7d5c0-9f99-4669-ac64-ce1c95fa4d82	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-08-24 03:54:45.706911+00	
00000000-0000-0000-0000-000000000000	8daf6ec4-68fc-4f82-ac08-1688ddb884b7	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-08-24 03:54:56.381961+00	
00000000-0000-0000-0000-000000000000	723c2bdd-9ecf-497e-9573-46866aa1b58d	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-08-24 04:01:21.689232+00	
00000000-0000-0000-0000-000000000000	3ba7ad09-95b3-4ea8-91a8-400f51abe593	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-08-24 04:01:42.395566+00	
00000000-0000-0000-0000-000000000000	9b16d608-481c-4f83-ad7d-ac0314a91c22	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-08-24 04:06:25.089076+00	
00000000-0000-0000-0000-000000000000	1a4ffee3-6df0-4afc-9b2b-89eb88b3af1e	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-08-24 04:06:36.643939+00	
00000000-0000-0000-0000-000000000000	9d68ccad-84df-497a-9514-1dd403c8d999	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-08-24 05:06:17.670433+00	
00000000-0000-0000-0000-000000000000	d4d36ae3-afca-4c53-958f-e28243215016	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-08-24 05:06:30.037813+00	
00000000-0000-0000-0000-000000000000	1fb36b0f-d2d4-44ac-8e3d-5f1ea80aa3df	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-08-24 06:41:07.349853+00	
00000000-0000-0000-0000-000000000000	00bcf499-4d8d-4fe3-b878-60a9449fa838	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-08-24 06:41:19.302067+00	
00000000-0000-0000-0000-000000000000	fa5f85de-9c1b-4885-b965-53312798dcc9	{"action":"user_confirmation_requested","actor_id":"dc3e7544-f943-4483-ab17-0a34d3d4c8be","actor_username":"support@hotmail.pro","actor_via_sso":false,"log_type":"user","traits":{"provider":"email"}}	2025-08-24 07:02:31.568169+00	
00000000-0000-0000-0000-000000000000	9cf1ad1c-a922-4fa3-a119-dcf2438a2e31	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-08-24 07:03:08.680007+00	
00000000-0000-0000-0000-000000000000	ed8bd788-47e2-4b20-af2b-c7376557d0b8	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-08-24 07:03:19.274083+00	
00000000-0000-0000-0000-000000000000	9d52fa7d-f5b8-4a45-a26f-9e43f19d73da	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-08-24 07:11:44.283979+00	
00000000-0000-0000-0000-000000000000	94185ad7-0bdf-4061-9425-de602bae968f	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-08-24 07:11:58.121073+00	
00000000-0000-0000-0000-000000000000	c97a5d69-307b-41e3-a795-6ada228c011f	{"action":"user_modified","actor_id":"00000000-0000-0000-0000-000000000000","actor_username":"service_role","actor_via_sso":false,"log_type":"user","traits":{"user_email":"anlouis4@gmail.com","user_id":"ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc","user_phone":""}}	2025-08-24 12:05:26.270548+00	
00000000-0000-0000-0000-000000000000	5e4c3f5a-8b9f-4359-9b2d-061e847f5ed3	{"action":"user_recovery_requested","actor_id":"ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc","actor_username":"anlouis4@gmail.com","actor_via_sso":false,"log_type":"user"}	2025-08-30 05:48:12.807798+00	
00000000-0000-0000-0000-000000000000	3427a9e7-7a4a-48ed-b3cf-230c763b59a6	{"action":"login","actor_id":"ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc","actor_username":"anlouis4@gmail.com","actor_via_sso":false,"log_type":"account"}	2025-08-30 05:48:43.826694+00	
00000000-0000-0000-0000-000000000000	d7ca6266-afcc-4332-9b1c-152be0e2de71	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-09-01 03:03:11.689137+00	
00000000-0000-0000-0000-000000000000	3bcee094-2a0a-422b-bb2f-3b66e8bf57c9	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-09-01 03:03:25.967419+00	
00000000-0000-0000-0000-000000000000	8a97f8ff-0ed7-401e-9af0-aeb7edb29e6d	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-09-01 03:46:57.508727+00	
00000000-0000-0000-0000-000000000000	ab1f8323-a901-4914-9962-8a0adc459a8d	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-09-01 03:47:13.730518+00	
00000000-0000-0000-0000-000000000000	cd049050-86ce-4d07-8ab7-a9add24fb4ac	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-09-01 04:00:38.424542+00	
00000000-0000-0000-0000-000000000000	ae92f585-6047-4600-a4e9-c577c79294e5	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-09-01 04:00:49.574491+00	
00000000-0000-0000-0000-000000000000	b02b1600-6246-4565-8df5-72885d6ffde2	{"action":"user_recovery_requested","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"user"}	2025-09-01 04:10:09.478831+00	
00000000-0000-0000-0000-000000000000	14df72af-fa97-40e7-b192-81e39fc7ab24	{"action":"login","actor_id":"46a5023d-fb98-4e9b-8935-e20f27692a56","actor_username":"support@autowriter.pro","actor_via_sso":false,"log_type":"account"}	2025-09-01 04:10:21.369193+00	
00000000-0000-0000-0000-000000000000	e54c25be-4bbb-4dc5-be6d-a9e7b432b390	{"action":"user_recovery_requested","actor_id":"ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc","actor_username":"anlouis4@gmail.com","actor_via_sso":false,"log_type":"user"}	2025-09-01 07:03:02.254568+00	
00000000-0000-0000-0000-000000000000	b6a2e03d-52ff-4ff6-8672-a6b7c071ebe2	{"action":"login","actor_id":"ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc","actor_username":"anlouis4@gmail.com","actor_via_sso":false,"log_type":"account"}	2025-09-01 07:03:29.368394+00	
00000000-0000-0000-0000-000000000000	1597e141-8ef4-42fa-b21b-75a6d654e534	{"action":"user_recovery_requested","actor_id":"ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc","actor_username":"anlouis4@gmail.com","actor_via_sso":false,"log_type":"user"}	2025-09-02 01:46:40.266812+00	
00000000-0000-0000-0000-000000000000	bcb7eba7-007d-4243-a06f-040e799b4848	{"action":"login","actor_id":"ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc","actor_username":"anlouis4@gmail.com","actor_via_sso":false,"log_type":"account"}	2025-09-02 01:47:19.838836+00	
\.


--
-- Data for Name: flow_state; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.flow_state (id, user_id, auth_code, code_challenge_method, code_challenge, provider_type, provider_access_token, provider_refresh_token, created_at, updated_at, authentication_method, auth_code_issued_at) FROM stdin;
a7eea5bf-6b3a-4f5c-99ca-810d73f0313a	89adee60-4455-4266-9915-132f6bb12cd5	5bc64097-d450-4e20-8c10-b948a5a906fd	s256	DtaHuzqMENscDP79TLDzi0BT97uBcf-1F6X6YR1L2YI	email			2025-08-18 03:12:03.156579+00	2025-08-18 03:12:03.156579+00	email/signup	\N
3c541eec-c348-4956-849c-c1f2ecc8f158	b85b4977-336d-490f-a516-c08a0179ee4b	a85cb1e6-137a-47b7-8869-786c2fc45ba9	s256	OhMt1Ood8UNlVjw1J1dQ3Tt0BcTZCX3FKinL5Ymg-hI	email			2025-08-19 00:10:51.87837+00	2025-08-19 00:12:09.021982+00	email/signup	2025-08-19 00:12:09.021944+00
d73a074f-1219-4738-8731-a1259b26056b	b85b4977-336d-490f-a516-c08a0179ee4b	f9a4634e-bc87-4075-99d0-58c073dbf2d4	s256	k7td-BTEqTnRqg4vtPtGVl1LQ2anUwNiswHx4jV5sgE	magiclink			2025-08-19 00:13:02.026791+00	2025-08-19 00:13:33.172457+00	magiclink	2025-08-19 00:13:33.172417+00
6dfb2007-cb70-4118-b274-9316592506ca	b85b4977-336d-490f-a516-c08a0179ee4b	1e68639b-c8aa-4329-8b71-f3c4b4d81057	s256	OEaDEjpXknlXIPbL5l9r5X5SED29a95xb6fETNV7ED8	magiclink			2025-08-19 00:16:28.263037+00	2025-08-19 00:26:49.191487+00	magiclink	2025-08-19 00:26:49.191445+00
a14d6c97-67ae-4d23-b739-8ddc9fd462b3	98593426-f587-469e-81ae-7b13a879fc9a	094c9d80-665f-486e-ac8c-b8a4d3ecd67e	s256	ehuxFRRp4rILCslzg9l4ITswuqK1MEhfhV0C86SHjiM	email			2025-08-19 01:27:17.904426+00	2025-08-19 01:27:51.530102+00	email/signup	2025-08-19 01:27:51.53006+00
33cd2095-3e9e-422d-868d-418b9b91b01e	98593426-f587-469e-81ae-7b13a879fc9a	fffb83c4-4d94-4c4c-becf-9dd2155de0b6	s256	vO8-c6mZdZptE7qCezcXsHxNgvX84X3Fs8KWc2_j2vA	magiclink			2025-08-19 01:28:17.97994+00	2025-08-19 01:28:42.903439+00	magiclink	2025-08-19 01:28:42.903403+00
78350224-2c18-4b98-ab61-ab7a68fe982f	b1bf8992-7f83-4b11-a960-a9c9dc493dcb	30845980-0ab8-484d-845f-0b325b85f097	s256	-UMcZy6i4Jak7oUeZt5EY-wxx-GcCcv4lcVKw4aHnN0	email			2025-08-19 01:29:55.372502+00	2025-08-19 01:30:09.551872+00	email/signup	2025-08-19 01:30:09.55183+00
b954d319-5a4e-4fe4-91c5-8d61901a156f	23190261-3430-4d95-b7dc-100c42e6f419	31e40e1b-4dfb-4df7-a828-466e7917862c	s256	BgrypXgrQ1bysINAIzsIr2xm16E8jLPHIaG0xcyVaag	email			2025-08-19 01:39:12.769474+00	2025-08-19 01:39:12.769474+00	email/signup	\N
2d8ea4f3-2ef1-47ff-90a7-1d47647f007c	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	e10e088f-d7ba-4886-a565-f28c87dbdf47	s256	abDxbtPEZJQeUwR7iWXMtUDBCb0D-20aLHSiT3C51LM	email			2025-08-19 01:41:29.035594+00	2025-08-19 01:42:05.316161+00	email/signup	2025-08-19 01:42:05.316118+00
b1d4f2b6-8e08-47da-a40b-cda301fe279a	f41d44db-613d-4d31-b2ba-8dddf0b92768	f017d3be-575d-4864-942b-ac515fbd3060	s256	taiSnSm9Qgokjh1LbbwImsUSBxSWtNAtTqmmM5fLkNk	email			2025-08-19 01:45:56.210558+00	2025-08-19 01:46:12.341825+00	email/signup	2025-08-19 01:46:12.341781+00
69903db2-addc-4554-a7c9-f87b5da8d247	f41d44db-613d-4d31-b2ba-8dddf0b92768	49798c8e-5ed7-4caa-bce1-41ad54474f39	s256	n0irAYz5wOaRAWILH2zJEUi3pdW5smTBERdCGYc5Vhk	magiclink			2025-08-19 02:23:51.930099+00	2025-08-19 02:25:23.522452+00	magiclink	2025-08-19 02:25:23.522406+00
1b314d25-2e73-445f-8eab-2a8133f74619	a9e794c3-627b-452c-803d-32bc6fef880f	ea5706c7-8377-4c6a-b321-67be8df2aab7	s256	Qihktjm0DS_5042d2pVGyJdV-MIw7-7Xdi_hgaomchQ	email			2025-08-19 03:34:49.484518+00	2025-08-19 03:35:05.321753+00	email/signup	2025-08-19 03:35:05.321712+00
33a0ee99-b640-4ff3-b982-7db49a8a0833	8b3b847b-a4fe-45af-ba5c-e5bdbf117a81	6b153d41-4ffa-493f-b072-50cbe6485eb8	s256	WKjW6N3N8D8f7kfksy9WmZuluuyCmWxEsJYI6WiHhPw	email			2025-08-19 04:06:30.904471+00	2025-08-19 04:06:30.904471+00	email/signup	\N
5430483c-0827-44d5-9ca6-1c9f824bead9	8b3b847b-a4fe-45af-ba5c-e5bdbf117a81	8d828879-00f8-4766-b774-b28e04728f6a	s256	svM7KEV6Xvw1ZdNs_SQ7STIXPuy-359FQ7re-DHfE-8	email			2025-08-19 04:23:46.057191+00	2025-08-19 04:23:46.057191+00	email/signup	\N
93974f7f-b9c1-44d7-8d13-508d807f1efe	67c522e3-9ffa-4a11-8139-d29e54cc70f3	0f10dcce-834c-4244-80bc-ca65d69248d7	s256	gv1_HmTEExpSXaTt1ovPgzg9dStSvYsd2uVlJ1jLE-M	email			2025-08-19 04:28:12.884668+00	2025-08-19 04:28:12.884668+00	email/signup	\N
b7029869-1d88-4ff8-9b3c-b218abe63d49	5867029c-8b83-4149-ad3a-5742e4118927	1acd992d-1049-4c67-85d3-de6ae763d1fd	s256	-flyaIsQllwxCf9YVm_MQeLnRmfOE4N2tRdNu5ZtTHA	email			2025-08-23 14:29:00.545626+00	2025-08-23 14:29:00.545626+00	email/signup	\N
e9c9dfc2-9608-4663-880a-7c7a7190ae00	5867029c-8b83-4149-ad3a-5742e4118927	8c5ff393-5fb4-4ed5-a030-b95d221d894c	s256	NP8wP3jjbUWeHf4XRT1LJKt17h1cQTyYSTnXFwT4ZQE	email			2025-08-23 15:10:08.725693+00	2025-08-23 15:10:08.725693+00	email/signup	\N
e695b201-8af8-4150-8d87-65cf147f0ee7	46a5023d-fb98-4e9b-8935-e20f27692a56	66622137-0633-4e69-bc85-5e87dd051bc9	s256	rMpFXs7O_7LHnI6UNOIZTgzxOcW-RP64ufbIoNAAFpY	email			2025-08-23 15:11:21.327817+00	2025-08-23 15:12:09.710658+00	email/signup	2025-08-23 15:12:09.709449+00
7b71644d-6cf9-4dd5-a4c5-177d192f5a7f	46a5023d-fb98-4e9b-8935-e20f27692a56	25009261-dceb-4ed7-a9b1-f3e679da630f	s256	EIAOiTMfOxSROtfNEldDSppTpOW52Sy5dW_6GOWdvnU	magiclink			2025-08-23 15:13:43.024907+00	2025-08-23 15:14:01.561806+00	magiclink	2025-08-23 15:14:01.561767+00
de84b678-4553-4f73-a9c3-0f6cb87cb028	46a5023d-fb98-4e9b-8935-e20f27692a56	51ea5aed-3314-4c6d-b825-538112d6b2e3	s256	J4czISfhGrGpVgeNZyeKODCVHLpxuf8RDlmPXxI1low	magiclink			2025-08-23 15:18:03.704443+00	2025-08-23 15:18:13.578638+00	magiclink	2025-08-23 15:18:13.578595+00
6f8dd84b-cb35-48e2-b537-789c324cfe08	46a5023d-fb98-4e9b-8935-e20f27692a56	a29dfb8a-0651-4ea0-9f2c-f42c8b2e9524	s256	56oESNWo9E5tZa7WuFzOE_TanGgRlOCsRZCh8qSL6eo	magiclink			2025-08-23 15:22:21.912893+00	2025-08-23 15:23:23.250084+00	magiclink	2025-08-23 15:23:23.250025+00
7abbefd1-1b5e-4a48-ae22-84e3fa048c67	46a5023d-fb98-4e9b-8935-e20f27692a56	60453cec-5222-4f28-9b1f-17403f07a9e2	s256	oGdrBrzn7TQ-Of48tbg5azuT2rNjdBEt1CFaXeBPzNA	magiclink			2025-08-23 15:32:15.678408+00	2025-08-23 15:32:31.021542+00	magiclink	2025-08-23 15:32:31.020351+00
6dc571d2-fde7-4ccd-90a2-e74e1390915f	b9776d2c-7739-458a-91ce-349d3968d007	0af644c8-ac47-4f42-bed5-857271762688	s256	iivU_1XtWF8tza4waZlTZRa2ZScKkZDsdrDHUQIoPsg	email			2025-08-23 15:58:18.982031+00	2025-08-23 15:58:18.982031+00	email/signup	\N
3bfc17a5-a412-42ba-95f8-728577627b3a	46a5023d-fb98-4e9b-8935-e20f27692a56	0a062885-755f-4f45-b545-6e1ada077333	s256	S5QGr-BedY685f9hSgqkZwAoz797sGd5VWBgc_EvMxM	magiclink			2025-08-23 16:01:17.294624+00	2025-08-23 16:01:29.412817+00	magiclink	2025-08-23 16:01:29.41278+00
e60c8f7e-3065-469b-bd77-742d56b49c13	46a5023d-fb98-4e9b-8935-e20f27692a56	f921814e-a64c-4f29-83d7-9e9f7deadb68	s256	nV1d_UmFz-JmZPj8RrM6OTnpKiB4qBSpvc1UHiYqnf4	magiclink			2025-08-23 16:08:09.68555+00	2025-08-23 16:08:20.044148+00	magiclink	2025-08-23 16:08:20.044111+00
31345506-d98c-4100-840b-e6ad8613b5be	b9776d2c-7739-458a-91ce-349d3968d007	c121247d-1e1b-4165-a9c9-bcd82e9378cc	s256	3RI6S4-Cksj3N1Ok2v7GtFcZ-rgvrjpXp_J4sBNVvJo	email			2025-08-23 16:10:30.943841+00	2025-08-23 16:10:30.943841+00	email/signup	\N
43667daf-8213-4793-b825-a3e3a765db9d	46a5023d-fb98-4e9b-8935-e20f27692a56	be39bbba-6e56-4cdf-845f-bdd77851ef33	s256	QcmUMcLbr-fQwsR0lRyHsDeDE7A1j8wV82RzfnqxQa4	magiclink			2025-08-23 16:12:16.582752+00	2025-08-23 16:12:24.968233+00	magiclink	2025-08-23 16:12:24.96817+00
2d2e07d0-223f-43f3-ae40-78b40d161227	b9776d2c-7739-458a-91ce-349d3968d007	e75271af-3551-4e15-a80f-83e6857c1634	s256	wxFWQOiySrz-zAsfPy5TsOOddTS1RJ5uYTWD25uuC28	email			2025-08-23 16:20:20.635966+00	2025-08-23 16:20:20.635966+00	email/signup	\N
00268377-a4ac-47b2-80f1-806d23296344	b9776d2c-7739-458a-91ce-349d3968d007	a42034f5-34a6-42ed-bec2-32e99131089f	s256	yZzJsoT9BvF5gA15wE8YzBVZee2Ode9FF18ShEJOlkE	email			2025-08-23 16:31:09.516264+00	2025-08-23 16:31:09.516264+00	email/signup	\N
c76196b3-8636-4501-8aeb-db2b4d3ba5e1	b9776d2c-7739-458a-91ce-349d3968d007	8f8398be-58fe-4816-a57e-5047a67dcbf4	s256	SQ81opRNdqnGZDvdYWP1BDqdMWboAONQs-AQHI1u-eE	email			2025-08-23 16:34:30.576771+00	2025-08-23 16:34:30.576771+00	email/signup	\N
01d82880-ce37-4a27-a3f8-66c73f76da6d	46a5023d-fb98-4e9b-8935-e20f27692a56	548c61ba-a1c5-412e-934e-727eb141e7a2	s256	foKN4y39zrD0G7oKlUE4etmspYslj8cb1QM58BxAUxA	magiclink			2025-08-23 19:36:47.329509+00	2025-08-23 19:37:04.479304+00	magiclink	2025-08-23 19:37:04.47861+00
944ae438-078c-47d3-ad25-058074dea858	b9776d2c-7739-458a-91ce-349d3968d007	57db303c-17b7-4fb6-b607-98adeea188dd	s256	OLlwjV3XThom7iBfbaZuVaiPZeiFflOdnp5NCQfKBJQ	email			2025-08-23 19:40:29.74948+00	2025-08-23 19:40:29.74948+00	email/signup	\N
53c93baa-dc83-4a64-b5b8-348fd90a7e0a	46a5023d-fb98-4e9b-8935-e20f27692a56	e1d99468-e924-4482-b7e9-b723fc0ce86c	s256	zBVHbP41xv_de7CI0LwQmCsX5XFvgdMdhrt77c1BekU	magiclink			2025-08-23 19:41:36.77062+00	2025-08-23 19:41:46.413703+00	magiclink	2025-08-23 19:41:46.413659+00
e37fad37-ada7-4d86-b69b-348747da992a	b9776d2c-7739-458a-91ce-349d3968d007	1e3e6c02-da4b-4f0c-8156-c0a319d1c8cb	s256	J3-hG7lN_1L-hr5ebZaR4mugcA-KlQqRkaocF3KY__E	email			2025-08-23 19:51:01.990658+00	2025-08-23 19:51:01.990658+00	email/signup	\N
8a91a7eb-1e1a-479d-9649-0de7022bd72d	46a5023d-fb98-4e9b-8935-e20f27692a56	95dfdf88-14b1-467e-b466-bff9adf0dce5	s256	0jrsqVFB3mB1DDLlvLowuxDI2DKVi2JPJD8lrMKXz60	magiclink			2025-08-23 19:51:51.078676+00	2025-08-23 19:52:01.919727+00	magiclink	2025-08-23 19:52:01.919684+00
f454cfd7-baae-4f1a-924f-94a07ba6c6df	b9776d2c-7739-458a-91ce-349d3968d007	a4f831d9-bbaf-4379-9ebb-2789bb84b563	s256	gUJljOT5dKxRq3bxC3KT7G_0fAaAf-Dt1VyTE2v4Ys8	email			2025-08-23 19:54:22.178648+00	2025-08-23 19:54:22.178648+00	email/signup	\N
d97d2bc2-3318-41d0-a09f-59bbae77f680	46a5023d-fb98-4e9b-8935-e20f27692a56	8d6e372c-f204-41bd-a60a-c1b34cce992d	s256	f6x2-1C2nDu2Vli-cU4pu4C3VnVDeDHjCXeYQx52Sdc	magiclink			2025-08-23 19:54:36.386988+00	2025-08-23 19:54:52.625042+00	magiclink	2025-08-23 19:54:52.624997+00
07696280-d30f-4167-ae61-c483114c3cbd	46a5023d-fb98-4e9b-8935-e20f27692a56	3ceb904e-be96-49c3-a06a-c351d8b6b221	s256	wIlZyGRjU-p_6cR12xk58hw6GHUPjt3_DJMZOc1nn-k	magiclink			2025-08-23 19:55:45.225424+00	2025-08-23 19:55:57.225209+00	magiclink	2025-08-23 19:55:57.225174+00
32c2ee6b-c03f-4afd-ba56-a709e839ad92	b9776d2c-7739-458a-91ce-349d3968d007	7c6beba4-5dc4-4a35-baa5-542833dea87f	s256	pCNGKcCaqJNGIqp-cbU5G7ezVWMNBoL7wqOjGGqJ95g	email			2025-08-23 19:59:20.647496+00	2025-08-23 19:59:20.647496+00	email/signup	\N
d374cc6a-8417-4871-b2de-34de9ab45aad	46a5023d-fb98-4e9b-8935-e20f27692a56	18ff296b-5f5e-4892-a8a5-ba0c4170e842	s256	CqQV7k8mXFHh3VYi9-sGwuioUqecxpBKYOJ1B8KS8KA	magiclink			2025-08-23 20:02:49.722751+00	2025-08-23 20:03:01.170855+00	magiclink	2025-08-23 20:03:01.170807+00
ee0392fd-fc43-413a-8ae6-57765983cc2d	b9776d2c-7739-458a-91ce-349d3968d007	6c1cf504-39c5-4da8-9aeb-20daa5373b65	s256	2WM_MSy_p6Fcv1L_e7igm22p7-tFO1IZTdZG5azK9Lg	email			2025-08-23 20:06:44.534475+00	2025-08-23 20:06:44.534475+00	email/signup	\N
c09eff31-092a-4b8f-9719-75898d511146	46a5023d-fb98-4e9b-8935-e20f27692a56	4c21438c-a2e9-4d37-9cf7-c17001d10311	s256	NMu8wlB5Du2tUeOM5m_9txCb2tOG_fYB_Qv3nj7Iszc	magiclink			2025-08-23 20:10:20.124029+00	2025-08-23 20:10:34.138384+00	magiclink	2025-08-23 20:10:34.138342+00
effda5f7-0016-493e-87b2-d2875a0facd4	b9776d2c-7739-458a-91ce-349d3968d007	914a48ae-5d7e-4f33-aa15-800bd397b3f5	s256	h-c3EPpPFFwgBC1TlagtZTzuxtD8oN9L2CYVfSw5_W0	email			2025-08-23 22:07:53.1877+00	2025-08-23 22:07:53.1877+00	email/signup	\N
88ebc2f0-5a53-4d63-978d-c240302d9440	46a5023d-fb98-4e9b-8935-e20f27692a56	643bbbe0-2542-4d20-b184-263b9c49bfc9	s256	h6HdimWpIh3wuyC8ZGQBfBaqLbxuFpbD8-v7vYcjYtY	magiclink			2025-08-23 22:17:11.719758+00	2025-08-23 22:17:26.777052+00	magiclink	2025-08-23 22:17:26.776991+00
2376634d-719b-44c5-b561-127ebb2d1d92	46a5023d-fb98-4e9b-8935-e20f27692a56	f35c5b42-d41a-49de-bd3a-7c51cb83b1ff	s256	4J0_23BA5QNu7UI91Vwuzb9nM4Kl4rGUxK0q8kNKiLI	magiclink			2025-08-23 22:28:05.148419+00	2025-08-23 22:28:15.786736+00	magiclink	2025-08-23 22:28:15.786688+00
2d04edc1-89bc-46f6-ad04-6d4d9a41d040	46a5023d-fb98-4e9b-8935-e20f27692a56	a842a00d-1e82-43c3-a1eb-68025b9a2348	s256	au9S78-YPMPRmX0c_AsButFKj44YIMiXCUXhILUNk6w	magiclink			2025-08-23 22:44:18.750368+00	2025-08-23 22:44:18.750368+00	magiclink	\N
9201df29-1023-4ac6-9e31-4308e0f5fa69	46a5023d-fb98-4e9b-8935-e20f27692a56	003c77e0-b512-4cf3-9f46-1bc09331d922	s256	xtsnAgFwn4VfqcUR_MFor4I61RC6tnMvVup5DE4-wh0	magiclink			2025-08-23 22:45:21.892221+00	2025-08-23 22:45:43.682237+00	magiclink	2025-08-23 22:45:43.682193+00
dcf8e61e-011e-4448-b3e4-26e3ef31c4c4	46a5023d-fb98-4e9b-8935-e20f27692a56	09ccb80a-95f6-403f-8bdb-8340c96dfa4b	s256	RE3zQ5S6CgD3rqyKd5d1x3JBsv6GpZeeOT0hoRcVA40	magiclink			2025-08-23 22:47:34.311237+00	2025-08-23 22:47:50.178067+00	magiclink	2025-08-23 22:47:50.178018+00
\.


--
-- Data for Name: identities; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.identities (provider_id, user_id, identity_data, provider, last_sign_in_at, created_at, updated_at, id) FROM stdin;
b9776d2c-7739-458a-91ce-349d3968d007	b9776d2c-7739-458a-91ce-349d3968d007	{"sub": "b9776d2c-7739-458a-91ce-349d3968d007", "email": "test@example.com.com", "email_verified": false, "phone_verified": false}	email	2025-08-23 15:58:18.978745+00	2025-08-23 15:58:18.978792+00	2025-08-23 15:58:18.978792+00	4b68671d-33bd-46d9-96d2-96a3803c017b
ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	{"sub": "ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc", "email": "anlouis4@gmail.com", "email_verified": true, "phone_verified": false}	email	2025-08-19 01:41:29.021406+00	2025-08-19 01:41:29.021463+00	2025-08-19 01:41:29.021463+00	d007bf87-3537-413f-8837-dd5ddace48df
dc3e7544-f943-4483-ab17-0a34d3d4c8be	dc3e7544-f943-4483-ab17-0a34d3d4c8be	{"sub": "dc3e7544-f943-4483-ab17-0a34d3d4c8be", "email": "support@hotmail.pro", "email_verified": false, "phone_verified": false}	email	2025-08-24 07:02:31.543254+00	2025-08-24 07:02:31.543313+00	2025-08-24 07:02:31.543313+00	d38b283a-4c7f-4578-824d-ec1dd534ae1a
46a5023d-fb98-4e9b-8935-e20f27692a56	46a5023d-fb98-4e9b-8935-e20f27692a56	{"sub": "46a5023d-fb98-4e9b-8935-e20f27692a56", "email": "support@autowriter.pro", "email_verified": true, "phone_verified": false}	email	2025-08-23 15:11:21.310461+00	2025-08-23 15:11:21.313649+00	2025-08-23 15:11:21.313649+00	3de9f0fe-2507-4039-9675-9019d332ff43
\.


--
-- Data for Name: instances; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.instances (id, uuid, raw_base_config, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: mfa_amr_claims; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.mfa_amr_claims (session_id, created_at, updated_at, authentication_method, id) FROM stdin;
f85be3f2-66aa-4f1c-8bcf-205e6d2d80a0	2025-08-24 03:54:56.441012+00	2025-08-24 03:54:56.441012+00	otp	c759359a-a3bc-480d-9ecf-13581dc5f175
7ea87bab-0bf6-48fe-9338-cd2f7e867474	2025-08-24 04:01:42.405596+00	2025-08-24 04:01:42.405596+00	otp	da92f36c-b4e3-4f1a-a65f-21dd62cb83b3
6713e81b-80ce-44fc-a4e3-950e448de2a7	2025-08-24 04:06:36.657097+00	2025-08-24 04:06:36.657097+00	otp	0be3a0d5-9ea7-49d6-9071-3b3976003149
d8594db8-c018-453b-b489-88b9fc4ba174	2025-08-24 05:06:30.077984+00	2025-08-24 05:06:30.077984+00	otp	c9928923-c042-4b1c-b6ae-f81919730248
4a9edf75-b58c-45b8-92fa-cb06a033e77f	2025-08-24 06:41:19.35719+00	2025-08-24 06:41:19.35719+00	otp	f8efebad-846b-449d-b1dc-c8a505f39efd
5d5c4c23-7d30-4a4b-a9c9-46b6e59ed6c2	2025-08-24 07:03:19.327473+00	2025-08-24 07:03:19.327473+00	otp	1fdab574-a74c-4b2d-9ca3-cdc3264aadfe
7d7097cd-0bb0-40d6-b8a5-2a652ad2d7f3	2025-08-24 07:11:58.133679+00	2025-08-24 07:11:58.133679+00	otp	c8c32ab0-d535-4082-92fa-853b20cf8979
d760590c-89a7-4ec2-9ff3-c0b5e6c4fdf1	2025-08-30 05:48:43.882883+00	2025-08-30 05:48:43.882883+00	otp	0a96561d-67fd-47fc-b4d2-a70a82cfd426
fa617c24-ae06-48c7-907e-a615057e40ac	2025-09-01 03:03:26.024498+00	2025-09-01 03:03:26.024498+00	otp	159a0bae-e627-43a1-824b-33b3cd1f6b74
788924ac-3c41-49be-8394-9e8af23d7c72	2025-09-01 03:47:13.773713+00	2025-09-01 03:47:13.773713+00	otp	70726534-33eb-48cc-a1c6-8c99feb1c899
89f03a4d-f1ad-4c9c-91a1-91410eb73059	2025-09-01 04:00:49.595454+00	2025-09-01 04:00:49.595454+00	otp	019e7669-ec39-479f-aa82-e2ee4a3e0fae
73e09f53-7509-42a5-8c2e-a0603da66d73	2025-09-01 04:10:21.379064+00	2025-09-01 04:10:21.379064+00	otp	67d1b0ea-ef35-4a27-90eb-cf87ea1904d9
dd058d81-3bdd-431e-93ad-3f9305c45f6c	2025-09-01 07:03:29.427427+00	2025-09-01 07:03:29.427427+00	otp	ce503009-d298-4715-8006-c27fa84cfbb4
7b8912b0-1735-483e-bf17-1bc0648428fa	2025-09-02 01:47:19.893722+00	2025-09-02 01:47:19.893722+00	otp	fd69ad4b-efaa-4efc-88eb-baf89ed97fe8
\.


--
-- Data for Name: mfa_challenges; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.mfa_challenges (id, factor_id, created_at, verified_at, ip_address, otp_code, web_authn_session_data) FROM stdin;
\.


--
-- Data for Name: mfa_factors; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.mfa_factors (id, user_id, friendly_name, factor_type, status, created_at, updated_at, secret, phone, last_challenged_at, web_authn_credential, web_authn_aaguid) FROM stdin;
\.


--
-- Data for Name: oauth_clients; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.oauth_clients (id, client_id, client_secret_hash, registration_type, redirect_uris, grant_types, client_name, client_uri, logo_uri, created_at, updated_at, deleted_at) FROM stdin;
\.


--
-- Data for Name: one_time_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.one_time_tokens (id, user_id, token_type, token_hash, relates_to, created_at, updated_at) FROM stdin;
eb9e8f00-93f8-488d-bd4c-f75dfc7be59c	b9776d2c-7739-458a-91ce-349d3968d007	confirmation_token	pkce_7fef35712459b572046af84cb15c7fc6ac668ff2ea61577cc1dc39d9	test@example.com.com	2025-08-23 22:07:53.617197	2025-08-23 22:07:53.617197
8be3e5ef-485c-4c51-ac5b-bc752fa101bb	dc3e7544-f943-4483-ab17-0a34d3d4c8be	confirmation_token	dc5b7dfa63e910a7d3d6dd4424d36a091f4c8d66a1f68b65d0273edd	support@hotmail.pro	2025-08-24 07:02:31.805835	2025-08-24 07:02:31.805835
\.


--
-- Data for Name: refresh_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.refresh_tokens (instance_id, id, token, user_id, revoked, created_at, updated_at, parent, session_id) FROM stdin;
00000000-0000-0000-0000-000000000000	20	5dyo5vpi2ori	46a5023d-fb98-4e9b-8935-e20f27692a56	f	2025-08-24 03:54:56.406346+00	2025-08-24 03:54:56.406346+00	\N	f85be3f2-66aa-4f1c-8bcf-205e6d2d80a0
00000000-0000-0000-0000-000000000000	21	j3z5oojvagnm	46a5023d-fb98-4e9b-8935-e20f27692a56	f	2025-08-24 04:01:42.402378+00	2025-08-24 04:01:42.402378+00	\N	7ea87bab-0bf6-48fe-9338-cd2f7e867474
00000000-0000-0000-0000-000000000000	22	luhsd2rq7e4n	46a5023d-fb98-4e9b-8935-e20f27692a56	f	2025-08-24 04:06:36.65317+00	2025-08-24 04:06:36.65317+00	\N	6713e81b-80ce-44fc-a4e3-950e448de2a7
00000000-0000-0000-0000-000000000000	23	5c3jockohfi3	46a5023d-fb98-4e9b-8935-e20f27692a56	f	2025-08-24 05:06:30.054421+00	2025-08-24 05:06:30.054421+00	\N	d8594db8-c018-453b-b489-88b9fc4ba174
00000000-0000-0000-0000-000000000000	24	rlawdkfxnnya	46a5023d-fb98-4e9b-8935-e20f27692a56	f	2025-08-24 06:41:19.3325+00	2025-08-24 06:41:19.3325+00	\N	4a9edf75-b58c-45b8-92fa-cb06a033e77f
00000000-0000-0000-0000-000000000000	25	yxompdfmomfc	46a5023d-fb98-4e9b-8935-e20f27692a56	f	2025-08-24 07:03:19.299571+00	2025-08-24 07:03:19.299571+00	\N	5d5c4c23-7d30-4a4b-a9c9-46b6e59ed6c2
00000000-0000-0000-0000-000000000000	26	rnuuyfweuml2	46a5023d-fb98-4e9b-8935-e20f27692a56	f	2025-08-24 07:11:58.12965+00	2025-08-24 07:11:58.12965+00	\N	7d7097cd-0bb0-40d6-b8a5-2a652ad2d7f3
00000000-0000-0000-0000-000000000000	27	olbi5gqd2wts	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	f	2025-08-30 05:48:43.853149+00	2025-08-30 05:48:43.853149+00	\N	d760590c-89a7-4ec2-9ff3-c0b5e6c4fdf1
00000000-0000-0000-0000-000000000000	28	bfgrkyz5f6n6	46a5023d-fb98-4e9b-8935-e20f27692a56	f	2025-09-01 03:03:25.990749+00	2025-09-01 03:03:25.990749+00	\N	fa617c24-ae06-48c7-907e-a615057e40ac
00000000-0000-0000-0000-000000000000	29	4xqea3fry4j2	46a5023d-fb98-4e9b-8935-e20f27692a56	f	2025-09-01 03:47:13.753159+00	2025-09-01 03:47:13.753159+00	\N	788924ac-3c41-49be-8394-9e8af23d7c72
00000000-0000-0000-0000-000000000000	30	jygobtmdvuom	46a5023d-fb98-4e9b-8935-e20f27692a56	f	2025-09-01 04:00:49.587028+00	2025-09-01 04:00:49.587028+00	\N	89f03a4d-f1ad-4c9c-91a1-91410eb73059
00000000-0000-0000-0000-000000000000	31	m2dfqc4p3tuw	46a5023d-fb98-4e9b-8935-e20f27692a56	f	2025-09-01 04:10:21.375839+00	2025-09-01 04:10:21.375839+00	\N	73e09f53-7509-42a5-8c2e-a0603da66d73
00000000-0000-0000-0000-000000000000	32	wd45h3rpuyb2	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	f	2025-09-01 07:03:29.397315+00	2025-09-01 07:03:29.397315+00	\N	dd058d81-3bdd-431e-93ad-3f9305c45f6c
00000000-0000-0000-0000-000000000000	33	d5gembfe2w7s	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	f	2025-09-02 01:47:19.862192+00	2025-09-02 01:47:19.862192+00	\N	7b8912b0-1735-483e-bf17-1bc0648428fa
\.


--
-- Data for Name: saml_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.saml_providers (id, sso_provider_id, entity_id, metadata_xml, metadata_url, attribute_mapping, created_at, updated_at, name_id_format) FROM stdin;
\.


--
-- Data for Name: saml_relay_states; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.saml_relay_states (id, sso_provider_id, request_id, for_email, redirect_to, created_at, updated_at, flow_state_id) FROM stdin;
\.


--
-- Data for Name: schema_migrations; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.schema_migrations (version) FROM stdin;
20171026211738
20171026211808
20171026211834
20180103212743
20180108183307
20180119214651
20180125194653
00
20210710035447
20210722035447
20210730183235
20210909172000
20210927181326
20211122151130
20211124214934
20211202183645
20220114185221
20220114185340
20220224000811
20220323170000
20220429102000
20220531120530
20220614074223
20220811173540
20221003041349
20221003041400
20221011041400
20221020193600
20221021073300
20221021082433
20221027105023
20221114143122
20221114143410
20221125140132
20221208132122
20221215195500
20221215195800
20221215195900
20230116124310
20230116124412
20230131181311
20230322519590
20230402418590
20230411005111
20230508135423
20230523124323
20230818113222
20230914180801
20231027141322
20231114161723
20231117164230
20240115144230
20240214120130
20240306115329
20240314092811
20240427152123
20240612123726
20240729123726
20240802193726
20240806073726
20241009103726
20250717082212
20250731150234
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.sessions (id, user_id, created_at, updated_at, factor_id, aal, not_after, refreshed_at, user_agent, ip, tag) FROM stdin;
f85be3f2-66aa-4f1c-8bcf-205e6d2d80a0	46a5023d-fb98-4e9b-8935-e20f27692a56	2025-08-24 03:54:56.389502+00	2025-08-24 03:54:56.389502+00	\N	aal1	\N	\N	Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Safari/605.1.15	172.7.156.193	\N
7ea87bab-0bf6-48fe-9338-cd2f7e867474	46a5023d-fb98-4e9b-8935-e20f27692a56	2025-08-24 04:01:42.399406+00	2025-08-24 04:01:42.399406+00	\N	aal1	\N	\N	Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Safari/605.1.15	172.7.156.193	\N
6713e81b-80ce-44fc-a4e3-950e448de2a7	46a5023d-fb98-4e9b-8935-e20f27692a56	2025-08-24 04:06:36.650788+00	2025-08-24 04:06:36.650788+00	\N	aal1	\N	\N	Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Safari/605.1.15	172.7.156.193	\N
d8594db8-c018-453b-b489-88b9fc4ba174	46a5023d-fb98-4e9b-8935-e20f27692a56	2025-08-24 05:06:30.044522+00	2025-08-24 05:06:30.044522+00	\N	aal1	\N	\N	Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Safari/605.1.15	172.7.156.193	\N
4a9edf75-b58c-45b8-92fa-cb06a033e77f	46a5023d-fb98-4e9b-8935-e20f27692a56	2025-08-24 06:41:19.316793+00	2025-08-24 06:41:19.316793+00	\N	aal1	\N	\N	Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Safari/605.1.15	172.7.156.193	\N
5d5c4c23-7d30-4a4b-a9c9-46b6e59ed6c2	46a5023d-fb98-4e9b-8935-e20f27692a56	2025-08-24 07:03:19.283391+00	2025-08-24 07:03:19.283391+00	\N	aal1	\N	\N	Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Safari/605.1.15	172.7.156.193	\N
7d7097cd-0bb0-40d6-b8a5-2a652ad2d7f3	46a5023d-fb98-4e9b-8935-e20f27692a56	2025-08-24 07:11:58.127385+00	2025-08-24 07:11:58.127385+00	\N	aal1	\N	\N	Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Safari/605.1.15	172.7.156.193	\N
d760590c-89a7-4ec2-9ff3-c0b5e6c4fdf1	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	2025-08-30 05:48:43.838021+00	2025-08-30 05:48:43.838021+00	\N	aal1	\N	\N	Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36	172.7.156.193	\N
fa617c24-ae06-48c7-907e-a615057e40ac	46a5023d-fb98-4e9b-8935-e20f27692a56	2025-09-01 03:03:25.97355+00	2025-09-01 03:03:25.97355+00	\N	aal1	\N	\N	Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Safari/605.1.15	172.7.156.193	\N
788924ac-3c41-49be-8394-9e8af23d7c72	46a5023d-fb98-4e9b-8935-e20f27692a56	2025-09-01 03:47:13.743964+00	2025-09-01 03:47:13.743964+00	\N	aal1	\N	\N	Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Safari/605.1.15	172.7.156.193	\N
89f03a4d-f1ad-4c9c-91a1-91410eb73059	46a5023d-fb98-4e9b-8935-e20f27692a56	2025-09-01 04:00:49.580196+00	2025-09-01 04:00:49.580196+00	\N	aal1	\N	\N	Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Safari/605.1.15	172.7.156.193	\N
73e09f53-7509-42a5-8c2e-a0603da66d73	46a5023d-fb98-4e9b-8935-e20f27692a56	2025-09-01 04:10:21.373264+00	2025-09-01 04:10:21.373264+00	\N	aal1	\N	\N	Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Safari/605.1.15	172.7.156.193	\N
dd058d81-3bdd-431e-93ad-3f9305c45f6c	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	2025-09-01 07:03:29.381877+00	2025-09-01 07:03:29.381877+00	\N	aal1	\N	\N	Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36	172.7.156.193	\N
7b8912b0-1735-483e-bf17-1bc0648428fa	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	2025-09-02 01:47:19.846204+00	2025-09-02 01:47:19.846204+00	\N	aal1	\N	\N	Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36 Edg/131.0.0.0	172.7.156.193	\N
\.


--
-- Data for Name: sso_domains; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.sso_domains (id, sso_provider_id, domain, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: sso_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.sso_providers (id, resource_id, created_at, updated_at, disabled) FROM stdin;
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, invited_at, confirmation_token, confirmation_sent_at, recovery_token, recovery_sent_at, email_change_token_new, email_change, email_change_sent_at, last_sign_in_at, raw_app_meta_data, raw_user_meta_data, is_super_admin, created_at, updated_at, phone, phone_confirmed_at, phone_change, phone_change_token, phone_change_sent_at, email_change_token_current, email_change_confirm_status, banned_until, reauthentication_token, reauthentication_sent_at, is_sso_user, deleted_at, is_anonymous) FROM stdin;
00000000-0000-0000-0000-000000000000	dc3e7544-f943-4483-ab17-0a34d3d4c8be	authenticated	authenticated	support@hotmail.pro	$2a$10$MiBQfNikswfU2X01YlzZzuOfxQ0Z2jVnyNLMhurJyClWzYlIUEmFm	\N	\N	dc5b7dfa63e910a7d3d6dd4424d36a091f4c8d66a1f68b65d0273edd	2025-08-24 07:02:31.574884+00		\N			\N	\N	{"provider": "email", "providers": ["email"]}	{"sub": "dc3e7544-f943-4483-ab17-0a34d3d4c8be", "email": "support@hotmail.pro", "email_verified": false, "phone_verified": false}	\N	2025-08-24 07:02:31.505969+00	2025-08-24 07:02:31.797632+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	authenticated	authenticated	anlouis4@gmail.com	$2a$10$yh8a59iozENXjgQ1eCorB.GyvmY2jg0ZJkHiHnyR/YEIhpmGIUFVG	2025-08-19 01:42:05.306801+00	\N		2025-08-19 01:41:29.05406+00		2025-09-02 01:46:40.307892+00			\N	2025-09-02 01:47:19.845444+00	{"provider": "email", "providers": ["email"]}	{"sub": "ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc", "role": "admin", "email": "anlouis4@gmail.com", "email_verified": true, "phone_verified": false}	\N	2025-08-19 01:41:28.984594+00	2025-09-02 01:47:19.890536+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	46a5023d-fb98-4e9b-8935-e20f27692a56	authenticated	authenticated	support@autowriter.pro	$2a$10$dieQFnlsjTkd/3MNJ4tHpeJzHOKkn9aJy1i1qjZGrRirzSqvl1C4G	2025-08-23 15:12:09.69804+00	\N		2025-08-23 15:11:21.328566+00		2025-09-01 04:10:09.487166+00			\N	2025-09-01 04:10:21.373192+00	{"provider": "email", "providers": ["email"]}	{"sub": "46a5023d-fb98-4e9b-8935-e20f27692a56", "email": "support@autowriter.pro", "email_verified": true, "phone_verified": false}	\N	2025-08-23 15:11:21.299055+00	2025-09-01 04:10:21.378562+00	\N	\N			\N		0	\N		\N	f	\N	f
00000000-0000-0000-0000-000000000000	b9776d2c-7739-458a-91ce-349d3968d007	authenticated	authenticated	test@example.com.com	$2a$10$eErnZ2Wzd0KufTWBh1B1.OHj.zKvdaLr07LMbhpZifkW8DkpulerS	\N	\N	pkce_7fef35712459b572046af84cb15c7fc6ac668ff2ea61577cc1dc39d9	2025-08-23 22:07:53.208602+00		\N			\N	\N	{"provider": "email", "providers": ["email"]}	{"sub": "b9776d2c-7739-458a-91ce-349d3968d007", "email": "test@example.com.com", "email_verified": false, "phone_verified": false}	\N	2025-08-23 15:58:18.973839+00	2025-08-23 22:07:53.592187+00	\N	\N			\N		0	\N		\N	f	\N	f
\.


--
-- Data for Name: accounts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.accounts (id, user_id, type, provider, provider_account_id, refresh_token, access_token, expires_at, token_type, scope, id_token, session_state, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: analytics; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.analytics (id, user_id, session_id, page_visited, time_spent_seconds, actions_performed, content_id, content_type, engagement_score, completion_rate, device_type, browser_info, ip_address, conversion_event, revenue_impact, created_at, updated_at) FROM stdin;
1bb102f9-f006-4455-9699-fcfaf625f904	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	\N	/dashboard	180	5	\N	dashboard_view	0.75	1.00	desktop	\N	\N	\N	0.00	2025-08-27 02:31:30.162127+00	2025-08-27 02:31:30.162127+00
8cf45e04-30b8-4c95-9893-ac8d8395405b	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	\N	/app/autowriter	420	8	\N	content_generation	0.85	0.90	desktop	\N	\N	\N	0.00	2025-08-27 02:31:30.162127+00	2025-08-27 02:31:30.162127+00
fecb09f8-11a8-438c-965c-b3fbf93752a6	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	\N	/pricing	120	3	\N	pricing_view	0.45	0.60	desktop	\N	\N	upgrade_interest	0.00	2025-08-27 02:31:30.162127+00	2025-08-27 02:31:30.162127+00
\.


--
-- Data for Name: api_keys; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.api_keys (id, key_name, key_description, key_type, key_category, api_key_hash, api_key_prefix, key_secret_hash, key_salt, user_id, created_by, owned_by_organization, permissions, allowed_ips, allowed_domains, allowed_user_agents, access_level, rate_limit_per_minute, rate_limit_per_hour, rate_limit_per_day, quota_monthly_requests, quota_monthly_tokens, total_requests, total_tokens_used, requests_this_month, tokens_used_this_month, last_request_at, last_token_usage_at, is_active, is_revoked, revoked_at, revoked_reason, revoked_by, expires_at, rotation_enabled, rotation_interval_days, last_rotated_at, next_rotation_at, audit_enabled, compliance_tags, data_classification, webhook_url, webhook_secret, webhook_events, integration_config, response_time_threshold_ms, error_rate_threshold, health_check_enabled, health_check_interval_minutes, last_health_check, health_status, cost_per_request, cost_per_token, monthly_cost_limit, billing_account_id, created_at, updated_at) FROM stdin;
dc878a47-d982-4cc2-98d5-be4188f1569f	Admin Content Generation API	Full access API key for content generation and management	admin	content_generation	6f89d414803a006fdab40761cfa24d18b386da8728696f83d65a551f529b53ad	ak_live_admin	\N	\N	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	\N	{"read": true, "admin": true, "write": true, "delete": true}	\N	\N	\N	admin	1000	50000	1000000	1000000	10000000	0	0	0	0	\N	\N	t	f	\N	\N	\N	\N	f	90	\N	\N	t	{admin,content,full_access}	confidential	https://webhook.site/admin-content	\N	{content.created,content.updated,content.deleted}	{"model": "gpt-4", "max_tokens": 4000}	5000	5.00	f	15	\N	unknown	0.001000	0.000001	\N	\N	2025-08-27 04:28:21.670684+00	2025-08-27 04:28:21.670684+00
003b457f-0740-46df-8024-7fcec1adfcde	User Analytics API	Standard API key for user analytics and reporting	user_api	analytics	3799f34538e735f38b65bdce99e1f8408c07a4e3553c60ff546e3aca42085a95	ak_live_user	\N	\N	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	\N	{"read": true, "write": false, "delete": false}	\N	\N	\N	standard	100	5000	100000	100000	1000000	0	0	0	0	\N	\N	t	f	\N	\N	\N	\N	f	90	\N	\N	t	{user,analytics,readonly}	internal	\N	\N	{}	{"metrics": ["page_views", "engagement", "conversion"]}	5000	5.00	f	15	\N	unknown	0.001000	0.000001	\N	\N	2025-08-27 04:28:21.670684+00	2025-08-27 04:28:21.670684+00
8fc5321e-8b01-46e0-9c9d-2b7ced3706e7	Webhook Integration Key	API key for webhook integrations and third-party services	webhook	third_party	ab7cac52c4550efb9dab16494f2cbd0192faa84936122046c66399522e9d7faf	ak_live_web	\N	\N	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	\N	{"read": true, "write": true, "delete": false}	\N	\N	\N	elevated	500	25000	500000	500000	5000000	0	0	0	0	\N	\N	t	f	\N	\N	\N	\N	f	90	\N	\N	t	{webhook,integration,third_party}	internal	https://webhook.site/autowriter-integration	\N	{user.registered,content.generated,billing.updated}	{"retry_attempts": 3, "timeout_seconds": 30}	5000	5.00	f	15	\N	unknown	0.001000	0.000001	\N	\N	2025-08-27 04:28:21.670684+00	2025-08-27 04:28:21.670684+00
d568a0b0-080f-467e-a8c8-e0f6083986df	Test Development Key	Development and testing API key with limited permissions	test	custom	7e698230fe8573d8067828981c09cd4f0ff1a21693852b7dbab92756e4e4f97d	ak_test_dev	\N	\N	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	\N	{"read": true, "write": true, "delete": false}	\N	\N	\N	standard	50	1000	10000	10000	100000	0	0	0	0	\N	\N	t	f	\N	\N	\N	\N	f	90	\N	\N	t	{test,development,limited}	internal	\N	\N	{}	{"debug_mode": true, "environment": "development"}	5000	5.00	f	15	\N	unknown	0.001000	0.000001	\N	\N	2025-08-27 04:28:21.670684+00	2025-08-27 04:28:21.670684+00
65ac5fc8-8b66-4efb-96fb-c88061ac6d29	Service Account Key	Service account API key for automated processes	service_account	system_admin	6f10ce2409a0914ce0dc6caa0c3e8b58760d4e3651a100519321c67c12d1f3e3	ak_service	\N	\N	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	\N	{"read": true, "write": true, "delete": true, "system": true}	\N	\N	\N	system	2000	100000	2000000	2000000	20000000	0	0	0	0	\N	\N	t	f	\N	\N	\N	\N	f	90	\N	\N	t	{service,system,automation}	restricted	\N	\N	{}	{"automated": true, "batch_processing": true}	5000	5.00	f	15	\N	unknown	0.001000	0.000001	\N	\N	2025-08-27 04:28:21.670684+00	2025-08-27 04:28:21.670684+00
\.


--
-- Data for Name: audit_logs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.audit_logs (id, event_type, event_category, event_severity, user_id, session_id, user_email, user_role, ip_address, user_agent, location_data, event_description, event_details, affected_resource_type, affected_resource_id, affected_resource_name, application_version, environment, module, function_name, stack_trace, execution_time_ms, memory_usage_mb, cpu_usage_percent, security_level, compliance_tags, retention_period_days, is_sensitive, old_values, new_values, change_summary, parent_event_id, correlation_id, transaction_id, processing_status, processing_notes, processed_at, created_at, updated_at) FROM stdin;
7ebb4f85-b9a2-4f75-9b68-2e5540331861	user_login	authentication	info	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	\N	anlouis4@gmail.com	admin	192.168.1.100	Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36	{}	Admin user logged in successfully	{"login_method": "email_password", "session_duration": 3600}	user_session	\N	Admin Login Session	\N	production	\N	\N	\N	\N	\N	\N	confidential	{gdpr,sox,pci}	3650	t	{}	{}	\N	\N	\N	\N	pending	\N	\N	2025-08-27 03:47:35.530645+00	2025-08-27 03:47:35.530645+00
33393471-b395-4d95-893f-103100c26a41	content_creation	content_management	info	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	\N	anlouis4@gmail.com	admin	192.168.1.100	Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36	{}	New blog post created	{"word_count": 1500, "tokens_used": 750, "content_type": "blog_post"}	content	\N	AI Writing Guide Blog Post	\N	production	\N	\N	\N	\N	\N	\N	internal	{gdpr,content_audit}	2555	f	{}	{}	\N	\N	\N	\N	pending	\N	\N	2025-08-27 03:47:35.530645+00	2025-08-27 03:47:35.530645+00
3cc0bd32-d31b-42c9-b70a-a2b42c865a07	admin_action	administration	error	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	\N	anlouis4@gmail.com	admin	192.168.1.100	Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36	{}	User role modified	{"action": "role_change", "new_role": "moderator", "old_role": "user", "target_user": "user123"}	user	\N	User Role Modification	\N	production	\N	\N	\N	\N	\N	\N	restricted	{admin_audit,user_management}	3650	t	{}	{}	\N	\N	\N	\N	pending	\N	\N	2025-08-27 03:47:35.530645+00	2025-08-27 03:47:35.530645+00
1d121f8e-c828-42f5-8d6d-f09c6bd4fc4f	billing_change	billing	info	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	\N	anlouis4@gmail.com	admin	192.168.1.100	Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36	{}	Subscription plan upgraded	{"new_plan": "Grow", "old_plan": "Launch", "price_change": 89.99}	subscription	\N	Plan Upgrade: Launch to Grow	\N	production	\N	\N	\N	\N	\N	\N	internal	{billing_audit,subscription_change}	2555	f	{}	{}	\N	\N	\N	\N	pending	\N	\N	2025-08-27 03:47:35.530645+00	2025-08-27 03:47:35.530645+00
1543462c-70a7-41c7-bd21-74037815531c	system_event	system_operations	info	\N	\N	\N	\N	127.0.0.1	AutoWriter System Service	{}	Daily backup completed successfully	{"size_gb": 2.5, "backup_type": "full", "duration_minutes": 15}	system	\N	Daily Backup Process	\N	production	\N	\N	\N	\N	\N	\N	internal	{system_audit,backup_verification}	2555	f	{}	{}	\N	\N	\N	\N	pending	\N	\N	2025-08-27 03:47:35.530645+00	2025-08-27 03:47:35.530645+00
c0c42e7f-8f41-413f-829e-6c6461c11203	security_event	security	error	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	\N	anlouis4@gmail.com	admin	203.0.113.45	Unknown User Agent	{}	Failed login attempt from suspicious IP	{"threat_level": "high", "ip_blacklisted": true, "failed_attempts": 5}	security	\N	Suspicious Login Attempt	\N	production	\N	\N	\N	\N	\N	\N	restricted	{security,compliance,incident}	3650	t	{}	{}	\N	\N	\N	\N	pending	\N	\N	2025-08-27 03:47:35.530645+00	2025-08-27 03:47:35.530645+00
\.


--
-- Data for Name: autowriter_usage; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.autowriter_usage (id, user_id, plan_name, monthly_allocation, tokens_left, tokens_used, period_label, period_start, period_end, created_at, updated_at) FROM stdin;
709da199-1de7-4648-aa86-ca937385fb8e	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	Launch	12000	12000	0	Current Period	2025-08-26 21:05:14.317003+00	2025-09-26 21:05:14.317003+00	2025-08-26 21:05:14.317003+00	2025-08-26 21:05:14.317003+00
\.


--
-- Data for Name: billing_periods; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.billing_periods (id, user_id, plan_name, period_start, period_end, tokens_allocated, tokens_used, tokens_remaining, rollover_tokens, billing_amount, payment_status, stripe_subscription_id, stripe_invoice_id, stripe_payment_intent_id, next_billing_date, auto_renew, cancellation_date, refund_amount, notes, created_at, updated_at) FROM stdin;
ed63cebb-7343-4fe4-9e93-a5376d11c203	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	Launch	2025-07-26 22:17:29.05954+00	2025-08-26 22:17:29.05954+00	12000	1800	10200	0	9.99	paid	\N	\N	\N	2025-09-26 22:17:29.05954+00	t	\N	0.00	\N	2025-08-26 22:17:29.05954+00	2025-08-26 22:17:29.05954+00
dff5ac77-ba3e-498f-96f4-8e7c3a440c8d	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	Grow	2025-06-26 22:39:36.258375+00	2025-07-26 22:39:36.258375+00	60000	45000	18000	3000	29.99	paid	\N	\N	\N	2025-09-26 22:39:36.258375+00	t	\N	0.00	\N	2025-08-26 22:39:36.258375+00	2025-08-26 22:39:36.258375+00
\.


--
-- Data for Name: content_downloads; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.content_downloads (id, user_id, draft_id, download_type, section_types, downloaded_at, ip_address, user_agent) FROM stdin;
\.


--
-- Data for Name: content_drafts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.content_drafts (id, user_id, title, content_type, topic, audience, goal, tone, length_setting, reading_level, main_content, sections, generation_config, word_count, estimated_tokens, version, previous_version_id, created_at, updated_at, expires_at, is_edited, reminder_sent_day5, reminder_sent_day7, tags, search_vector) FROM stdin;
\.


--
-- Data for Name: content_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.content_history (id, user_id, content_type, title, content, word_count, tokens_used, generation_cost, status, source_prompt, model_used, generation_time_ms, quality_score, tags, metadata, created_at, updated_at) FROM stdin;
32397c66-c998-46d7-adc3-4778449de449	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	blog_post	Getting Started with AutoWriter	AutoWriter is an AI-powered content creation platform that helps you generate high-quality content quickly and efficiently. Whether you need blog posts, newsletters, or social media content, AutoWriter has you covered with its advanced AI models and intuitive interface.	38	180	0.0180	generated	Write a blog post about getting started with AutoWriter	gpt-4	\N	4.50	{getting-started,ai-content,tutorial}	{}	2025-08-26 22:16:11.770842+00	2025-08-26 22:16:11.770842+00
d6c3d32e-03c9-4efb-862c-ff49c0b6b124	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	newsletter	Weekly AI Insights	This week we explore the latest developments in AI content generation and how they can benefit your business. From improved language models to better content optimization, discover what's new in the world of AI writing.	35	120	0.0480	generated	Write a newsletter about AI developments	gpt-4	\N	\N	{ai,newsletter,insights}	{}	2025-08-26 22:36:37.18858+00	2025-08-26 22:36:37.18858+00
\.


--
-- Data for Name: content_sections; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.content_sections (id, draft_id, section_type, section_title, content, order_index, word_count, character_count, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: download_tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.download_tokens (token, file_path, expires_at) FROM stdin;
ryzv9xa5jhewxtp4gbx5m	bonuses/zero_to_authority_playbook.pdf	2025-08-06 08:37:00.239+00
\.


--
-- Data for Name: downloads; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.downloads (id, user_id, title, content_type, file_name, file_size, word_count, file_url, content_preview, tags, created_at, updated_at) FROM stdin;
c6988a94-d42a-40a9-b1e2-6b4ecdecfcfd	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	The Future of AI in Content Creation	blog_post	ai-content-creation-blog.md	15420	2150	https://example.com/downloads/ai-content-creation-blog.md	Artificial Intelligence is revolutionizing how we create content. From automated writing assistants to intelligent content optimization...	{AI,"Content Creation",Technology,Marketing}	2025-08-22 15:30:23.328722+00	2025-08-24 15:30:23.328722+00
805743be-6915-4b32-ba2f-08c2cdcd7c73	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	Weekly Marketing Newsletter - Q4 Strategy	newsletter	q4-marketing-strategy-newsletter.md	8920	1480	https://example.com/downloads/q4-marketing-strategy-newsletter.md	As we approach the final quarter of the year, it's time to review our marketing strategies and prepare for the holiday season...	{Marketing,Strategy,Q4,Newsletter}	2025-08-19 15:30:23.328722+00	2025-08-24 15:30:23.328722+00
a565850b-2b1a-4e8e-9e53-477a2123fe4b	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	10 Social Media Tips for Small Businesses	social_media	social-media-tips-guide.md	6780	1130	https://example.com/downloads/social-media-tips-guide.md	Social media can be overwhelming for small business owners. Here are 10 practical tips to help you navigate the digital landscape...	{"Social Media","Small Business",Tips,Marketing}	2025-08-17 15:30:23.328722+00	2025-08-24 15:30:23.328722+00
2fd9b6ba-f27e-4990-ad2f-7452c7359789	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	Email Marketing Best Practices 2024	email	email-marketing-best-practices.md	12340	2050	https://example.com/downloads/email-marketing-best-practices.md	Email marketing continues to be one of the most effective channels for customer engagement. Here are the latest best practices...	{"Email Marketing","Best Practices",2024,"Customer Engagement"}	2025-08-14 15:30:23.328722+00	2025-08-24 15:30:23.328722+00
96b2091e-4394-4441-8fd5-48b8c4cd51fb	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	Complete Guide to SEO Content Optimization	blog_post	seo-content-optimization-guide.md	18760	3120	https://example.com/downloads/seo-content-optimization-guide.md	Search Engine Optimization is crucial for content visibility. This comprehensive guide covers everything you need to know...	{SEO,"Content Optimization","Search Engines","Digital Marketing"}	2025-08-10 15:30:23.328722+00	2025-08-24 15:30:23.328722+00
a92b4197-f17c-47f4-85b9-70c64d3cf15f	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	Product Launch Announcement Email	email	product-launch-announcement.md	4560	760	https://example.com/downloads/product-launch-announcement.md	We're excited to announce the launch of our newest product! This revolutionary solution addresses the key challenges...	{"Product Launch",Announcement,Email,Marketing}	2025-08-03 15:30:23.328722+00	2025-08-24 15:30:23.328722+00
71b93adc-696a-4d19-84d6-73d41e956ae2	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	Industry Trends Report 2024	blog_post	industry-trends-report-2024.md	22340	3720	https://example.com/downloads/industry-trends-report-2024.md	Our comprehensive analysis of industry trends reveals significant shifts in consumer behavior and market dynamics...	{"Industry Trends",2024,Analysis,"Market Research"}	2025-07-24 15:30:23.328722+00	2025-08-24 15:30:23.328722+00
80c33609-f46f-4891-80c7-168fc373f857	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	Customer Success Story: Tech Startup	blog_post	customer-success-story-tech-startup.md	13420	2230	https://example.com/downloads/customer-success-story-tech-startup.md	Discover how our solution helped a growing tech startup increase their conversion rates by 300% in just 6 months...	{"Customer Success","Case Study","Tech Startup",Conversion}	2025-07-24 15:30:23.328722+00	2025-08-24 15:30:23.328722+00
\.


--
-- Data for Name: drafts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.drafts (id, user_id, title, content, content_type, word_count, status, tags, metadata, created_at, updated_at) FROM stdin;
33e10853-d9a3-4981-a8ce-d3bcc2883a68	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	Welcome to AutoWriter	This is your first draft created automatically. Start writing amazing content with AutoWriter!	blog_post	13	draft	{welcome,getting-started}	{}	2025-08-26 21:17:11.116661+00	2025-08-26 21:17:11.116661+00
d503aca6-d9f9-4fa7-8a93-0a13cbce20ff	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	Test Draft	This is a test draft to verify the table is working correctly.	blog_post	12	draft	{}	{}	2025-08-26 23:14:14.019313+00	2025-08-26 23:14:14.019313+00
\.


--
-- Data for Name: email_reminders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.email_reminders (id, user_id, draft_id, reminder_type, email_subject, email_body, sent_at, delivery_status, opened_at, clicked_at) FROM stdin;
\.


--
-- Data for Name: generated_content; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.generated_content (id, content_id, file_name, title, signed_url, file_path, content, status, created_at, expires_at, audience, goal, sections, user_id, content_type, topic, main_content) FROM stdin;
deba1d62-255b-4c5e-8871-46f05bd96c51	f579b436-1b84-4199-929d-013b348b5f88	the-most-profitable-micro-niches-you-can-start-today-f579b436.md	The Most Profitable Micro Niches You Can Start Today	\N	\N	\N	draft	2025-09-04 01:24:13.68916+00	\N	Solopreneurs, online marketers. 	Sign up for my newsletter. 	{"tldr": "📌 Micro niches are the future of solopreneur success  \\n📌 Top niches: Sleep for remote workers, AI tools for writers, eco-skincare for men 40+  \\n📌 Action step: Pick one and start creating content this week", "beehiiv": "Subject: The Most Profitable Micro Niches You Can Start Today  \\n\\nHey Solopreneurs, online marketers! 👋\\n\\nLet’s face it: the online space is crowded. Everyone’s talking about “niching down,” but what if you could go even deeper and tap into micro niches that are not only less competitive but also highly profitable?\\n\\nToday, I’m pulling back the curtain and sharing some of the most lucrative micro niches right now-real opportunities that smart solopreneurs like you are turning into thriving businesses."}	550e8400-e29b-41d4-a716-446655440000	newsletter	The most lucrative micro niches right now. 	# The Most Profitable Micro Niches You Can Start Today\n\n*Discover untapped online goldmines that solopreneurs are turning into full-time incomes*\n\n## Hey Solopreneurs, online marketers! 👋\n\nLet’s face it: the online space is crowded. Everyone’s talking about “niching down,” but what if you could go even deeper and tap into micro niches that are not only less competitive but also highly profitable?\n\nToday, I’m pulling back the curtain and sharing some of the most lucrative micro niches right now-real opportunities that smart solopreneurs like you are turning into thriving businesses.\n\n## What's Inside Today:\n• 5 red-hot micro niches with high-income potential  \n• Why micro niches are outperforming broad markets  \n• How to get started with one (even if you have zero audience)
b97fe8b6-7cea-40bb-99bb-ea5e185ef2a3	351f9135-2014-40d9-853c-6b9d05142c48	the-secret-to-picking-a-lucrative-niche-that-you-actually-enjoy--351f9135.md	The Secret to Picking a Lucrative Niche (That You Actually Enjoy)	\N	\N	\N	draft	2025-09-04 05:33:56.57639+00	\N	content creators	subscribe	{"tldr": "📌 A lucrative niche balances market demand, monetization potential, and your passion  \\n📌 Don’t niche down too fast, test and validate first  \\n📌 Follow where your curiosity meets your audience’s needs"}	550e8400-e29b-41d4-a716-446655440000	newsletter	what is a lucrative nice	# The Secret to Picking a Lucrative Niche (That You Actually Enjoy)\n\n*Discover how to choose a content niche that makes money, and keeps you inspired.*\n\n## Hey content creators! 👋\n\nLet’s be honest: “Pick a niche” is one of the most common pieces of advice thrown at new and seasoned creators alike. But what does that actually mean? More importantly, how do you choose a niche that pays the bills *and* sparks your creativity?\n\nIf you're spinning your wheels trying to find your sweet spot, you're not alone, and this newsletter is for you.\n\n## What's Inside Today:\n• What makes a niche *lucrative*  \n• How to align your passions with profitable markets  \n• Real-world examples of successful creator niches
c9ef73fb-ecb5-4a54-bc80-0447ccf0e245	35d77cb0-5ccb-4105-8adb-83d2388b2cdb	unlocking-the-power-of-a-lucrative-niche-your-path-to-sustainable-content-income-35d77cb0.md	Unlocking the Power of a Lucrative Niche: Your Path to Sustainable Content Income	\N	\N	\N	draft	2025-09-04 05:34:46.096013+00	\N	content creators	subscribe	{"tldr": "📌 A lucrative niche blends audience demand, monetization potential, and manageable competition  \\n📌 Popularity doesn’t equal profitability - profitable niches solve pain points and attract spending  \\n📌 To find your niche: audit your strengths, research trends, test offers, and validate monetization"}	550e8400-e29b-41d4-a716-446655440000	newsletter	what is a lucrative nice	# Unlocking the Power of a Lucrative Niche: Your Path to Sustainable Content Income\n\n*Learn what makes a niche truly profitable - and how to find yours.*\n\n## Hey content creators! 👋\n\nIf you've ever asked yourself, "Why isn't my content making more money?" you're not alone. Many creators pour time, energy, and creativity into their work, only to see minimal returns. The secret often comes down to one thing: your niche.\n\nIn this issue, we're breaking down what a lucrative niche really is, how to identify one, and why it could be the game-changer your content business needs.\n\n## What's Inside Today:\n• What makes a niche "lucrative" (and why it matters)  \n• Real examples of profitable niches that work in 2024  \n• How to uncover your own money-making niche
c07dee56-2caa-480d-ae31-eaf9aca4e2c3	363d66ed-4cfd-4cbc-9cd1-e8cadf8336bd	unlocking-the-power-of-a-lucrative-niche-your-path-to-sustainable-content-income-363d66ed.md	Unlocking the Power of a Lucrative Niche: Your Path to Sustainable Content Income	\N	\N	\N	draft	2025-09-04 05:35:31.357774+00	\N	content creators	subscribe	{"tldr": "📌 A lucrative niche blends audience demand, monetization potential, and manageable competition  \\n📌 Popularity doesn’t equal profitability - profitable niches solve pain points and attract spending  \\n📌 To find your niche: audit your strengths, research trends, test offers, and validate monetization"}	550e8400-e29b-41d4-a716-446655440000	newsletter	what is a lucrative nice	# Unlocking the Power of a Lucrative Niche: Your Path to Sustainable Content Income\n\n*Learn what makes a niche truly profitable - and how to find yours.*\n\n## Hey content creators! 👋\n\nIf you've ever asked yourself, "Why isn't my content making more money?" you're not alone. Many creators pour time, energy, and creativity into their work, only to see minimal returns. The secret often comes down to one thing: your niche.\n\nIn this issue, we're breaking down what a lucrative niche really is, how to identify one, and why it could be the game-changer your content business needs.\n\n## What's Inside Today:\n• What makes a niche "lucrative" (and why it matters)  \n• Real examples of profitable niches that work in 2024  \n• How to uncover your own money-making niche
5aa32e6f-4096-4c52-91b4-ace4615e25e6	fb96341f-be44-4d57-beb6-604bf1086861	launch-your-list-how-to-start-a-newsletter-that-grows-with-you-fb96341f.md	Launch Your List: How to Start a Newsletter That Grows with You	\N	\N	\N	draft	2025-09-04 20:35:52.216374+00	\N	Content creators, online marketers. 	Sign up for my newsletter. 	{"tldr": "📌 Know your “why” before you start a newsletter  \\n📌 Choose the right platform and niche  \\n📌 Consistency + value = trust + growth", "beehiiv": ": Great for growth-focused creators, comes with built-in referral programs.  \\n- **ConvertKit**: Ideal for creators who want automations and product tie-ins.  \\n- **Substack**: Simple and clean, great if you want a blog-style feel.\\n\\nChoose one that fits your style and growth goals.\\n\\n### 3. Pick a Niche and Format  \\nGeneral newsletters rarely grow fast. Instead, hone in on a clear niche. Some examples:\\n\\n- “Marketing Mondays” with weekly growth tips  \\n- “Creator’s Corner” featuring tools and trends  \\n- “The Solo Biz Brief” for freelancers and solopreneurs  \\n\\nYour format matters too. Will it be:\\n\\n- A short weekly tip?  \\n- A curated roundup?  \\n- A personal story + takeaway?  \\n- A deep dive essay with occasional product links?\\n\\nPro tip: Start simple. You can always refine later.\\n\\n### 4. Build Your Audience (Before You Launch)  \\nYou don’t need thousands of subscribers to start. But a little pre-launch buzz helps.\\n\\nTry this:\\n\\n- Share a waitlist or signup link on your socials  \\n- Offer a simple lead magnet (like a checklist or mini-guide)  \\n- Mention it in your YouTube video, podcast, or blog posts  \\n- Ask friends or peers to share your signup link  \\n\\nEven 50 engaged subscribers are better than 500 who ignore your emails.\\n\\n### 5. Hit Send: Your First Issue  \\nYour first email sets the tone. Keep it real.\\n\\nInclude:\\n\\n- A short intro: who you are and why this newsletter exists  \\n- What readers can expect (topics, frequency)  \\n- A personal story, tip, or curated insight to deliver value right away  \\n- A soft CTA (reply, share, or forward it)\\n\\nRemember: Done is better than perfect. You’ll improve with every send.\\n\\n### 💡 Key Takeaway:\\nYou don’t need a huge list or fancy funnel to start. You just need a reason, a platform, and the courage to hit send. Consistency builds trust. Trust builds growth."}	550e8400-e29b-41d4-a716-446655440000	newsletter	How to Start a Newsletter. 	# Launch Your List: How to Start a Newsletter That Grows with You\n\n*Thinking about launching a newsletter? Here’s what you REALLY need to know to hit send with confidence.*\n\n## Hey Content creators, online marketers! 👋\n\nIf you’ve ever thought, “I should really start a newsletter,” you’re not alone. Whether you're building a brand, monetizing your content, or just want a direct line to your audience, newsletters are a powerful tool.\n\nBut starting one? That can feel overwhelming.\n\nI’ve been there. You want it to be perfect. You want people to open it. You want to avoid shouting into the void.\n\nThat’s why today’s issue is all about helping you finally hit “send” on your first (or next) newsletter, and feel good doing it.\n\n## What's Inside Today:\n• Why newsletters still matter in 2024  \n• 5 simple steps to launch your first issue  \n• Tools and tips that make it easier than ever
\.


--
-- Data for Name: generated_content_files; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.generated_content_files (id, content_id, bucket, object_path, mime_type, size_bytes, created_at, expires_at) FROM stdin;
\.


--
-- Data for Name: integration_logs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.integration_logs (id, integration_id, user_id, log_type, log_level, message, operation, content_id, content_type, request_data, response_data, error_details, created_at) FROM stdin;
94d46645-b9f3-4ad9-a5de-30c3bd9b6d51	9010f0f9-6826-4dbb-ac57-23ca31af118a	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	sync	info	Successfully published blog post to WordPress	sync	\N	blog_post	\N	\N	\N	2025-08-27 03:03:43.961438+00
7f32d52b-f355-47e1-8a19-3713370a0bb1	0917b37a-017f-485f-8c2a-14985a2c7b31	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	sync	info	Content shared to LinkedIn company page	sync	\N	social_post	\N	\N	\N	2025-08-27 03:03:43.961438+00
\.


--
-- Data for Name: integrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.integrations (id, user_id, integration_name, integration_type, provider_name, provider_url, connection_status, last_sync_at, last_sync_status, sync_frequency, auth_method, credentials_encrypted, oauth_token, token_expires_at, config_settings, webhook_url, webhook_secret, api_calls_today, api_calls_limit, rate_limit_reset_at, last_error, error_count, last_error_at, content_sync_enabled, auto_publish, sync_direction, description, tags, metadata, created_at, updated_at, connected_at) FROM stdin;
a159d43f-e1c0-44be-8fe3-416fb786b3e0	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	Google Analytics	analytics	Google	https://analytics.google.com	connected	\N	\N	manual	oauth2	\N	\N	\N	\N	\N	\N	0	\N	\N	\N	0	\N	f	f	bidirectional	Track content performance and user engagement	{google,analytics,tracking,performance}	\N	2025-08-27 03:03:43.961438+00	2025-08-27 03:03:43.961438+00	\N
26e542f5-9620-4654-b3e8-fdfdb3b39ee4	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	Dropbox Storage	storage	Dropbox	https://dropbox.com	connecting	\N	\N	manual	oauth2	\N	\N	\N	\N	\N	\N	0	\N	\N	\N	0	\N	f	f	bidirectional	Store and backup generated content files	{dropbox,storage,backup,files}	\N	2025-08-27 03:03:43.961438+00	2025-08-27 03:03:43.961438+00	\N
0917b37a-017f-485f-8c2a-14985a2c7b31	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	LinkedIn Company Page	social_media	LinkedIn	https://linkedin.com	connected	\N	\N	manual	oauth2	\N	\N	\N	\N	\N	\N	0	\N	\N	\N	0	\N	t	f	bidirectional	Updated description for testing trigger	{linkedin,social,company,sharing}	\N	2025-08-27 03:03:43.961438+00	2025-08-27 03:08:28.978274+00	\N
9010f0f9-6826-4dbb-ac57-23ca31af118a	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	WordPress Blog	cms	WordPress	https://wordpress.com	connected	2025-08-27 03:08:28.978274+00	success	manual	api_key	\N	\N	\N	\N	\N	\N	6	\N	2025-08-28 03:08:28.978274+00	\N	0	\N	t	t	bidirectional	Connect to WordPress blog for automatic content publishing	{wordpress,cms,blog,publishing}	\N	2025-08-27 03:03:43.961438+00	2025-08-27 03:08:28.978274+00	\N
eaf74949-356a-4506-9511-5a7599946a2b	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	Mailchimp Newsletter	email	Mailchimp	https://mailchimp.com	disconnected	\N	\N	manual	api_key	\N	\N	\N	\N	\N	\N	0	\N	\N	Simulated test error	1	2025-08-27 03:08:28.978274+00	f	f	bidirectional	Send newsletters and email campaigns	{mailchimp,email,newsletter,campaigns}	\N	2025-08-27 03:03:43.961438+00	2025-08-27 03:08:28.978274+00	\N
\.


--
-- Data for Name: notification_preferences; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.notification_preferences (id, user_id, email_notifications, email_frequency, in_app_notifications, push_notifications, content_notifications, billing_notifications, security_notifications, promotional_notifications, quiet_hours_enabled, quiet_hours_start, quiet_hours_end, created_at, updated_at) FROM stdin;
5fe0efac-909b-4e36-902b-8402bc5cba42	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	f	immediate	t	f	t	t	t	t	t	23:00:00	07:00:00	2025-08-27 03:03:08.069295+00	2025-08-27 03:03:08.069295+00
\.


--
-- Data for Name: notifications; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.notifications (id, user_id, title, message, notification_type, delivery_method, status, priority, is_read, read_at, is_dismissed, dismissed_at, content_id, content_type, action_url, action_text, category, tags, metadata, created_at, scheduled_at, sent_at, expires_at) FROM stdin;
1ad058d6-35b3-4fbd-a895-ba5afe6abe81	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	Token Balance Low	You have 1,200 tokens remaining. Consider upgrading your plan for more content.	billing	in_app	pending	high	t	2025-08-27 03:06:14.25151+00	f	\N	\N	\N	/app/buy-tokens	Buy Tokens	billing	{billing,tokens,upgrade}	\N	2025-08-27 03:03:08.069295+00	\N	\N	\N
27c02a5c-55ec-4900-81b3-5082d88dab03	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	New Templates Available	Check out our new premium templates for newsletters and social media content.	promotion	in_app	pending	low	t	2025-08-27 03:06:14.25151+00	f	\N	\N	\N	/app/templates	Browse Templates	updates	{templates,new,premium}	\N	2025-08-27 03:03:08.069295+00	\N	\N	\N
d5e9762a-f333-4e6d-85d9-2be26487599c	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	Welcome to AutoWriter!	Your account has been successfully created. Start writing amazing content today!	system	in_app	pending	normal	t	2025-08-27 03:06:14.25151+00	t	2025-08-27 03:06:14.25151+00	\N	\N	/dashboard	Get Started	account	{welcome,onboarding}	\N	2025-08-27 03:03:08.069295+00	\N	\N	\N
053ad84f-1cd5-400a-beff-6f4adc7b441b	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	Content Generation Complete	Your blog post "AI Writing Tips" has been generated successfully.	content	in_app	pending	normal	t	2025-08-27 03:06:14.25151+00	t	2025-08-27 03:07:03.138602+00	\N	\N	/app/editor	View Content	content	{content,generation,complete}	\N	2025-08-27 03:03:08.069295+00	\N	\N	\N
\.


--
-- Data for Name: reports; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.reports (id, report_name, report_type, report_category, description, user_id, created_by, report_config, filters, date_range, export_format, is_scheduled, schedule_frequency, schedule_config, next_run_at, last_run_at, generation_status, generation_started_at, generation_completed_at, generation_duration_ms, report_data, report_summary, file_path, file_size_bytes, download_count, is_public, shared_with, access_level, data_freshness_hours, last_data_update, data_source, validation_status, generation_time_ms, data_points_count, chart_count, table_count, created_at, updated_at) FROM stdin;
5b1fc4e0-cd2b-4490-9bd4-6a3fa165752b	Monthly Content Performance Report	analytics	performance	Comprehensive monthly analysis of content performance, engagement metrics, and ROI tracking	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	{"charts": ["line", "bar", "pie"], "metrics": ["views", "engagement", "conversion"], "timeframe": "monthly"}	{"status": "published", "content_type": ["blog", "newsletter"]}	{"end_date": "2024-01-31", "start_date": "2024-01-01"}	pdf	t	monthly	{"time": "09:00", "day_of_month": 1}	2025-09-27 03:43:05.104322+00	\N	completed	2025-08-27 01:43:05.104322+00	2025-08-27 02:43:05.104322+00	\N	{"top_performer": "AI Writing Guide", "total_content": 45, "avg_engagement": 78.5}	Generated 45 pieces of content with 78.5% average engagement rate	\N	\N	0	f	{}	admin	24	\N	content_analytics	pending	\N	\N	\N	\N	2025-08-27 03:43:05.104322+00	2025-08-27 03:43:05.104322+00
1b4c0f48-5b8d-4dee-b46d-48d9e5306f1a	Weekly Token Usage Summary	usage	billing	Weekly overview of token consumption, remaining balance, and cost analysis	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	{"charts": ["bar", "line"], "metrics": ["tokens_used", "cost", "balance"], "timeframe": "weekly"}	{"plan_type": ["Launch", "Grow", "Dominate"]}	{"end_date": "2024-01-28", "start_date": "2024-01-22"}	csv	t	weekly	{"time": "08:00", "day_of_month": "monday"}	2025-09-03 03:43:05.104322+00	\N	completed	2025-08-26 23:43:05.104322+00	2025-08-27 00:43:05.104322+00	\N	{"cost": 42.50, "balance": 3500, "tokens_used": 8500}	Used 8,500 tokens this week, cost $42.50, 3,500 tokens remaining	\N	\N	0	f	{}	admin	24	\N	usage_tracking	pending	\N	\N	\N	\N	2025-08-27 03:43:05.104322+00	2025-08-27 03:43:05.104322+00
fd816253-4648-4121-aff4-4aa4688441fb	Content Quality Analysis	analytics	content	Deep dive into content quality scores, improvement areas, and optimization recommendations	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	{"charts": ["radar", "heatmap"], "metrics": ["quality_score", "readability", "seo_score"], "timeframe": "quarterly"}	{"content_length": "1000+", "min_quality_score": 7.0}	{"end_date": "2024-03-31", "start_date": "2024-01-01"}	excel	f	\N	\N	\N	\N	pending	\N	\N	\N	{}	Quarterly content quality analysis report	\N	\N	0	f	{}	admin	24	\N	quality_metrics	pending	\N	\N	\N	\N	2025-08-27 03:43:05.104322+00	2025-08-27 03:43:05.104322+00
60f8cc91-8ce8-4a2b-a9a7-f56021acb6e2	User Engagement Dashboard	analytics	performance	Real-time dashboard showing user engagement patterns and feature usage	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	{"charts": ["gauge", "funnel", "timeline"], "metrics": ["active_users", "session_duration", "feature_adoption"], "timeframe": "realtime"}	{"platform": ["web", "mobile"], "user_segment": ["new", "returning", "power"]}	{"end_date": "2024-12-31", "start_date": "2024-01-01"}	html	t	daily	{"time": "00:00"}	2025-08-28 03:43:05.104322+00	\N	generating	2025-08-27 03:13:05.104322+00	\N	\N	{"avg_session": "12m 34s", "active_users": 1247}	Daily user engagement snapshot with 1,247 active users	\N	\N	0	f	{}	admin	24	\N	user_analytics	pending	\N	\N	\N	\N	2025-08-27 03:43:05.104322+00	2025-08-27 03:43:05.104322+00
d9c00292-8cf6-430a-a765-57d2a4dfa60d	Billing Period Summary	billing	billing	Comprehensive billing period analysis with cost breakdown and subscription insights	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	{"charts": ["pie", "stacked_bar"], "metrics": ["subscription_cost", "overage_charges", "savings"], "timeframe": "billing_period"}	{"billing_period": "current", "include_overages": true}	{"end_date": "2024-01-31", "start_date": "2024-01-01"}	pdf	t	monthly	{"time": "17:00", "day_of_month": 28}	2025-09-27 03:43:05.104322+00	\N	completed	2025-08-26 21:43:05.104322+00	2025-08-26 22:43:05.104322+00	\N	{"total_cost": 115.49, "overage_charges": 15.50, "subscription_cost": 99.99}	Monthly billing summary: $99.99 base + $15.50 overages = $115.49 total	\N	\N	0	f	{}	admin	24	\N	billing_system	pending	\N	\N	\N	\N	2025-08-27 03:43:05.104322+00	2025-08-27 03:43:05.104322+00
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sessions (id, session_token, user_id, expires, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: system_config; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.system_config (id, config_key, config_name, config_description, config_category, config_value, config_value_json, config_value_type, is_active, is_encrypted, is_sensitive, requires_restart, environment, deployment_region, service_name, access_level, allowed_roles, requires_authentication, validation_regex, min_value, max_value, allowed_values, default_value, created_by, updated_by, change_reason, change_ticket, version, previous_value, previous_value_json, rollback_available, is_scheduled, schedule_type, schedule_config, next_update_at, depends_on_config, affects_services, config_group, priority, health_check_enabled, health_check_interval_minutes, last_health_check, health_status, created_at, updated_at) FROM stdin;
5ba4874c-5786-401d-9ddd-d273e02e9c32	feature.ai_generation	AI Content Generation	Enable AI-powered content generation	feature_flags	true	{}	boolean	t	f	f	f	production	\N	autowriter	public	{admin}	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	f	f	\N	{}	\N	{}	{}	\N	1	f	60	\N	unknown	2025-08-27 04:22:00.221798+00	2025-08-27 04:22:00.221798+00
6ea1165e-c8de-4feb-b8f9-10ca105749cf	feature.templates	Template System	Enable template-based content creation	feature_flags	true	{}	boolean	t	f	f	f	production	\N	autowriter	public	{admin}	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	f	f	\N	{}	\N	{}	{}	\N	1	f	60	\N	unknown	2025-08-27 04:22:00.221798+00	2025-08-27 04:22:00.221798+00
a9f73844-03c2-49ae-a3fc-bc49c9bf43ef	feature.analytics	Analytics Dashboard	Enable user analytics and reporting	feature_flags	true	{}	boolean	t	f	f	f	production	\N	autowriter	user	{admin}	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	f	f	\N	{}	\N	{}	{}	\N	2	f	60	\N	unknown	2025-08-27 04:22:00.221798+00	2025-08-27 04:22:00.221798+00
7820652e-0402-4cf3-9fb0-79124c87a363	feature.api_access	API Access	Enable API access for integrations	feature_flags	false	{}	boolean	t	f	f	f	production	\N	autowriter	admin	{admin}	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	f	f	\N	{}	\N	{}	{}	\N	3	f	60	\N	unknown	2025-08-27 04:22:00.221798+00	2025-08-27 04:22:00.221798+00
3023028e-27b8-4ddf-bf4d-2ca1ef9227c2	system.max_file_size	Maximum File Size	Maximum file upload size in MB	system_settings	10	{}	integer	t	f	f	f	production	\N	autowriter	admin	{admin}	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	f	f	\N	{}	\N	{}	{}	\N	1	f	60	\N	unknown	2025-08-27 04:22:00.221798+00	2025-08-27 04:22:00.221798+00
7bbc9124-ef26-4fd9-accd-7de37f17aff8	system.session_timeout	Session Timeout	User session timeout in minutes	system_settings	1440	{}	integer	t	f	f	f	production	\N	autowriter	admin	{admin}	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	f	f	\N	{}	\N	{}	{}	\N	1	f	60	\N	unknown	2025-08-27 04:22:00.221798+00	2025-08-27 04:22:00.221798+00
cb46af08-4af2-47ed-a367-3ae55c685df5	system.maintenance_mode	Maintenance Mode	Enable maintenance mode for system updates	system_settings	false	{}	boolean	t	f	f	f	production	\N	autowriter	admin	{admin}	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	f	f	\N	{}	\N	{}	{}	\N	1	f	60	\N	unknown	2025-08-27 04:22:00.221798+00	2025-08-27 04:22:00.221798+00
350229db-42a4-41e5-902e-ffe04da0671a	env.database_pool_size	Database Pool Size	Number of database connections in pool	environment_config	20	{}	integer	t	f	f	f	production	\N	autowriter	admin	{admin}	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	f	f	\N	{}	\N	{}	{}	\N	2	f	60	\N	unknown	2025-08-27 04:22:00.221798+00	2025-08-27 04:22:00.221798+00
d6bed768-03b7-46ab-9f05-7d7b08633e50	env.cache_ttl	Cache TTL	Cache time-to-live in seconds	environment_config	3600	{}	integer	t	f	f	f	production	\N	autowriter	admin	{admin}	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	f	f	\N	{}	\N	{}	{}	\N	2	f	60	\N	unknown	2025-08-27 04:22:00.221798+00	2025-08-27 04:22:00.221798+00
72031969-40ca-45d1-9095-eca58b0d3bc4	env.log_level	Log Level	Application logging level	environment_config	info	{}	string	t	f	f	f	production	\N	autowriter	admin	{admin}	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	f	f	\N	{}	\N	{}	{}	\N	2	f	60	\N	unknown	2025-08-27 04:22:00.221798+00	2025-08-27 04:22:00.221798+00
24edcf89-92db-4597-be4c-e1eb4f6814b0	security.password_min_length	Password Minimum Length	Minimum password length requirement	security_policies	8	{}	integer	t	f	f	f	production	\N	autowriter	admin	{admin}	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	f	f	\N	{}	\N	{}	{}	\N	1	f	60	\N	unknown	2025-08-27 04:22:00.221798+00	2025-08-27 04:22:00.221798+00
c5c62b41-6ef6-429f-ac64-78cf2455de68	security.session_encryption	Session Encryption	Enable session data encryption	security_policies	true	{}	boolean	t	f	f	f	production	\N	autowriter	admin	{admin}	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	f	f	\N	{}	\N	{}	{}	\N	1	f	60	\N	unknown	2025-08-27 04:22:00.221798+00	2025-08-27 04:22:00.221798+00
a95b9f0b-2ff3-4c19-9a74-b649f7b16be8	security.rate_limit_requests	Rate Limit Requests	Maximum requests per minute per user	security_policies	100	{}	integer	t	f	f	f	production	\N	autowriter	admin	{admin}	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	f	f	\N	{}	\N	{}	{}	\N	2	f	60	\N	unknown	2025-08-27 04:22:00.221798+00	2025-08-27 04:22:00.221798+00
ff359d6a-67d8-46e5-99d2-3a8c297dbce0	performance.max_concurrent_generations	Max Concurrent Generations	Maximum number of concurrent AI generations	performance_tuning	5	{}	integer	t	f	f	f	production	\N	autowriter	admin	{admin}	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	f	f	\N	{}	\N	{}	{}	\N	2	f	60	\N	unknown	2025-08-27 04:22:00.221798+00	2025-08-27 04:22:00.221798+00
3e36fa8d-24b9-430b-9f0b-3012c407650c	performance.cache_enabled	Cache Enabled	Enable response caching for performance	performance_tuning	true	{}	boolean	t	f	f	f	production	\N	autowriter	admin	{admin}	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	f	f	\N	{}	\N	{}	{}	\N	2	f	60	\N	unknown	2025-08-27 04:22:00.221798+00	2025-08-27 04:22:00.221798+00
dae72e4d-984b-44e0-8c3c-802c0c7c1f68	performance.batch_size	Batch Processing Size	Number of items processed in batch operations	performance_tuning	50	{}	integer	t	f	f	f	production	\N	autowriter	admin	{admin}	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	f	f	\N	{}	\N	{}	{}	\N	3	f	60	\N	unknown	2025-08-27 04:22:00.221798+00	2025-08-27 04:22:00.221798+00
d4eed1f7-acb5-41f4-b0f7-8277a2f96c07	integration.openai_api_key	OpenAI API Key	OpenAI API key for AI generation	integration_config		{}	string	t	f	f	f	production	\N	autowriter	admin	{admin}	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	f	f	\N	{}	\N	{}	{}	\N	1	f	60	\N	unknown	2025-08-27 04:22:00.221798+00	2025-08-27 04:22:00.221798+00
79cb8be7-c52a-4744-8920-e4013d3b0312	integration.stripe_webhook_secret	Stripe Webhook Secret	Stripe webhook verification secret	integration_config		{}	string	t	f	f	f	production	\N	autowriter	admin	{admin}	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	f	f	\N	{}	\N	{}	{}	\N	1	f	60	\N	unknown	2025-08-27 04:22:00.221798+00	2025-08-27 04:22:00.221798+00
a6e533b7-e966-43fa-b296-fd0557de70ab	integration.smtp_settings	SMTP Settings	Email server configuration	integration_config	{"host": "smtp.gmail.com", "port": 587}	{}	json	t	f	f	f	production	\N	autowriter	admin	{admin}	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	f	f	\N	{}	\N	{}	{}	\N	2	f	60	\N	unknown	2025-08-27 04:22:00.221798+00	2025-08-27 04:22:00.221798+00
64945cf7-8014-4b11-8a17-2eb29e77b9ea	billing.currency	Billing Currency	Default currency for billing	billing_config	USD	{}	string	t	f	f	f	production	\N	autowriter	admin	{admin}	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	f	f	\N	{}	\N	{}	{}	\N	1	f	60	\N	unknown	2025-08-27 04:22:00.221798+00	2025-08-27 04:22:00.221798+00
5f6a3a80-2794-4d2a-a36f-6fb341c7c6fa	billing.tax_rate	Tax Rate	Default tax rate percentage	billing_config	0.00	{}	decimal	t	f	f	f	production	\N	autowriter	admin	{admin}	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	f	f	\N	{}	\N	{}	{}	\N	2	f	60	\N	unknown	2025-08-27 04:22:00.221798+00	2025-08-27 04:22:00.221798+00
e0d26a35-85ae-4fdf-89a9-3644ab1dd499	billing.grace_period_days	Grace Period Days	Days after billing failure before suspension	billing_config	7	{}	integer	t	f	f	f	production	\N	autowriter	admin	{admin}	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	f	f	\N	{}	\N	{}	{}	\N	2	f	60	\N	unknown	2025-08-27 04:22:00.221798+00	2025-08-27 04:22:00.221798+00
b7b8af08-5367-47ff-a749-31c1cdfa4a1d	ux.default_theme	Default Theme	Default user interface theme	user_experience	light	{}	string	t	f	f	f	production	\N	autowriter	admin	{admin}	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	f	f	\N	{}	\N	{}	{}	\N	2	f	60	\N	unknown	2025-08-27 04:22:00.221798+00	2025-08-27 04:22:00.221798+00
a2f41565-f257-41c1-a951-79f9d8af4985	ux.show_tutorials	Show Tutorials	Display tutorial tooltips for new users	user_experience	true	{}	boolean	t	f	f	f	production	\N	autowriter	admin	{admin}	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	f	f	\N	{}	\N	{}	{}	\N	3	f	60	\N	unknown	2025-08-27 04:22:00.221798+00	2025-08-27 04:22:00.221798+00
cd90688f-247f-43f4-9db7-8540c4cf6ba0	ux.auto_save_interval	Auto-save Interval	Auto-save content every N seconds	user_experience	30	{}	integer	t	f	f	f	production	\N	autowriter	admin	{admin}	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	f	f	\N	{}	\N	{}	{}	\N	2	f	60	\N	unknown	2025-08-27 04:22:00.221798+00	2025-08-27 04:22:00.221798+00
b31a9598-8bdf-4aaf-a9b8-12c2f116119c	monitoring.health_check_interval	Health Check Interval	System health check frequency in minutes	monitoring_config	5	{}	integer	t	f	f	f	production	\N	autowriter	admin	{admin}	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	f	f	\N	{}	\N	{}	{}	\N	1	f	60	\N	unknown	2025-08-27 04:22:00.221798+00	2025-08-27 04:22:00.221798+00
f8c89580-19df-4590-b2a4-33f45ec5da9d	monitoring.alert_threshold	Alert Threshold	Performance threshold for alerts	monitoring_config	80	{}	integer	t	f	f	f	production	\N	autowriter	admin	{admin}	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	f	f	\N	{}	\N	{}	{}	\N	2	f	60	\N	unknown	2025-08-27 04:22:00.221798+00	2025-08-27 04:22:00.221798+00
c7c658da-c011-4ce2-b237-288604b2b502	monitoring.log_retention_days	Log Retention Days	Number of days to retain log files	monitoring_config	30	{}	integer	t	f	f	f	production	\N	autowriter	admin	{admin}	t	\N	\N	\N	\N	\N	\N	\N	\N	\N	1	\N	\N	f	f	\N	{}	\N	{}	{}	\N	2	f	60	\N	unknown	2025-08-27 04:22:00.221798+00	2025-08-27 04:22:00.221798+00
\.


--
-- Data for Name: templates_categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.templates_categories (id, template_name, template_description, template_content, template_type, category, subcategory, tags, access_level, plan_requirement, usage_count, success_rate, average_rating, created_by, is_official, estimated_words, estimated_tokens, content_structure, created_at, updated_at) FROM stdin;
af0b894c-30cf-42fc-a767-9c2ce71cf4e1	Professional Blog Post	A comprehensive blog post template with SEO optimization and engaging structure	\N	blog	Content Marketing	Blog Posts	{seo,professional,long-form}	public	Launch	0	0.00	0.0	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	t	2000	800	\N	2025-08-27 02:34:32.168779+00	2025-08-27 02:34:32.168779+00
c338df98-398c-465d-9de8-3338141d2b78	Newsletter Template	Engaging newsletter template for email marketing campaigns	\N	newsletter	Email Marketing	Newsletters	{email,newsletter,marketing}	public	Launch	0	0.00	0.0	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	t	1500	600	\N	2025-08-27 02:34:32.168779+00	2025-08-27 02:34:32.168779+00
2aa8237b-6fc8-433a-881d-4d35269ebb22	Social Media Post	Short, engaging social media content template	\N	social	Social Media	Posts	{social,short-form,engagement}	public	Launch	0	0.00	0.0	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	t	200	80	\N	2025-08-27 02:34:32.168779+00	2025-08-27 02:34:32.168779+00
707a11d5-ea38-4d09-8ec9-5555ae347a17	Advanced SEO Article	Premium SEO-optimized article template with advanced keyword integration	\N	article	Content Marketing	SEO Articles	{seo,premium,advanced,keywords}	premium	Grow	0	0.00	0.0	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	t	3000	1200	\N	2025-08-27 02:34:32.168779+00	2025-08-27 02:34:32.168779+00
df4571f1-0c74-4bc9-91a8-7003947a0b8c	White Paper Template	Professional white paper template for B2B marketing	\N	whitepaper	B2B Marketing	White Papers	{b2b,professional,whitepaper,enterprise}	premium	Dominate	0	0.00	0.0	ff4ec7c2-fc0f-45c9-bd07-eb0240da6ccc	t	5000	2000	\N	2025-08-27 02:34:32.168779+00	2025-08-27 02:34:32.168779+00
\.


--
-- Data for Name: token_usage; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.token_usage (id, user_id, content_id, tokens_used, operation_type, content_type, content_title, prompt_tokens, completion_tokens, created_at) FROM stdin;
757a67ca-e57c-444a-9f4f-034ed5740245	user-123	\N	800	content_generation	blog_post	How to Use AI for Content Creation	0	0	2025-09-05 00:44:29.203373+00
8eb38da4-29b7-4fd0-8e91-3542489e4761	user-123	\N	600	content_generation	social_media	LinkedIn Post about Marketing	0	0	2025-09-05 00:44:29.203373+00
4c9e4d36-b244-4e1e-be2b-81ce23f224cc	user-123	\N	1200	content_generation	article	The Future of Digital Marketing	0	0	2025-09-05 00:44:29.203373+00
9796ab8f-a0e5-44f4-877c-25d07718af64	test-user-grow	\N	2000	content_generation	newsletter	Weekly Marketing Newsletter	0	0	2025-09-05 00:44:29.203373+00
\.


--
-- Data for Name: user_profiles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_profiles (id, email, full_name, stripe_customer_id, subscription_status, trial_started_at, trial_expires_at, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: user_tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_tokens (id, user_id, total_tokens, used_tokens, subscription_type, monthly_limit, monthly_used, monthly_reset_date, created_at, updated_at) FROM stdin;
b9297509-8c49-410c-8536-1a329b71e593	test-user-grow	60000	15000	grow	60000	15000	2025-10-05	2025-09-05 00:44:29.203373+00	2025-09-05 00:44:29.203373+00
77c24cd9-d904-4076-bb82-5fb80c1d6446	test-user-dominate	300000	50000	dominate	300000	50000	2025-10-05	2025-09-05 00:44:29.203373+00	2025-09-05 00:44:29.203373+00
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, email, name, username, avatar_id, bio, company, website, location, created_at, updated_at) FROM stdin;
550e8400-e29b-41d4-a716-446655440000	anlouis4@gmail.com	Anthony N Louis	anlouis4	animal-2	Welcome to AutoWriter! Update your profile to get started.	\N	\N	Orlando, Florida	2025-08-25 02:06:36.574306+00	2025-08-25 02:07:36.197+00
5cd60b4e-a847-4d13-be22-b1a87663f8f3	support@gbprecover.com	Anthony Louis	support	abstract-1	Welcome to AutoWriter! Update your profile to get started.	\N	\N	\N	2025-09-16 07:32:22.005906+00	2025-09-16 07:32:22.005906+00
\.


--
-- Data for Name: verification_tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.verification_tokens (identifier, token, expires, created_at) FROM stdin;
support@autowriter.pro	466127b150bcd39288e53a1b0f557a039ec2d618e530b79c235570a91ce2d5f6	2025-08-25 02:49:49.188+00	2025-08-24 02:49:49.449826+00
\.


--
-- Data for Name: schema_migrations; Type: TABLE DATA; Schema: realtime; Owner: supabase_admin
--

COPY realtime.schema_migrations (version, inserted_at) FROM stdin;
20211116024918	2025-08-02 02:04:36
20211116045059	2025-08-02 02:04:39
20211116050929	2025-08-02 02:04:41
20211116051442	2025-08-02 02:04:44
20211116212300	2025-08-02 02:04:46
20211116213355	2025-08-02 02:04:48
20211116213934	2025-08-02 02:04:51
20211116214523	2025-08-02 02:04:54
20211122062447	2025-08-02 02:04:56
20211124070109	2025-08-02 02:04:58
20211202204204	2025-08-02 02:05:00
20211202204605	2025-08-02 02:05:02
20211210212804	2025-08-02 02:05:09
20211228014915	2025-08-02 02:05:11
20220107221237	2025-08-02 02:05:14
20220228202821	2025-08-02 02:05:16
20220312004840	2025-08-02 02:05:18
20220603231003	2025-08-02 02:05:21
20220603232444	2025-08-02 02:05:23
20220615214548	2025-08-02 02:05:26
20220712093339	2025-08-02 02:05:28
20220908172859	2025-08-02 02:05:30
20220916233421	2025-08-02 02:05:32
20230119133233	2025-08-02 02:05:35
20230128025114	2025-08-02 02:05:38
20230128025212	2025-08-02 02:05:40
20230227211149	2025-08-02 02:05:42
20230228184745	2025-08-02 02:05:44
20230308225145	2025-08-02 02:05:46
20230328144023	2025-08-02 02:05:48
20231018144023	2025-08-02 02:05:51
20231204144023	2025-08-02 02:05:54
20231204144024	2025-08-02 02:05:56
20231204144025	2025-08-02 02:05:59
20240108234812	2025-08-02 02:06:01
20240109165339	2025-08-02 02:06:03
20240227174441	2025-08-02 02:06:07
20240311171622	2025-08-02 02:06:10
20240321100241	2025-08-02 02:06:15
20240401105812	2025-08-02 02:06:21
20240418121054	2025-08-02 02:06:24
20240523004032	2025-08-02 02:06:31
20240618124746	2025-08-02 02:06:33
20240801235015	2025-08-02 02:06:36
20240805133720	2025-08-02 02:06:38
20240827160934	2025-08-02 02:06:40
20240919163303	2025-08-02 02:06:43
20240919163305	2025-08-02 02:06:45
20241019105805	2025-08-02 02:06:47
20241030150047	2025-08-02 02:06:55
20241108114728	2025-08-02 02:06:58
20241121104152	2025-08-02 02:07:00
20241130184212	2025-08-02 02:07:03
20241220035512	2025-08-02 02:07:05
20241220123912	2025-08-02 02:07:07
20241224161212	2025-08-02 02:07:09
20250107150512	2025-08-02 02:07:12
20250110162412	2025-08-02 02:07:14
20250123174212	2025-08-02 02:07:16
20250128220012	2025-08-02 02:07:18
20250506224012	2025-08-02 02:07:20
20250523164012	2025-08-02 02:07:22
20250714121412	2025-08-02 02:07:24
\.


--
-- Data for Name: subscription; Type: TABLE DATA; Schema: realtime; Owner: supabase_admin
--

COPY realtime.subscription (id, subscription_id, entity, filters, claims, created_at) FROM stdin;
\.


--
-- Data for Name: buckets; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.buckets (id, name, owner, created_at, updated_at, public, avif_autodetection, file_size_limit, allowed_mime_types, owner_id, type) FROM stdin;
bonuses	bonuses	\N	2025-08-02 02:17:53.234758+00	2025-08-02 02:17:53.234758+00	f	f	\N	\N	\N	STANDARD
autowriter-drafts	autowriter-drafts	\N	2025-08-07 23:05:20.463529+00	2025-08-07 23:05:20.463529+00	f	f	\N	\N	\N	STANDARD
exports	exports	\N	2025-09-04 01:08:14.71016+00	2025-09-04 01:08:14.71016+00	f	f	\N	\N	\N	STANDARD
\.


--
-- Data for Name: buckets_analytics; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.buckets_analytics (id, type, format, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: migrations; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.migrations (id, name, hash, executed_at) FROM stdin;
0	create-migrations-table	e18db593bcde2aca2a408c4d1100f6abba2195df	2025-08-02 02:04:34.349059
1	initialmigration	6ab16121fbaa08bbd11b712d05f358f9b555d777	2025-08-02 02:04:34.355979
2	storage-schema	5c7968fd083fcea04050c1b7f6253c9771b99011	2025-08-02 02:04:34.360301
3	pathtoken-column	2cb1b0004b817b29d5b0a971af16bafeede4b70d	2025-08-02 02:04:34.380112
4	add-migrations-rls	427c5b63fe1c5937495d9c635c263ee7a5905058	2025-08-02 02:04:34.401783
5	add-size-functions	79e081a1455b63666c1294a440f8ad4b1e6a7f84	2025-08-02 02:04:34.406636
6	change-column-name-in-get-size	f93f62afdf6613ee5e7e815b30d02dc990201044	2025-08-02 02:04:34.412651
7	add-rls-to-buckets	e7e7f86adbc51049f341dfe8d30256c1abca17aa	2025-08-02 02:04:34.417731
8	add-public-to-buckets	fd670db39ed65f9d08b01db09d6202503ca2bab3	2025-08-02 02:04:34.422673
9	fix-search-function	3a0af29f42e35a4d101c259ed955b67e1bee6825	2025-08-02 02:04:34.453287
10	search-files-search-function	68dc14822daad0ffac3746a502234f486182ef6e	2025-08-02 02:04:34.459521
11	add-trigger-to-auto-update-updated_at-column	7425bdb14366d1739fa8a18c83100636d74dcaa2	2025-08-02 02:04:34.465103
12	add-automatic-avif-detection-flag	8e92e1266eb29518b6a4c5313ab8f29dd0d08df9	2025-08-02 02:04:34.482204
13	add-bucket-custom-limits	cce962054138135cd9a8c4bcd531598684b25e7d	2025-08-02 02:04:34.487529
14	use-bytes-for-max-size	941c41b346f9802b411f06f30e972ad4744dad27	2025-08-02 02:04:34.494672
15	add-can-insert-object-function	934146bc38ead475f4ef4b555c524ee5d66799e5	2025-08-02 02:04:34.515456
16	add-version	76debf38d3fd07dcfc747ca49096457d95b1221b	2025-08-02 02:04:34.520497
17	drop-owner-foreign-key	f1cbb288f1b7a4c1eb8c38504b80ae2a0153d101	2025-08-02 02:04:34.528615
18	add_owner_id_column_deprecate_owner	e7a511b379110b08e2f214be852c35414749fe66	2025-08-02 02:04:34.537015
19	alter-default-value-objects-id	02e5e22a78626187e00d173dc45f58fa66a4f043	2025-08-02 02:04:34.544824
20	list-objects-with-delimiter	cd694ae708e51ba82bf012bba00caf4f3b6393b7	2025-08-02 02:04:34.549877
21	s3-multipart-uploads	8c804d4a566c40cd1e4cc5b3725a664a9303657f	2025-08-02 02:04:34.55727
22	s3-multipart-uploads-big-ints	9737dc258d2397953c9953d9b86920b8be0cdb73	2025-08-02 02:04:34.56948
23	optimize-search-function	9d7e604cddc4b56a5422dc68c9313f4a1b6f132c	2025-08-02 02:04:34.582188
24	operation-function	8312e37c2bf9e76bbe841aa5fda889206d2bf8aa	2025-08-02 02:04:34.590983
25	custom-metadata	d974c6057c3db1c1f847afa0e291e6165693b990	2025-08-02 02:04:34.596727
26	objects-prefixes	ef3f7871121cdc47a65308e6702519e853422ae2	2025-08-30 09:09:45.209405
27	search-v2	33b8f2a7ae53105f028e13e9fcda9dc4f356b4a2	2025-08-30 09:09:45.697626
28	object-bucket-name-sorting	ba85ec41b62c6a30a3f136788227ee47f311c436	2025-08-30 09:09:45.804643
29	create-prefixes	a7b1a22c0dc3ab630e3055bfec7ce7d2045c5b7b	2025-08-30 09:09:46.00378
30	update-object-levels	6c6f6cc9430d570f26284a24cf7b210599032db7	2025-08-30 09:09:46.126216
31	objects-level-index	33f1fef7ec7fea08bb892222f4f0f5d79bab5eb8	2025-08-30 09:09:47.284776
32	backward-compatible-index-on-objects	2d51eeb437a96868b36fcdfb1ddefdf13bef1647	2025-08-30 09:09:47.2959
33	backward-compatible-index-on-prefixes	fe473390e1b8c407434c0e470655945b110507bf	2025-08-30 09:09:47.30534
34	optimize-search-function-v1	82b0e469a00e8ebce495e29bfa70a0797f7ebd2c	2025-08-30 09:09:47.307437
35	add-insert-trigger-prefixes	63bb9fd05deb3dc5e9fa66c83e82b152f0caf589	2025-08-30 09:09:47.320376
36	optimise-existing-functions	81cf92eb0c36612865a18016a38496c530443899	2025-08-30 09:09:47.325338
37	add-bucket-name-length-trigger	3944135b4e3e8b22d6d4cbb568fe3b0b51df15c1	2025-08-30 09:09:47.348813
38	iceberg-catalog-flag-on-buckets	19a8bd89d5dfa69af7f222a46c726b7c41e462c5	2025-08-30 09:09:47.357326
\.


--
-- Data for Name: objects; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.objects (id, bucket_id, name, owner, created_at, updated_at, last_accessed_at, metadata, version, owner_id, user_metadata, level) FROM stdin;
2ad3740d-02a4-4a94-b409-14dd36cf049e	autowriter-drafts	how-small-businesses-can-use-ai-to-gain-a-competitive-edge-in-2024.md	\N	2025-08-31 01:55:08.608536+00	2025-08-31 01:55:08.608536+00	2025-08-31 01:55:08.608536+00	{"eTag": "\\"b3b922e577497207ba37597f0ba86893\\"", "size": 8280, "mimetype": "text/markdown", "cacheControl": "no-cache", "lastModified": "2025-08-31T01:55:09.000Z", "contentLength": 8280, "httpStatusCode": 200}	1ec78df6-9c73-4e37-ac87-011c0297e879	\N	{}	1
a8df9ad1-19a1-4b63-ba18-b9ccdb5d2658	autowriter-drafts	top-5-ai-productivity-tools-to-supercharge-your-workday-in-2024.md	\N	2025-08-31 02:04:50.997688+00	2025-08-31 02:04:50.997688+00	2025-08-31 02:04:50.997688+00	{"eTag": "\\"08787898f44f0573f45de35ef2947466\\"", "size": 8905, "mimetype": "text/markdown", "cacheControl": "no-cache", "lastModified": "2025-08-31T02:04:51.000Z", "contentLength": 8905, "httpStatusCode": 200}	50ed7628-a081-40a8-949b-a6d104227d7a	\N	{}	1
494d22fb-a0fb-43e2-bc9c-b29daffa6b7f	autowriter-drafts	how-r-is-powering-the-future-of-ai-data-science-and-why-you-should-care.md	\N	2025-08-31 02:07:17.79917+00	2025-08-31 02:07:17.79917+00	2025-08-31 02:07:17.79917+00	{"eTag": "\\"08921553266e2bb559d3db94ff73daec\\"", "size": 9110, "mimetype": "text/markdown", "cacheControl": "no-cache", "lastModified": "2025-08-31T02:07:18.000Z", "contentLength": 9110, "httpStatusCode": 200}	b42607b7-9732-4480-a9e2-e9e1f1b555fd	\N	{}	1
04d70d51-4435-4647-91f5-a0526062af90	autowriter-drafts	smart-data-strategies-unlocking-hidden-value-for-data-scientists.md	\N	2025-08-31 02:20:06.216646+00	2025-08-31 02:20:06.216646+00	2025-08-31 02:20:06.216646+00	{"eTag": "\\"2159d1cb5e400e07928a9da3f8a03190\\"", "size": 3518, "mimetype": "text/markdown", "cacheControl": "no-cache", "lastModified": "2025-08-31T02:20:07.000Z", "contentLength": 3518, "httpStatusCode": 200}	532bd464-e6ac-4ecc-9aca-7b1947caf1e9	\N	{}	1
ee428406-2d6a-4fb7-903e-982acfddde63	autowriter-drafts	top-ai-tools-revolutionizing-marketing-in-2024.md	\N	2025-08-31 02:22:01.758267+00	2025-08-31 02:22:01.758267+00	2025-08-31 02:22:01.758267+00	{"eTag": "\\"b49a3c9e8c76b39475d93eeb7650457b\\"", "size": 8328, "mimetype": "text/markdown", "cacheControl": "no-cache", "lastModified": "2025-08-31T02:22:02.000Z", "contentLength": 8328, "httpStatusCode": 200}	fee916f2-578d-49a3-9d87-119e01d2729a	\N	{}	1
1811b3fd-c920-4e89-af6e-e1d8ed76270c	bonuses	zero_to_authority_playbook.pdf	\N	2025-08-03 00:48:11.409941+00	2025-08-30 09:09:46.089545+00	2025-08-03 00:48:11.409941+00	{"eTag": "\\"b451864d3fd5671d7311851be50b7364-2\\"", "size": 12041942, "mimetype": "application/pdf", "cacheControl": "max-age=3600", "lastModified": "2025-08-03T00:48:08.000Z", "contentLength": 12041942, "httpStatusCode": 200}	dab7d4fd-eb16-4501-97c7-992db8feb4bc	\N	\N	1
b220e758-60f2-4ff4-b750-c0cde9d1e679	autowriter-drafts	untitled-1756607262714.md	\N	2025-08-31 02:27:43.105+00	2025-08-31 02:27:43.105+00	2025-08-31 02:27:43.105+00	{"eTag": "\\"0b7235b17fc6c897b763076bb6efeac8\\"", "size": 403, "mimetype": "text/markdown", "cacheControl": "no-cache", "lastModified": "2025-08-31T02:27:44.000Z", "contentLength": 403, "httpStatusCode": 200}	a8a263cf-27e5-4861-a30d-e94828ec616f	\N	{}	1
7e6952aa-3853-43b1-a488-dc796b1ccd24	autowriter-drafts	how-ai-is-reshaping-the-modern-workplace-in-2024.md	\N	2025-08-31 02:32:36.410713+00	2025-08-31 02:32:36.410713+00	2025-08-31 02:32:36.410713+00	{"eTag": "\\"eb3d46d4a4b60e7485c7e8bfe34d96c5\\"", "size": 8482, "mimetype": "text/markdown", "cacheControl": "no-cache", "lastModified": "2025-08-31T02:32:37.000Z", "contentLength": 8482, "httpStatusCode": 200}	24d85853-4db1-4658-a0c6-b4b546c67b95	\N	{}	1
34efdf27-1691-48f2-b024-d96fa7ad20ed	autowriter-drafts	when-ai-makes-you-lol-how-humor-is-humanizing-tech.md	\N	2025-08-31 03:09:05.45791+00	2025-08-31 03:09:05.45791+00	2025-08-31 03:09:05.45791+00	{"eTag": "\\"6f2d51be15282ece278152c73909ee4b\\"", "size": 8954, "mimetype": "text/markdown", "cacheControl": "no-cache", "lastModified": "2025-08-31T03:09:06.000Z", "contentLength": 8954, "httpStatusCode": 200}	b383761f-0075-4c79-9fb3-b62abd59b179	\N	{}	1
f5248982-dd4e-411b-a965-ac12a597a6b8	autowriter-drafts	top-5-ai-tools-to-supercharge-your-workday-in-2024.md	\N	2025-08-31 04:16:38.773412+00	2025-08-31 04:16:38.773412+00	2025-08-31 04:16:38.773412+00	{"eTag": "\\"b167f6339a7b1d4fc9e6a180fa3533dd\\"", "size": 8548, "mimetype": "text/markdown", "cacheControl": "no-cache", "lastModified": "2025-08-31T04:16:39.000Z", "contentLength": 8548, "httpStatusCode": 200}	dc21b96d-751b-4ebc-aa55-f4944b3f5169	\N	{}	1
46730a97-9e34-4148-8127-6c2fb9708dc7	autowriter-drafts	unlocking-the-power-of-ai-for-professionals-a-practical-guide.md	\N	2025-08-31 02:08:13.688408+00	2025-08-31 02:08:13.688408+00	2025-08-31 02:08:13.688408+00	{"eTag": "\\"bc6ca2d5dff41d2b7a0b63302c853fd8\\"", "size": 7646, "mimetype": "text/markdown", "cacheControl": "no-cache", "lastModified": "2025-08-31T02:08:14.000Z", "contentLength": 7646, "httpStatusCode": 200}	34085a5f-3186-47b5-9e2d-3ab357d8727a	\N	{}	1
72ea38fd-84d7-43d8-ab48-2d6452eea05d	autowriter-drafts	the-rise-of-ai-toolkits-how-tyt-is-shaping-the-future-of-intelligent-workflows.md	\N	2025-08-31 02:47:35.87519+00	2025-08-31 02:47:35.87519+00	2025-08-31 02:47:35.87519+00	{"eTag": "\\"43ba1bb4007bf82d148f80a55dde5ddc\\"", "size": 8959, "mimetype": "text/markdown", "cacheControl": "no-cache", "lastModified": "2025-08-31T02:47:36.000Z", "contentLength": 8959, "httpStatusCode": 200}	2d843837-447b-4d01-8ba3-058807119a63	\N	{}	1
5f0c07bd-a7ab-4ed7-9e59-331803689fc1	autowriter-drafts	bacterial-vaginosis-what-every-clinician-should-know-in-2024.md	\N	2025-08-31 02:55:56.872114+00	2025-08-31 02:55:56.872114+00	2025-08-31 02:55:56.872114+00	{"eTag": "\\"ec2c133ddb3894df17adf9f361b73c69\\"", "size": 8114, "mimetype": "text/markdown", "cacheControl": "no-cache", "lastModified": "2025-08-31T02:55:57.000Z", "contentLength": 8114, "httpStatusCode": 200}	70f5048d-762d-4165-9e16-cf39b8aa9a05	\N	{}	1
db46c163-b04c-43f6-9ec6-42be2d7a56f2	autowriter-drafts	unlocking-efficiency-how-ai-powered-productivity-tools-are-shaping-the-future-of-work.md	\N	2025-08-31 03:37:02.776299+00	2025-08-31 03:37:02.776299+00	2025-08-31 03:37:02.776299+00	{"eTag": "\\"4c86d1b1f3565e67e70908cfdc7d1b9d\\"", "size": 8334, "mimetype": "text/markdown", "cacheControl": "no-cache", "lastModified": "2025-08-31T03:37:03.000Z", "contentLength": 8334, "httpStatusCode": 200}	52f18d17-0952-464c-8e5d-1ef5aa794e94	\N	{}	1
4c7de852-cf86-4994-865b-e6c8bb00278e	autowriter-drafts	Your-Drafts/.emptyFolderPlaceholder	\N	2025-08-13 03:52:13.74473+00	2025-08-30 09:09:46.089545+00	2025-08-13 03:52:13.74473+00	{"eTag": "\\"d41d8cd98f00b204e9800998ecf8427e\\"", "size": 0, "mimetype": "application/octet-stream", "cacheControl": "max-age=3600", "lastModified": "2025-08-13T03:52:13.744Z", "contentLength": 0, "httpStatusCode": 200}	855ba327-42ea-44d7-9520-d1503244283c	\N	{}	2
2cf15034-3fa1-48d7-bdac-3f09fa2e0bd5	autowriter-drafts	My Drafts/.emptyFolderPlaceholder	\N	2025-08-13 03:52:32.373165+00	2025-08-30 09:09:46.089545+00	2025-08-13 03:52:32.373165+00	{"eTag": "\\"d41d8cd98f00b204e9800998ecf8427e\\"", "size": 0, "mimetype": "application/octet-stream", "cacheControl": "max-age=3600", "lastModified": "2025-08-13T03:52:32.372Z", "contentLength": 0, "httpStatusCode": 200}	43738940-95a7-4b8c-92b3-de1141c91796	\N	{}	2
135f7044-4feb-4e63-b3ba-f0e50f3923e8	autowriter-drafts	how-synthetic-data-is-revolutionizing-ai-development-in-2024.md	\N	2025-08-31 04:59:05.286433+00	2025-08-31 04:59:05.286433+00	2025-08-31 04:59:05.286433+00	{"eTag": "\\"e994afb2d8449ef92b3540b5ebd7331b\\"", "size": 8568, "mimetype": "text/markdown", "cacheControl": "no-cache", "lastModified": "2025-08-31T04:59:06.000Z", "contentLength": 8568, "httpStatusCode": 200}	7e376613-8661-4047-80d2-202ed80f6563	\N	{}	1
99555231-5f85-4477-a67a-af90a38a3b47	autowriter-drafts	10-ai-tools-boosting-productivity-in-2024-that-you-might-not-know-about.md	\N	2025-08-30 12:56:54.102701+00	2025-08-30 12:56:54.102701+00	2025-08-30 12:56:54.102701+00	{"eTag": "\\"e3a9e1ed31d666e384cf06fbcd89b503\\"", "size": 8061, "mimetype": "text/markdown", "cacheControl": "no-cache", "lastModified": "2025-08-30T12:56:55.000Z", "contentLength": 8061, "httpStatusCode": 200}	02ac9b89-1155-48e8-b3f4-c58292b951a2	\N	{}	1
c68b300c-6043-4658-943d-39e3c6df439e	autowriter-drafts	how-ai-is-revolutionizing-customer-support-in-2024.md	\N	2025-08-31 05:58:36.705539+00	2025-08-31 05:58:36.705539+00	2025-08-31 05:58:36.705539+00	{"eTag": "\\"b2706add5a3466ff36dee8a3547f99bc\\"", "size": 8559, "mimetype": "text/markdown", "cacheControl": "no-cache", "lastModified": "2025-08-31T05:58:37.000Z", "contentLength": 8559, "httpStatusCode": 200}	fa16a469-6d24-44fd-a1a9-a5be50b0d62b	\N	{}	1
6adf1a88-f0b3-45ab-89b3-da9eb414d05f	autowriter-drafts	how-ai-is-transforming-workflows-a-guide-for-modern-professionals.md	\N	2025-08-31 06:11:41.874096+00	2025-08-31 06:11:41.874096+00	2025-08-31 06:11:41.874096+00	{"eTag": "\\"916d9558b6f828559a7cba282fd578fb\\"", "size": 6899, "mimetype": "text/markdown", "cacheControl": "no-cache", "lastModified": "2025-08-31T06:11:42.000Z", "contentLength": 6899, "httpStatusCode": 200}	37274de9-34b2-4759-a4cb-1391a42e81c0	\N	{}	1
6aa7ae00-e2bb-4460-8183-45e9c17c8a7a	autowriter-drafts	smart-cloud-cost-control-strategies-every-business-needs-today.md	\N	2025-08-31 06:34:03.421216+00	2025-08-31 06:34:03.421216+00	2025-08-31 06:34:03.421216+00	{"eTag": "\\"3a2722b2a67b87d5c947b8e118beec2f\\"", "size": 8460, "mimetype": "text/markdown", "cacheControl": "no-cache", "lastModified": "2025-08-31T06:34:04.000Z", "contentLength": 8460, "httpStatusCode": 200}	b8c393d3-6fbc-4b65-aa82-7aeedc239cd7	\N	{}	1
57b98ab6-e1b5-4827-81b7-149e9a05de22	autowriter-drafts	newsletter-unlocking-the-power-of-ljlszkjjla-a-game-changer-for-sgs-k-ka-kaelg-professionals.md	\N	2025-08-31 07:12:37.087456+00	2025-08-31 07:12:37.087456+00	2025-08-31 07:12:37.087456+00	{"eTag": "\\"7e958248e075b16e73cdcc970f2f208c\\"", "size": 6602, "mimetype": "application/octet-stream", "cacheControl": "no-cache", "lastModified": "2025-08-31T07:12:38.000Z", "contentLength": 6602, "httpStatusCode": 200}	cb23a9f9-8d54-4c16-84c7-227c94e0f18b	\N	{}	1
33683ea5-79b7-4803-b1df-ccde55f6691f	autowriter-drafts	newsletter-7-emerging-ai-trends-to-watch-in-2024.md	\N	2025-08-31 07:18:40.942943+00	2025-08-31 07:18:40.942943+00	2025-08-31 07:18:40.942943+00	{"eTag": "\\"35424dcc82f3b341430f0cf295164eb3\\"", "size": 9008, "mimetype": "application/octet-stream", "cacheControl": "no-cache", "lastModified": "2025-08-31T07:18:41.000Z", "contentLength": 9008, "httpStatusCode": 200}	5effedd7-3f6b-4007-9322-b2a655cb016a	\N	{}	1
996b0ce8-3d27-478e-a141-58e96467ce23	autowriter-drafts	newsletter-the-future-of-work-how-ai-is-transforming-the-modern-workplace.md	\N	2025-08-31 07:23:41.801183+00	2025-08-31 07:23:41.801183+00	2025-08-31 07:23:41.801183+00	{"eTag": "\\"b53284dba8910409a809ee05ee92d084\\"", "size": 7963, "mimetype": "application/octet-stream", "cacheControl": "no-cache", "lastModified": "2025-08-31T07:23:42.000Z", "contentLength": 7963, "httpStatusCode": 200}	ef2a90ea-baa0-4b25-b8ba-9f2257123dde	\N	{}	1
\.


--
-- Data for Name: prefixes; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.prefixes (bucket_id, name, created_at, updated_at) FROM stdin;
autowriter-drafts	My Drafts	2025-08-30 09:09:45.819529+00	2025-08-30 09:09:45.819529+00
autowriter-drafts	Your-Drafts	2025-08-30 09:09:45.819529+00	2025-08-30 09:09:45.819529+00
\.


--
-- Data for Name: s3_multipart_uploads; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.s3_multipart_uploads (id, in_progress_size, upload_signature, bucket_id, key, version, owner_id, created_at, user_metadata) FROM stdin;
\.


--
-- Data for Name: s3_multipart_uploads_parts; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.s3_multipart_uploads_parts (id, upload_id, size, part_number, bucket_id, key, etag, owner_id, version, created_at) FROM stdin;
\.


--
-- Data for Name: schema_migrations; Type: TABLE DATA; Schema: supabase_migrations; Owner: postgres
--

COPY supabase_migrations.schema_migrations (version, statements, name) FROM stdin;
\.


--
-- Data for Name: seed_files; Type: TABLE DATA; Schema: supabase_migrations; Owner: postgres
--

COPY supabase_migrations.seed_files (path, hash) FROM stdin;
\.


--
-- Data for Name: secrets; Type: TABLE DATA; Schema: vault; Owner: supabase_admin
--

COPY vault.secrets (id, name, description, secret, key_id, nonce, created_at, updated_at) FROM stdin;
\.


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE SET; Schema: auth; Owner: supabase_auth_admin
--

SELECT pg_catalog.setval('auth.refresh_tokens_id_seq', 33, true);


--
-- Name: subscription_id_seq; Type: SEQUENCE SET; Schema: realtime; Owner: supabase_admin
--

SELECT pg_catalog.setval('realtime.subscription_id_seq', 1, false);


--
-- Name: mfa_amr_claims amr_id_pk; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT amr_id_pk PRIMARY KEY (id);


--
-- Name: audit_log_entries audit_log_entries_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.audit_log_entries
    ADD CONSTRAINT audit_log_entries_pkey PRIMARY KEY (id);


--
-- Name: flow_state flow_state_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.flow_state
    ADD CONSTRAINT flow_state_pkey PRIMARY KEY (id);


--
-- Name: identities identities_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_pkey PRIMARY KEY (id);


--
-- Name: identities identities_provider_id_provider_unique; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_provider_id_provider_unique UNIQUE (provider_id, provider);


--
-- Name: instances instances_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.instances
    ADD CONSTRAINT instances_pkey PRIMARY KEY (id);


--
-- Name: mfa_amr_claims mfa_amr_claims_session_id_authentication_method_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT mfa_amr_claims_session_id_authentication_method_pkey UNIQUE (session_id, authentication_method);


--
-- Name: mfa_challenges mfa_challenges_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_challenges
    ADD CONSTRAINT mfa_challenges_pkey PRIMARY KEY (id);


--
-- Name: mfa_factors mfa_factors_last_challenged_at_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_last_challenged_at_key UNIQUE (last_challenged_at);


--
-- Name: mfa_factors mfa_factors_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_pkey PRIMARY KEY (id);


--
-- Name: oauth_clients oauth_clients_client_id_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_clients
    ADD CONSTRAINT oauth_clients_client_id_key UNIQUE (client_id);


--
-- Name: oauth_clients oauth_clients_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_clients
    ADD CONSTRAINT oauth_clients_pkey PRIMARY KEY (id);


--
-- Name: one_time_tokens one_time_tokens_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.one_time_tokens
    ADD CONSTRAINT one_time_tokens_pkey PRIMARY KEY (id);


--
-- Name: refresh_tokens refresh_tokens_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_pkey PRIMARY KEY (id);


--
-- Name: refresh_tokens refresh_tokens_token_unique; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_token_unique UNIQUE (token);


--
-- Name: saml_providers saml_providers_entity_id_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_entity_id_key UNIQUE (entity_id);


--
-- Name: saml_providers saml_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_pkey PRIMARY KEY (id);


--
-- Name: saml_relay_states saml_relay_states_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_pkey PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: sso_domains sso_domains_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sso_domains
    ADD CONSTRAINT sso_domains_pkey PRIMARY KEY (id);


--
-- Name: sso_providers sso_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sso_providers
    ADD CONSTRAINT sso_providers_pkey PRIMARY KEY (id);


--
-- Name: users users_phone_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.users
    ADD CONSTRAINT users_phone_key UNIQUE (phone);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: accounts accounts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.accounts
    ADD CONSTRAINT accounts_pkey PRIMARY KEY (id);


--
-- Name: accounts accounts_provider_provider_account_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.accounts
    ADD CONSTRAINT accounts_provider_provider_account_id_key UNIQUE (provider, provider_account_id);


--
-- Name: analytics analytics_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.analytics
    ADD CONSTRAINT analytics_pkey PRIMARY KEY (id);


--
-- Name: api_keys api_keys_api_key_hash_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_keys
    ADD CONSTRAINT api_keys_api_key_hash_key UNIQUE (api_key_hash);


--
-- Name: api_keys api_keys_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_keys
    ADD CONSTRAINT api_keys_pkey PRIMARY KEY (id);


--
-- Name: audit_logs audit_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.audit_logs
    ADD CONSTRAINT audit_logs_pkey PRIMARY KEY (id);


--
-- Name: autowriter_usage autowriter_usage_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.autowriter_usage
    ADD CONSTRAINT autowriter_usage_pkey PRIMARY KEY (id);


--
-- Name: billing_periods billing_periods_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.billing_periods
    ADD CONSTRAINT billing_periods_pkey PRIMARY KEY (id);


--
-- Name: content_downloads content_downloads_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.content_downloads
    ADD CONSTRAINT content_downloads_pkey PRIMARY KEY (id);


--
-- Name: content_drafts content_drafts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.content_drafts
    ADD CONSTRAINT content_drafts_pkey PRIMARY KEY (id);


--
-- Name: content_history content_history_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.content_history
    ADD CONSTRAINT content_history_pkey PRIMARY KEY (id);


--
-- Name: content_sections content_sections_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.content_sections
    ADD CONSTRAINT content_sections_pkey PRIMARY KEY (id);


--
-- Name: download_tokens download_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.download_tokens
    ADD CONSTRAINT download_tokens_pkey PRIMARY KEY (token);


--
-- Name: downloads downloads_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.downloads
    ADD CONSTRAINT downloads_pkey PRIMARY KEY (id);


--
-- Name: drafts drafts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.drafts
    ADD CONSTRAINT drafts_pkey PRIMARY KEY (id);


--
-- Name: email_reminders email_reminders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.email_reminders
    ADD CONSTRAINT email_reminders_pkey PRIMARY KEY (id);


--
-- Name: generated_content generated_content_content_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.generated_content
    ADD CONSTRAINT generated_content_content_id_key UNIQUE (content_id);


--
-- Name: generated_content_files generated_content_files_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.generated_content_files
    ADD CONSTRAINT generated_content_files_pkey PRIMARY KEY (id);


--
-- Name: generated_content generated_content_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.generated_content
    ADD CONSTRAINT generated_content_pkey PRIMARY KEY (id);


--
-- Name: integration_logs integration_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.integration_logs
    ADD CONSTRAINT integration_logs_pkey PRIMARY KEY (id);


--
-- Name: integrations integrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.integrations
    ADD CONSTRAINT integrations_pkey PRIMARY KEY (id);


--
-- Name: notification_preferences notification_preferences_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notification_preferences
    ADD CONSTRAINT notification_preferences_pkey PRIMARY KEY (id);


--
-- Name: notification_preferences notification_preferences_user_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notification_preferences
    ADD CONSTRAINT notification_preferences_user_id_key UNIQUE (user_id);


--
-- Name: notifications notifications_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_pkey PRIMARY KEY (id);


--
-- Name: reports reports_name_user_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reports
    ADD CONSTRAINT reports_name_user_unique UNIQUE (report_name, user_id);


--
-- Name: reports reports_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reports
    ADD CONSTRAINT reports_pkey PRIMARY KEY (id);


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: sessions sessions_session_token_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_session_token_key UNIQUE (session_token);


--
-- Name: system_config system_config_config_key_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.system_config
    ADD CONSTRAINT system_config_config_key_key UNIQUE (config_key);


--
-- Name: system_config system_config_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.system_config
    ADD CONSTRAINT system_config_pkey PRIMARY KEY (id);


--
-- Name: templates_categories templates_categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.templates_categories
    ADD CONSTRAINT templates_categories_pkey PRIMARY KEY (id);


--
-- Name: token_usage token_usage_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.token_usage
    ADD CONSTRAINT token_usage_pkey PRIMARY KEY (id);


--
-- Name: user_profiles user_profiles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_profiles
    ADD CONSTRAINT user_profiles_pkey PRIMARY KEY (id);


--
-- Name: user_profiles user_profiles_stripe_customer_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_profiles
    ADD CONSTRAINT user_profiles_stripe_customer_id_key UNIQUE (stripe_customer_id);


--
-- Name: user_tokens user_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_tokens
    ADD CONSTRAINT user_tokens_pkey PRIMARY KEY (id);


--
-- Name: user_tokens user_tokens_user_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_tokens
    ADD CONSTRAINT user_tokens_user_id_key UNIQUE (user_id);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: verification_tokens verification_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.verification_tokens
    ADD CONSTRAINT verification_tokens_pkey PRIMARY KEY (identifier, token);


--
-- Name: verification_tokens verification_tokens_token_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.verification_tokens
    ADD CONSTRAINT verification_tokens_token_key UNIQUE (token);


--
-- Name: messages messages_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages
    ADD CONSTRAINT messages_pkey PRIMARY KEY (id, inserted_at);


--
-- Name: subscription pk_subscription; Type: CONSTRAINT; Schema: realtime; Owner: supabase_admin
--

ALTER TABLE ONLY realtime.subscription
    ADD CONSTRAINT pk_subscription PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_admin
--

ALTER TABLE ONLY realtime.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: buckets_analytics buckets_analytics_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.buckets_analytics
    ADD CONSTRAINT buckets_analytics_pkey PRIMARY KEY (id);


--
-- Name: buckets buckets_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.buckets
    ADD CONSTRAINT buckets_pkey PRIMARY KEY (id);


--
-- Name: migrations migrations_name_key; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.migrations
    ADD CONSTRAINT migrations_name_key UNIQUE (name);


--
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- Name: objects objects_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.objects
    ADD CONSTRAINT objects_pkey PRIMARY KEY (id);


--
-- Name: prefixes prefixes_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.prefixes
    ADD CONSTRAINT prefixes_pkey PRIMARY KEY (bucket_id, level, name);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_pkey PRIMARY KEY (id);


--
-- Name: s3_multipart_uploads s3_multipart_uploads_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads
    ADD CONSTRAINT s3_multipart_uploads_pkey PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: supabase_migrations; Owner: postgres
--

ALTER TABLE ONLY supabase_migrations.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: seed_files seed_files_pkey; Type: CONSTRAINT; Schema: supabase_migrations; Owner: postgres
--

ALTER TABLE ONLY supabase_migrations.seed_files
    ADD CONSTRAINT seed_files_pkey PRIMARY KEY (path);


--
-- Name: audit_logs_instance_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX audit_logs_instance_id_idx ON auth.audit_log_entries USING btree (instance_id);


--
-- Name: confirmation_token_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX confirmation_token_idx ON auth.users USING btree (confirmation_token) WHERE ((confirmation_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: email_change_token_current_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX email_change_token_current_idx ON auth.users USING btree (email_change_token_current) WHERE ((email_change_token_current)::text !~ '^[0-9 ]*$'::text);


--
-- Name: email_change_token_new_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX email_change_token_new_idx ON auth.users USING btree (email_change_token_new) WHERE ((email_change_token_new)::text !~ '^[0-9 ]*$'::text);


--
-- Name: factor_id_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX factor_id_created_at_idx ON auth.mfa_factors USING btree (user_id, created_at);


--
-- Name: flow_state_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX flow_state_created_at_idx ON auth.flow_state USING btree (created_at DESC);


--
-- Name: identities_email_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX identities_email_idx ON auth.identities USING btree (email text_pattern_ops);


--
-- Name: INDEX identities_email_idx; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON INDEX auth.identities_email_idx IS 'Auth: Ensures indexed queries on the email column';


--
-- Name: identities_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX identities_user_id_idx ON auth.identities USING btree (user_id);


--
-- Name: idx_auth_code; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_auth_code ON auth.flow_state USING btree (auth_code);


--
-- Name: idx_user_id_auth_method; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_user_id_auth_method ON auth.flow_state USING btree (user_id, authentication_method);


--
-- Name: mfa_challenge_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX mfa_challenge_created_at_idx ON auth.mfa_challenges USING btree (created_at DESC);


--
-- Name: mfa_factors_user_friendly_name_unique; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX mfa_factors_user_friendly_name_unique ON auth.mfa_factors USING btree (friendly_name, user_id) WHERE (TRIM(BOTH FROM friendly_name) <> ''::text);


--
-- Name: mfa_factors_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX mfa_factors_user_id_idx ON auth.mfa_factors USING btree (user_id);


--
-- Name: oauth_clients_client_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_clients_client_id_idx ON auth.oauth_clients USING btree (client_id);


--
-- Name: oauth_clients_deleted_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_clients_deleted_at_idx ON auth.oauth_clients USING btree (deleted_at);


--
-- Name: one_time_tokens_relates_to_hash_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX one_time_tokens_relates_to_hash_idx ON auth.one_time_tokens USING hash (relates_to);


--
-- Name: one_time_tokens_token_hash_hash_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX one_time_tokens_token_hash_hash_idx ON auth.one_time_tokens USING hash (token_hash);


--
-- Name: one_time_tokens_user_id_token_type_key; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX one_time_tokens_user_id_token_type_key ON auth.one_time_tokens USING btree (user_id, token_type);


--
-- Name: reauthentication_token_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX reauthentication_token_idx ON auth.users USING btree (reauthentication_token) WHERE ((reauthentication_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: recovery_token_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX recovery_token_idx ON auth.users USING btree (recovery_token) WHERE ((recovery_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: refresh_tokens_instance_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_instance_id_idx ON auth.refresh_tokens USING btree (instance_id);


--
-- Name: refresh_tokens_instance_id_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_instance_id_user_id_idx ON auth.refresh_tokens USING btree (instance_id, user_id);


--
-- Name: refresh_tokens_parent_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_parent_idx ON auth.refresh_tokens USING btree (parent);


--
-- Name: refresh_tokens_session_id_revoked_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_session_id_revoked_idx ON auth.refresh_tokens USING btree (session_id, revoked);


--
-- Name: refresh_tokens_updated_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_updated_at_idx ON auth.refresh_tokens USING btree (updated_at DESC);


--
-- Name: saml_providers_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_providers_sso_provider_id_idx ON auth.saml_providers USING btree (sso_provider_id);


--
-- Name: saml_relay_states_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_relay_states_created_at_idx ON auth.saml_relay_states USING btree (created_at DESC);


--
-- Name: saml_relay_states_for_email_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_relay_states_for_email_idx ON auth.saml_relay_states USING btree (for_email);


--
-- Name: saml_relay_states_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_relay_states_sso_provider_id_idx ON auth.saml_relay_states USING btree (sso_provider_id);


--
-- Name: sessions_not_after_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sessions_not_after_idx ON auth.sessions USING btree (not_after DESC);


--
-- Name: sessions_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sessions_user_id_idx ON auth.sessions USING btree (user_id);


--
-- Name: sso_domains_domain_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX sso_domains_domain_idx ON auth.sso_domains USING btree (lower(domain));


--
-- Name: sso_domains_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sso_domains_sso_provider_id_idx ON auth.sso_domains USING btree (sso_provider_id);


--
-- Name: sso_providers_resource_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX sso_providers_resource_id_idx ON auth.sso_providers USING btree (lower(resource_id));


--
-- Name: sso_providers_resource_id_pattern_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sso_providers_resource_id_pattern_idx ON auth.sso_providers USING btree (resource_id text_pattern_ops);


--
-- Name: unique_phone_factor_per_user; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX unique_phone_factor_per_user ON auth.mfa_factors USING btree (user_id, phone);


--
-- Name: user_id_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX user_id_created_at_idx ON auth.sessions USING btree (user_id, created_at);


--
-- Name: users_email_partial_key; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX users_email_partial_key ON auth.users USING btree (email) WHERE (is_sso_user = false);


--
-- Name: INDEX users_email_partial_key; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON INDEX auth.users_email_partial_key IS 'Auth: A partial unique index that applies only when is_sso_user is false';


--
-- Name: users_instance_id_email_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX users_instance_id_email_idx ON auth.users USING btree (instance_id, lower((email)::text));


--
-- Name: users_instance_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX users_instance_id_idx ON auth.users USING btree (instance_id);


--
-- Name: users_is_anonymous_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX users_is_anonymous_idx ON auth.users USING btree (is_anonymous);


--
-- Name: accounts_user_id_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX accounts_user_id_idx ON public.accounts USING btree (user_id);


--
-- Name: gcf_by_content; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX gcf_by_content ON public.generated_content_files USING btree (content_id);


--
-- Name: idx_analytics_content_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_analytics_content_id ON public.analytics USING btree (content_id);


--
-- Name: idx_analytics_content_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_analytics_content_type ON public.analytics USING btree (content_type);


--
-- Name: idx_analytics_created_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_analytics_created_at ON public.analytics USING btree (created_at);


--
-- Name: idx_analytics_page_visited; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_analytics_page_visited ON public.analytics USING btree (page_visited);


--
-- Name: idx_analytics_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_analytics_user_id ON public.analytics USING btree (user_id);


--
-- Name: idx_api_keys_access_level; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_api_keys_access_level ON public.api_keys USING btree (access_level);


--
-- Name: idx_api_keys_active; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_api_keys_active ON public.api_keys USING btree (is_active);


--
-- Name: idx_api_keys_allowed_ips; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_api_keys_allowed_ips ON public.api_keys USING gin (allowed_ips);


--
-- Name: idx_api_keys_category_active; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_api_keys_category_active ON public.api_keys USING btree (key_category, is_active, access_level);


--
-- Name: idx_api_keys_compliance_search; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_api_keys_compliance_search ON public.api_keys USING gin (compliance_tags);


--
-- Name: idx_api_keys_created_by; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_api_keys_created_by ON public.api_keys USING btree (created_by);


--
-- Name: idx_api_keys_description_search; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_api_keys_description_search ON public.api_keys USING gin (to_tsvector('english'::regconfig, key_description));


--
-- Name: idx_api_keys_expiration; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_api_keys_expiration ON public.api_keys USING btree (expires_at);


--
-- Name: idx_api_keys_hash; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_api_keys_hash ON public.api_keys USING btree (api_key_hash);


--
-- Name: idx_api_keys_health; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_api_keys_health ON public.api_keys USING btree (health_status, last_health_check);


--
-- Name: idx_api_keys_key_category; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_api_keys_key_category ON public.api_keys USING btree (key_category);


--
-- Name: idx_api_keys_key_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_api_keys_key_type ON public.api_keys USING btree (key_type);


--
-- Name: idx_api_keys_last_request; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_api_keys_last_request ON public.api_keys USING btree (last_request_at);


--
-- Name: idx_api_keys_name_search; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_api_keys_name_search ON public.api_keys USING gin (to_tsvector('english'::regconfig, (key_name)::text));


--
-- Name: idx_api_keys_permissions_search; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_api_keys_permissions_search ON public.api_keys USING gin (permissions);


--
-- Name: idx_api_keys_prefix; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_api_keys_prefix ON public.api_keys USING btree (api_key_prefix);


--
-- Name: idx_api_keys_quota; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_api_keys_quota ON public.api_keys USING btree (quota_monthly_requests, quota_monthly_tokens);


--
-- Name: idx_api_keys_rate_limit; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_api_keys_rate_limit ON public.api_keys USING btree (rate_limit_per_minute, rate_limit_per_hour, rate_limit_per_day);


--
-- Name: idx_api_keys_usage; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_api_keys_usage ON public.api_keys USING btree (total_requests, total_tokens_used);


--
-- Name: idx_api_keys_usage_monitoring; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_api_keys_usage_monitoring ON public.api_keys USING btree (requests_this_month, tokens_used_this_month, quota_monthly_requests);


--
-- Name: idx_api_keys_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_api_keys_user_id ON public.api_keys USING btree (user_id);


--
-- Name: idx_api_keys_user_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_api_keys_user_type ON public.api_keys USING btree (user_id, key_type, is_active);


--
-- Name: idx_audit_logs_category_severity_time; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_audit_logs_category_severity_time ON public.audit_logs USING btree (event_category, event_severity, created_at);


--
-- Name: idx_audit_logs_compliance_tags; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_audit_logs_compliance_tags ON public.audit_logs USING gin (compliance_tags);


--
-- Name: idx_audit_logs_correlation_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_audit_logs_correlation_id ON public.audit_logs USING btree (correlation_id);


--
-- Name: idx_audit_logs_created_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_audit_logs_created_at ON public.audit_logs USING btree (created_at);


--
-- Name: idx_audit_logs_description_search; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_audit_logs_description_search ON public.audit_logs USING gin (to_tsvector('english'::regconfig, event_description));


--
-- Name: idx_audit_logs_details_search; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_audit_logs_details_search ON public.audit_logs USING gin (event_details);


--
-- Name: idx_audit_logs_event_category; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_audit_logs_event_category ON public.audit_logs USING btree (event_category);


--
-- Name: idx_audit_logs_event_severity; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_audit_logs_event_severity ON public.audit_logs USING btree (event_severity);


--
-- Name: idx_audit_logs_event_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_audit_logs_event_type ON public.audit_logs USING btree (event_type);


--
-- Name: idx_audit_logs_execution_time; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_audit_logs_execution_time ON public.audit_logs USING btree (execution_time_ms);


--
-- Name: idx_audit_logs_is_sensitive; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_audit_logs_is_sensitive ON public.audit_logs USING btree (is_sensitive);


--
-- Name: idx_audit_logs_memory_usage; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_audit_logs_memory_usage ON public.audit_logs USING btree (memory_usage_mb);


--
-- Name: idx_audit_logs_new_values_search; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_audit_logs_new_values_search ON public.audit_logs USING gin (new_values);


--
-- Name: idx_audit_logs_old_values_search; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_audit_logs_old_values_search ON public.audit_logs USING gin (old_values);


--
-- Name: idx_audit_logs_parent_event; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_audit_logs_parent_event ON public.audit_logs USING btree (parent_event_id);


--
-- Name: idx_audit_logs_processing_status; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_audit_logs_processing_status ON public.audit_logs USING btree (processing_status);


--
-- Name: idx_audit_logs_resource_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_audit_logs_resource_name ON public.audit_logs USING btree (affected_resource_name);


--
-- Name: idx_audit_logs_resource_type_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_audit_logs_resource_type_id ON public.audit_logs USING btree (affected_resource_type, affected_resource_id);


--
-- Name: idx_audit_logs_resource_type_time; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_audit_logs_resource_type_time ON public.audit_logs USING btree (affected_resource_type, created_at);


--
-- Name: idx_audit_logs_security_level; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_audit_logs_security_level ON public.audit_logs USING btree (security_level);


--
-- Name: idx_audit_logs_security_time; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_audit_logs_security_time ON public.audit_logs USING btree (security_level, created_at);


--
-- Name: idx_audit_logs_session_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_audit_logs_session_id ON public.audit_logs USING btree (session_id);


--
-- Name: idx_audit_logs_transaction_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_audit_logs_transaction_id ON public.audit_logs USING btree (transaction_id);


--
-- Name: idx_audit_logs_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_audit_logs_user_id ON public.audit_logs USING btree (user_id);


--
-- Name: idx_audit_logs_user_type_time; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_audit_logs_user_type_time ON public.audit_logs USING btree (user_id, event_type, created_at);


--
-- Name: idx_autowriter_usage_created_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_autowriter_usage_created_at ON public.autowriter_usage USING btree (created_at);


--
-- Name: idx_autowriter_usage_plan_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_autowriter_usage_plan_name ON public.autowriter_usage USING btree (plan_name);


--
-- Name: idx_autowriter_usage_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_autowriter_usage_user_id ON public.autowriter_usage USING btree (user_id);


--
-- Name: idx_billing_periods_payment_status; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_billing_periods_payment_status ON public.billing_periods USING btree (payment_status);


--
-- Name: idx_billing_periods_period_end; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_billing_periods_period_end ON public.billing_periods USING btree (period_end);


--
-- Name: idx_billing_periods_period_start; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_billing_periods_period_start ON public.billing_periods USING btree (period_start);


--
-- Name: idx_billing_periods_plan_name; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_billing_periods_plan_name ON public.billing_periods USING btree (plan_name);


--
-- Name: idx_billing_periods_stripe_subscription_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_billing_periods_stripe_subscription_id ON public.billing_periods USING btree (stripe_subscription_id);


--
-- Name: idx_billing_periods_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_billing_periods_user_id ON public.billing_periods USING btree (user_id);


--
-- Name: idx_content_drafts_content_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_content_drafts_content_type ON public.content_drafts USING btree (content_type);


--
-- Name: idx_content_drafts_created_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_content_drafts_created_at ON public.content_drafts USING btree (created_at DESC);


--
-- Name: idx_content_drafts_expires_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_content_drafts_expires_at ON public.content_drafts USING btree (expires_at);


--
-- Name: idx_content_drafts_search; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_content_drafts_search ON public.content_drafts USING gin (search_vector);


--
-- Name: idx_content_drafts_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_content_drafts_user_id ON public.content_drafts USING btree (user_id);


--
-- Name: idx_content_history_content_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_content_history_content_type ON public.content_history USING btree (content_type);


--
-- Name: idx_content_history_created_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_content_history_created_at ON public.content_history USING btree (created_at);


--
-- Name: idx_content_history_status; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_content_history_status ON public.content_history USING btree (status);


--
-- Name: idx_content_history_tokens_used; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_content_history_tokens_used ON public.content_history USING btree (tokens_used);


--
-- Name: idx_content_history_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_content_history_user_id ON public.content_history USING btree (user_id);


--
-- Name: idx_content_sections_draft_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_content_sections_draft_id ON public.content_sections USING btree (draft_id);


--
-- Name: idx_content_sections_order; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_content_sections_order ON public.content_sections USING btree (draft_id, order_index);


--
-- Name: idx_content_sections_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_content_sections_type ON public.content_sections USING btree (section_type);


--
-- Name: idx_downloads_content_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_downloads_content_type ON public.downloads USING btree (content_type);


--
-- Name: idx_downloads_created_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_downloads_created_at ON public.downloads USING btree (created_at);


--
-- Name: idx_downloads_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_downloads_user_id ON public.downloads USING btree (user_id);


--
-- Name: idx_drafts_content_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_drafts_content_type ON public.drafts USING btree (content_type);


--
-- Name: idx_drafts_created_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_drafts_created_at ON public.drafts USING btree (created_at);


--
-- Name: idx_drafts_status; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_drafts_status ON public.drafts USING btree (status);


--
-- Name: idx_drafts_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_drafts_user_id ON public.drafts USING btree (user_id);


--
-- Name: idx_email_reminders_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_email_reminders_type ON public.email_reminders USING btree (reminder_type);


--
-- Name: idx_email_reminders_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_email_reminders_user_id ON public.email_reminders USING btree (user_id);


--
-- Name: idx_integration_logs_created_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_integration_logs_created_at ON public.integration_logs USING btree (created_at);


--
-- Name: idx_integration_logs_integration_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_integration_logs_integration_id ON public.integration_logs USING btree (integration_id);


--
-- Name: idx_integration_logs_level; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_integration_logs_level ON public.integration_logs USING btree (log_level);


--
-- Name: idx_integration_logs_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_integration_logs_type ON public.integration_logs USING btree (log_type);


--
-- Name: idx_integration_logs_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_integration_logs_user_id ON public.integration_logs USING btree (user_id);


--
-- Name: idx_integrations_created_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_integrations_created_at ON public.integrations USING btree (created_at);


--
-- Name: idx_integrations_last_sync; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_integrations_last_sync ON public.integrations USING btree (last_sync_at);


--
-- Name: idx_integrations_provider; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_integrations_provider ON public.integrations USING btree (provider_name);


--
-- Name: idx_integrations_status; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_integrations_status ON public.integrations USING btree (connection_status);


--
-- Name: idx_integrations_tags; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_integrations_tags ON public.integrations USING gin (tags);


--
-- Name: idx_integrations_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_integrations_type ON public.integrations USING btree (integration_type);


--
-- Name: idx_integrations_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_integrations_user_id ON public.integrations USING btree (user_id);


--
-- Name: idx_notifications_category; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_notifications_category ON public.notifications USING btree (category);


--
-- Name: idx_notifications_created_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_notifications_created_at ON public.notifications USING btree (created_at);


--
-- Name: idx_notifications_is_read; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_notifications_is_read ON public.notifications USING btree (is_read);


--
-- Name: idx_notifications_priority; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_notifications_priority ON public.notifications USING btree (priority);


--
-- Name: idx_notifications_scheduled_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_notifications_scheduled_at ON public.notifications USING btree (scheduled_at);


--
-- Name: idx_notifications_status; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_notifications_status ON public.notifications USING btree (status);


--
-- Name: idx_notifications_tags; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_notifications_tags ON public.notifications USING gin (tags);


--
-- Name: idx_notifications_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_notifications_type ON public.notifications USING btree (notification_type);


--
-- Name: idx_notifications_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_notifications_user_id ON public.notifications USING btree (user_id);


--
-- Name: idx_reports_access_level; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_reports_access_level ON public.reports USING btree (access_level);


--
-- Name: idx_reports_config_search; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_reports_config_search ON public.reports USING gin (report_config);


--
-- Name: idx_reports_created_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_reports_created_at ON public.reports USING btree (created_at);


--
-- Name: idx_reports_created_by; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_reports_created_by ON public.reports USING btree (created_by);


--
-- Name: idx_reports_data_freshness; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_reports_data_freshness ON public.reports USING btree (data_freshness_hours, last_data_update);


--
-- Name: idx_reports_description_search; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_reports_description_search ON public.reports USING gin (to_tsvector('english'::regconfig, description));


--
-- Name: idx_reports_filters_search; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_reports_filters_search ON public.reports USING gin (filters);


--
-- Name: idx_reports_generation_time; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_reports_generation_time ON public.reports USING btree (generation_time_ms);


--
-- Name: idx_reports_last_run; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_reports_last_run ON public.reports USING btree (last_run_at);


--
-- Name: idx_reports_name_search; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_reports_name_search ON public.reports USING gin (to_tsvector('english'::regconfig, (report_name)::text));


--
-- Name: idx_reports_public; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_reports_public ON public.reports USING btree (is_public) WHERE (is_public = true);


--
-- Name: idx_reports_schedule_frequency; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_reports_schedule_frequency ON public.reports USING btree (schedule_frequency, next_run_at);


--
-- Name: idx_reports_scheduled; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_reports_scheduled ON public.reports USING btree (is_scheduled, next_run_at) WHERE (is_scheduled = true);


--
-- Name: idx_reports_scheduled_status; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_reports_scheduled_status ON public.reports USING btree (is_scheduled, generation_status, next_run_at);


--
-- Name: idx_reports_shared_with; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_reports_shared_with ON public.reports USING gin (shared_with);


--
-- Name: idx_reports_status; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_reports_status ON public.reports USING btree (generation_status);


--
-- Name: idx_reports_type_category; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_reports_type_category ON public.reports USING btree (report_type, report_category);


--
-- Name: idx_reports_updated_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_reports_updated_at ON public.reports USING btree (updated_at);


--
-- Name: idx_reports_user_category_status; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_reports_user_category_status ON public.reports USING btree (user_id, report_category, generation_status);


--
-- Name: idx_reports_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_reports_user_id ON public.reports USING btree (user_id);


--
-- Name: idx_reports_user_type_status; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_reports_user_type_status ON public.reports USING btree (user_id, report_type, generation_status);


--
-- Name: idx_system_config_access_env; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_system_config_access_env ON public.system_config USING btree (access_level, environment, is_active);


--
-- Name: idx_system_config_access_level; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_system_config_access_level ON public.system_config USING btree (access_level);


--
-- Name: idx_system_config_active; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_system_config_active ON public.system_config USING btree (is_active);


--
-- Name: idx_system_config_allowed_roles; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_system_config_allowed_roles ON public.system_config USING gin (allowed_roles);


--
-- Name: idx_system_config_authentication; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_system_config_authentication ON public.system_config USING btree (requires_authentication);


--
-- Name: idx_system_config_category; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_system_config_category ON public.system_config USING btree (config_category);


--
-- Name: idx_system_config_description_search; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_system_config_description_search ON public.system_config USING gin (to_tsvector('english'::regconfig, config_description));


--
-- Name: idx_system_config_env_category; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_system_config_env_category ON public.system_config USING btree (environment, config_category, is_active);


--
-- Name: idx_system_config_environment; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_system_config_environment ON public.system_config USING btree (environment);


--
-- Name: idx_system_config_health; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_system_config_health ON public.system_config USING btree (health_status, last_health_check);


--
-- Name: idx_system_config_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_system_config_key ON public.system_config USING btree (config_key);


--
-- Name: idx_system_config_name_search; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_system_config_name_search ON public.system_config USING gin (to_tsvector('english'::regconfig, (config_name)::text));


--
-- Name: idx_system_config_priority; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_system_config_priority ON public.system_config USING btree (priority, config_category);


--
-- Name: idx_system_config_scheduled; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_system_config_scheduled ON public.system_config USING btree (is_scheduled, next_update_at) WHERE (is_scheduled = true);


--
-- Name: idx_system_config_service_env; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_system_config_service_env ON public.system_config USING btree (service_name, environment, is_active);


--
-- Name: idx_system_config_value_search; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_system_config_value_search ON public.system_config USING gin (config_value_json);


--
-- Name: idx_templates_access_level; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_templates_access_level ON public.templates_categories USING btree (access_level);


--
-- Name: idx_templates_category; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_templates_category ON public.templates_categories USING btree (category);


--
-- Name: idx_templates_created_by; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_templates_created_by ON public.templates_categories USING btree (created_by);


--
-- Name: idx_templates_plan_requirement; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_templates_plan_requirement ON public.templates_categories USING btree (plan_requirement);


--
-- Name: idx_templates_tags; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_templates_tags ON public.templates_categories USING gin (tags);


--
-- Name: idx_templates_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_templates_type ON public.templates_categories USING btree (template_type);


--
-- Name: idx_token_usage_content_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_token_usage_content_id ON public.token_usage USING btree (content_id);


--
-- Name: idx_token_usage_created_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_token_usage_created_at ON public.token_usage USING btree (created_at);


--
-- Name: idx_token_usage_operation_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_token_usage_operation_type ON public.token_usage USING btree (operation_type);


--
-- Name: idx_token_usage_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_token_usage_user_id ON public.token_usage USING btree (user_id);


--
-- Name: idx_user_profiles_stripe_customer; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_user_profiles_stripe_customer ON public.user_profiles USING btree (stripe_customer_id);


--
-- Name: idx_user_profiles_trial_expires; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_user_profiles_trial_expires ON public.user_profiles USING btree (trial_expires_at);


--
-- Name: idx_user_tokens_subscription; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_user_tokens_subscription ON public.user_tokens USING btree (subscription_type);


--
-- Name: idx_user_tokens_user_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_user_tokens_user_id ON public.user_tokens USING btree (user_id);


--
-- Name: idx_users_email; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_users_email ON public.users USING btree (email);


--
-- Name: idx_users_username; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_users_username ON public.users USING btree (username);


--
-- Name: sessions_session_token_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX sessions_session_token_idx ON public.sessions USING btree (session_token);


--
-- Name: sessions_user_id_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX sessions_user_id_idx ON public.sessions USING btree (user_id);


--
-- Name: verification_tokens_token_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX verification_tokens_token_idx ON public.verification_tokens USING btree (token);


--
-- Name: ix_realtime_subscription_entity; Type: INDEX; Schema: realtime; Owner: supabase_admin
--

CREATE INDEX ix_realtime_subscription_entity ON realtime.subscription USING btree (entity);


--
-- Name: subscription_subscription_id_entity_filters_key; Type: INDEX; Schema: realtime; Owner: supabase_admin
--

CREATE UNIQUE INDEX subscription_subscription_id_entity_filters_key ON realtime.subscription USING btree (subscription_id, entity, filters);


--
-- Name: bname; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX bname ON storage.buckets USING btree (name);


--
-- Name: bucketid_objname; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX bucketid_objname ON storage.objects USING btree (bucket_id, name);


--
-- Name: idx_multipart_uploads_list; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX idx_multipart_uploads_list ON storage.s3_multipart_uploads USING btree (bucket_id, key, created_at);


--
-- Name: idx_name_bucket_level_unique; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX idx_name_bucket_level_unique ON storage.objects USING btree (name COLLATE "C", bucket_id, level);


--
-- Name: idx_objects_bucket_id_name; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX idx_objects_bucket_id_name ON storage.objects USING btree (bucket_id, name COLLATE "C");


--
-- Name: idx_objects_lower_name; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX idx_objects_lower_name ON storage.objects USING btree ((path_tokens[level]), lower(name) text_pattern_ops, bucket_id, level);


--
-- Name: idx_prefixes_lower_name; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX idx_prefixes_lower_name ON storage.prefixes USING btree (bucket_id, level, ((string_to_array(name, '/'::text))[level]), lower(name) text_pattern_ops);


--
-- Name: name_prefix_search; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX name_prefix_search ON storage.objects USING btree (name text_pattern_ops);


--
-- Name: objects_bucket_id_level_idx; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX objects_bucket_id_level_idx ON storage.objects USING btree (bucket_id, level, name COLLATE "C");


--
-- Name: users on_auth_user_created; Type: TRIGGER; Schema: auth; Owner: supabase_auth_admin
--

CREATE TRIGGER on_auth_user_created AFTER INSERT ON auth.users FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();


--
-- Name: users trigger_handle_new_user; Type: TRIGGER; Schema: auth; Owner: supabase_auth_admin
--

CREATE TRIGGER trigger_handle_new_user AFTER INSERT ON auth.users FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();


--
-- Name: analytics analytics_updated_at_trigger; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER analytics_updated_at_trigger BEFORE UPDATE ON public.analytics FOR EACH ROW EXECUTE FUNCTION public.update_analytics_updated_at();


--
-- Name: billing_periods calculate_billing_tokens_remaining; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER calculate_billing_tokens_remaining BEFORE INSERT OR UPDATE ON public.billing_periods FOR EACH ROW EXECUTE FUNCTION public.calculate_billing_tokens_remaining();


--
-- Name: content_history calculate_content_history_word_count; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER calculate_content_history_word_count BEFORE INSERT OR UPDATE ON public.content_history FOR EACH ROW EXECUTE FUNCTION public.calculate_content_history_word_count();


--
-- Name: drafts calculate_drafts_word_count; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER calculate_drafts_word_count BEFORE INSERT OR UPDATE ON public.drafts FOR EACH ROW EXECUTE FUNCTION public.calculate_drafts_word_count();


--
-- Name: integrations integration_updated_at_trigger; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER integration_updated_at_trigger BEFORE UPDATE ON public.integrations FOR EACH ROW EXECUTE FUNCTION public.update_integration_updated_at();


--
-- Name: notifications notification_status_trigger; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER notification_status_trigger BEFORE UPDATE ON public.notifications FOR EACH ROW EXECUTE FUNCTION public.update_notification_read_status();


--
-- Name: templates_categories templates_updated_at_trigger; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER templates_updated_at_trigger BEFORE UPDATE ON public.templates_categories FOR EACH ROW EXECUTE FUNCTION public.update_templates_updated_at();


--
-- Name: generated_content trig_set_file_name; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trig_set_file_name BEFORE INSERT ON public.generated_content FOR EACH ROW EXECUTE FUNCTION public.set_file_name();


--
-- Name: api_keys trigger_api_keys_permissions; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_api_keys_permissions BEFORE INSERT OR UPDATE ON public.api_keys FOR EACH ROW EXECUTE FUNCTION public.validate_api_key_permissions();


--
-- Name: api_keys trigger_api_keys_rotation; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_api_keys_rotation BEFORE INSERT OR UPDATE ON public.api_keys FOR EACH ROW EXECUTE FUNCTION public.calculate_next_rotation_date();


--
-- Name: api_keys trigger_api_keys_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_api_keys_updated_at BEFORE UPDATE ON public.api_keys FOR EACH ROW EXECUTE FUNCTION public.update_api_keys_updated_at();


--
-- Name: audit_logs trigger_audit_logs_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_audit_logs_updated_at BEFORE UPDATE ON public.audit_logs FOR EACH ROW EXECUTE FUNCTION public.update_audit_logs_updated_at();


--
-- Name: audit_logs trigger_audit_logs_validation; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_audit_logs_validation BEFORE INSERT OR UPDATE ON public.audit_logs FOR EACH ROW EXECUTE FUNCTION public.validate_audit_log_data();


--
-- Name: content_drafts trigger_content_drafts_search_vector; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_content_drafts_search_vector BEFORE INSERT OR UPDATE ON public.content_drafts FOR EACH ROW EXECUTE FUNCTION public.update_content_search_vector();


--
-- Name: content_drafts trigger_content_drafts_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_content_drafts_updated_at BEFORE UPDATE ON public.content_drafts FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();


--
-- Name: content_sections trigger_content_sections_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_content_sections_updated_at BEFORE UPDATE ON public.content_sections FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();


--
-- Name: reports trigger_reports_download_count; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_reports_download_count BEFORE UPDATE ON public.reports FOR EACH ROW EXECUTE FUNCTION public.increment_report_download_count();


--
-- Name: reports trigger_reports_generation_duration; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_reports_generation_duration BEFORE UPDATE ON public.reports FOR EACH ROW EXECUTE FUNCTION public.calculate_report_generation_duration();


--
-- Name: reports trigger_reports_schedule_validation; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_reports_schedule_validation BEFORE INSERT OR UPDATE ON public.reports FOR EACH ROW EXECUTE FUNCTION public.validate_report_schedule();


--
-- Name: reports trigger_reports_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_reports_updated_at BEFORE UPDATE ON public.reports FOR EACH ROW EXECUTE FUNCTION public.update_reports_updated_at();


--
-- Name: system_config trigger_system_config_changes_v2; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_system_config_changes_v2 BEFORE UPDATE ON public.system_config FOR EACH ROW EXECUTE FUNCTION public.track_system_config_changes_v2();


--
-- Name: system_config trigger_system_config_updated_at_v2; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_system_config_updated_at_v2 BEFORE UPDATE ON public.system_config FOR EACH ROW EXECUTE FUNCTION public.update_system_config_updated_at_v2();


--
-- Name: system_config trigger_system_config_validation_v2; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_system_config_validation_v2 BEFORE INSERT OR UPDATE ON public.system_config FOR EACH ROW EXECUTE FUNCTION public.validate_system_config_value_v2();


--
-- Name: user_profiles trigger_user_profiles_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER trigger_user_profiles_updated_at BEFORE UPDATE ON public.user_profiles FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();


--
-- Name: accounts update_accounts_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER update_accounts_updated_at BEFORE UPDATE ON public.accounts FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: autowriter_usage update_autowriter_usage_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER update_autowriter_usage_updated_at BEFORE UPDATE ON public.autowriter_usage FOR EACH ROW EXECUTE FUNCTION public.update_autowriter_usage_updated_at();


--
-- Name: billing_periods update_billing_periods_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER update_billing_periods_updated_at BEFORE UPDATE ON public.billing_periods FOR EACH ROW EXECUTE FUNCTION public.update_billing_periods_updated_at();


--
-- Name: content_history update_content_history_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER update_content_history_updated_at BEFORE UPDATE ON public.content_history FOR EACH ROW EXECUTE FUNCTION public.update_content_history_updated_at();


--
-- Name: downloads update_downloads_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER update_downloads_updated_at BEFORE UPDATE ON public.downloads FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: drafts update_drafts_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER update_drafts_updated_at BEFORE UPDATE ON public.drafts FOR EACH ROW EXECUTE FUNCTION public.update_drafts_updated_at();


--
-- Name: sessions update_sessions_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER update_sessions_updated_at BEFORE UPDATE ON public.sessions FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: user_tokens update_user_tokens_updated_at; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER update_user_tokens_updated_at BEFORE UPDATE ON public.user_tokens FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: subscription tr_check_filters; Type: TRIGGER; Schema: realtime; Owner: supabase_admin
--

CREATE TRIGGER tr_check_filters BEFORE INSERT OR UPDATE ON realtime.subscription FOR EACH ROW EXECUTE FUNCTION realtime.subscription_check_filters();


--
-- Name: buckets enforce_bucket_name_length_trigger; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER enforce_bucket_name_length_trigger BEFORE INSERT OR UPDATE OF name ON storage.buckets FOR EACH ROW EXECUTE FUNCTION storage.enforce_bucket_name_length();


--
-- Name: objects objects_delete_delete_prefix; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER objects_delete_delete_prefix AFTER DELETE ON storage.objects FOR EACH ROW EXECUTE FUNCTION storage.delete_prefix_hierarchy_trigger();


--
-- Name: objects objects_insert_create_prefix; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER objects_insert_create_prefix BEFORE INSERT ON storage.objects FOR EACH ROW EXECUTE FUNCTION storage.objects_insert_prefix_trigger();


--
-- Name: objects objects_update_create_prefix; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER objects_update_create_prefix BEFORE UPDATE ON storage.objects FOR EACH ROW WHEN (((new.name <> old.name) OR (new.bucket_id <> old.bucket_id))) EXECUTE FUNCTION storage.objects_update_prefix_trigger();


--
-- Name: prefixes prefixes_create_hierarchy; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER prefixes_create_hierarchy BEFORE INSERT ON storage.prefixes FOR EACH ROW WHEN ((pg_trigger_depth() < 1)) EXECUTE FUNCTION storage.prefixes_insert_trigger();


--
-- Name: prefixes prefixes_delete_hierarchy; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER prefixes_delete_hierarchy AFTER DELETE ON storage.prefixes FOR EACH ROW EXECUTE FUNCTION storage.delete_prefix_hierarchy_trigger();


--
-- Name: objects update_objects_updated_at; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER update_objects_updated_at BEFORE UPDATE ON storage.objects FOR EACH ROW EXECUTE FUNCTION storage.update_updated_at_column();


--
-- Name: identities identities_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: mfa_amr_claims mfa_amr_claims_session_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT mfa_amr_claims_session_id_fkey FOREIGN KEY (session_id) REFERENCES auth.sessions(id) ON DELETE CASCADE;


--
-- Name: mfa_challenges mfa_challenges_auth_factor_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_challenges
    ADD CONSTRAINT mfa_challenges_auth_factor_id_fkey FOREIGN KEY (factor_id) REFERENCES auth.mfa_factors(id) ON DELETE CASCADE;


--
-- Name: mfa_factors mfa_factors_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: one_time_tokens one_time_tokens_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.one_time_tokens
    ADD CONSTRAINT one_time_tokens_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: refresh_tokens refresh_tokens_session_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_session_id_fkey FOREIGN KEY (session_id) REFERENCES auth.sessions(id) ON DELETE CASCADE;


--
-- Name: saml_providers saml_providers_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: saml_relay_states saml_relay_states_flow_state_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_flow_state_id_fkey FOREIGN KEY (flow_state_id) REFERENCES auth.flow_state(id) ON DELETE CASCADE;


--
-- Name: saml_relay_states saml_relay_states_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: sessions sessions_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: sso_domains sso_domains_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sso_domains
    ADD CONSTRAINT sso_domains_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: analytics analytics_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.analytics
    ADD CONSTRAINT analytics_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: api_keys api_keys_created_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_keys
    ADD CONSTRAINT api_keys_created_by_fkey FOREIGN KEY (created_by) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: api_keys api_keys_revoked_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_keys
    ADD CONSTRAINT api_keys_revoked_by_fkey FOREIGN KEY (revoked_by) REFERENCES auth.users(id) ON DELETE SET NULL;


--
-- Name: api_keys api_keys_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.api_keys
    ADD CONSTRAINT api_keys_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: audit_logs audit_logs_parent_event_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.audit_logs
    ADD CONSTRAINT audit_logs_parent_event_id_fkey FOREIGN KEY (parent_event_id) REFERENCES public.audit_logs(id);


--
-- Name: audit_logs audit_logs_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.audit_logs
    ADD CONSTRAINT audit_logs_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE SET NULL;


--
-- Name: autowriter_usage autowriter_usage_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.autowriter_usage
    ADD CONSTRAINT autowriter_usage_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: billing_periods billing_periods_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.billing_periods
    ADD CONSTRAINT billing_periods_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: content_downloads content_downloads_draft_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.content_downloads
    ADD CONSTRAINT content_downloads_draft_id_fkey FOREIGN KEY (draft_id) REFERENCES public.content_drafts(id) ON DELETE CASCADE;


--
-- Name: content_downloads content_downloads_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.content_downloads
    ADD CONSTRAINT content_downloads_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: content_drafts content_drafts_previous_version_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.content_drafts
    ADD CONSTRAINT content_drafts_previous_version_id_fkey FOREIGN KEY (previous_version_id) REFERENCES public.content_drafts(id);


--
-- Name: content_drafts content_drafts_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.content_drafts
    ADD CONSTRAINT content_drafts_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: content_history content_history_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.content_history
    ADD CONSTRAINT content_history_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: content_sections content_sections_draft_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.content_sections
    ADD CONSTRAINT content_sections_draft_id_fkey FOREIGN KEY (draft_id) REFERENCES public.content_drafts(id) ON DELETE CASCADE;


--
-- Name: downloads downloads_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.downloads
    ADD CONSTRAINT downloads_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: drafts drafts_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.drafts
    ADD CONSTRAINT drafts_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: email_reminders email_reminders_draft_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.email_reminders
    ADD CONSTRAINT email_reminders_draft_id_fkey FOREIGN KEY (draft_id) REFERENCES public.content_drafts(id) ON DELETE CASCADE;


--
-- Name: email_reminders email_reminders_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.email_reminders
    ADD CONSTRAINT email_reminders_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: generated_content_files generated_content_files_content_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.generated_content_files
    ADD CONSTRAINT generated_content_files_content_id_fkey FOREIGN KEY (content_id) REFERENCES public.generated_content(id) ON DELETE CASCADE;


--
-- Name: integration_logs integration_logs_integration_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.integration_logs
    ADD CONSTRAINT integration_logs_integration_id_fkey FOREIGN KEY (integration_id) REFERENCES public.integrations(id) ON DELETE CASCADE;


--
-- Name: integration_logs integration_logs_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.integration_logs
    ADD CONSTRAINT integration_logs_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: integrations integrations_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.integrations
    ADD CONSTRAINT integrations_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: notification_preferences notification_preferences_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notification_preferences
    ADD CONSTRAINT notification_preferences_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: notifications notifications_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: reports reports_created_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reports
    ADD CONSTRAINT reports_created_by_fkey FOREIGN KEY (created_by) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: reports reports_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reports
    ADD CONSTRAINT reports_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: system_config system_config_created_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.system_config
    ADD CONSTRAINT system_config_created_by_fkey FOREIGN KEY (created_by) REFERENCES auth.users(id) ON DELETE SET NULL;


--
-- Name: system_config system_config_updated_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.system_config
    ADD CONSTRAINT system_config_updated_by_fkey FOREIGN KEY (updated_by) REFERENCES auth.users(id) ON DELETE SET NULL;


--
-- Name: templates_categories templates_categories_created_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.templates_categories
    ADD CONSTRAINT templates_categories_created_by_fkey FOREIGN KEY (created_by) REFERENCES auth.users(id) ON DELETE SET NULL;


--
-- Name: user_profiles user_profiles_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_profiles
    ADD CONSTRAINT user_profiles_id_fkey FOREIGN KEY (id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: objects objects_bucketId_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.objects
    ADD CONSTRAINT "objects_bucketId_fkey" FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: prefixes prefixes_bucketId_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.prefixes
    ADD CONSTRAINT "prefixes_bucketId_fkey" FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads s3_multipart_uploads_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads
    ADD CONSTRAINT s3_multipart_uploads_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_upload_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_upload_id_fkey FOREIGN KEY (upload_id) REFERENCES storage.s3_multipart_uploads(id) ON DELETE CASCADE;


--
-- Name: audit_log_entries; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.audit_log_entries ENABLE ROW LEVEL SECURITY;

--
-- Name: flow_state; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.flow_state ENABLE ROW LEVEL SECURITY;

--
-- Name: identities; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.identities ENABLE ROW LEVEL SECURITY;

--
-- Name: instances; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.instances ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_amr_claims; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.mfa_amr_claims ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_challenges; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.mfa_challenges ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_factors; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.mfa_factors ENABLE ROW LEVEL SECURITY;

--
-- Name: one_time_tokens; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.one_time_tokens ENABLE ROW LEVEL SECURITY;

--
-- Name: refresh_tokens; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.refresh_tokens ENABLE ROW LEVEL SECURITY;

--
-- Name: saml_providers; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.saml_providers ENABLE ROW LEVEL SECURITY;

--
-- Name: saml_relay_states; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.saml_relay_states ENABLE ROW LEVEL SECURITY;

--
-- Name: schema_migrations; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.schema_migrations ENABLE ROW LEVEL SECURITY;

--
-- Name: sessions; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.sessions ENABLE ROW LEVEL SECURITY;

--
-- Name: sso_domains; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.sso_domains ENABLE ROW LEVEL SECURITY;

--
-- Name: sso_providers; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.sso_providers ENABLE ROW LEVEL SECURITY;

--
-- Name: users; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.users ENABLE ROW LEVEL SECURITY;

--
-- Name: system_config Admin configs require admin role; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Admin configs require admin role" ON public.system_config USING (((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text));


--
-- Name: audit_logs Admins can delete audit logs; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Admins can delete audit logs" ON public.audit_logs FOR DELETE USING (((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text));


--
-- Name: templates_categories Admins can manage all templates; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Admins can manage all templates" ON public.templates_categories USING ((EXISTS ( SELECT 1
   FROM auth.users
  WHERE ((users.id = auth.uid()) AND ((users.email)::text IN ( SELECT unnest(string_to_array(current_setting('app.admin_emails'::text, true), ','::text)) AS unnest))))));


--
-- Name: audit_logs Admins can update audit logs; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Admins can update audit logs" ON public.audit_logs FOR UPDATE USING (((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text));


--
-- Name: analytics Admins can view all analytics; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Admins can view all analytics" ON public.analytics USING ((EXISTS ( SELECT 1
   FROM auth.users
  WHERE ((users.id = auth.uid()) AND ((users.email)::text = 'anlouis4@gmail.com'::text)))));


--
-- Name: integrations Admins can view all integrations; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Admins can view all integrations" ON public.integrations USING ((EXISTS ( SELECT 1
   FROM auth.users
  WHERE ((users.id = auth.uid()) AND ((users.email)::text = 'anlouis4@gmail.com'::text)))));


--
-- Name: notifications Admins can view all notifications; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Admins can view all notifications" ON public.notifications USING ((EXISTS ( SELECT 1
   FROM auth.users
  WHERE ((users.id = auth.uid()) AND ((users.email)::text = 'anlouis4@gmail.com'::text)))));


--
-- Name: system_config Public configs viewable by all; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Public configs viewable by all" ON public.system_config FOR SELECT USING ((((access_level)::text = 'public'::text) OR ((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text)));


--
-- Name: accounts Service role full access to accounts; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Service role full access to accounts" ON public.accounts USING ((auth.role() = 'service_role'::text));


--
-- Name: sessions Service role full access to sessions; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Service role full access to sessions" ON public.sessions USING ((auth.role() = 'service_role'::text));


--
-- Name: verification_tokens Service role full access to verification_tokens; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Service role full access to verification_tokens" ON public.verification_tokens USING ((auth.role() = 'service_role'::text));


--
-- Name: integration_logs System can create logs for users; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "System can create logs for users" ON public.integration_logs FOR INSERT WITH CHECK (true);


--
-- Name: notifications System can create notifications for users; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "System can create notifications for users" ON public.notifications FOR INSERT WITH CHECK (true);


--
-- Name: audit_logs System can insert audit logs; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "System can insert audit logs" ON public.audit_logs FOR INSERT WITH CHECK (((auth.role() = 'service_role'::text) OR ((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text)));


--
-- Name: system_config User configs require authentication; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "User configs require authentication" ON public.system_config FOR SELECT USING (((((access_level)::text = 'user'::text) AND (auth.uid() IS NOT NULL)) OR ((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text)));


--
-- Name: api_keys Users can create own API keys; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can create own API keys" ON public.api_keys FOR INSERT WITH CHECK (((auth.uid() = user_id) OR ((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text)));


--
-- Name: content_sections Users can create own content sections; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can create own content sections" ON public.content_sections FOR INSERT WITH CHECK ((EXISTS ( SELECT 1
   FROM public.content_drafts
  WHERE ((content_drafts.id = content_sections.draft_id) AND (content_drafts.user_id = auth.uid())))));


--
-- Name: content_downloads Users can create own downloads; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can create own downloads" ON public.content_downloads FOR INSERT WITH CHECK ((auth.uid() = user_id));


--
-- Name: content_drafts Users can create own drafts; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can create own drafts" ON public.content_drafts FOR INSERT WITH CHECK ((auth.uid() = user_id));


--
-- Name: reports Users can create reports; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can create reports" ON public.reports FOR INSERT WITH CHECK (((auth.uid() = user_id) OR ((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text)));


--
-- Name: templates_categories Users can create their own templates; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can create their own templates" ON public.templates_categories FOR INSERT WITH CHECK ((created_by = auth.uid()));


--
-- Name: api_keys Users can delete own API keys; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can delete own API keys" ON public.api_keys FOR DELETE USING (((auth.uid() = user_id) OR (auth.uid() = created_by) OR ((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text)));


--
-- Name: billing_periods Users can delete own billing; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can delete own billing" ON public.billing_periods FOR DELETE USING ((auth.uid() = user_id));


--
-- Name: content_history Users can delete own content; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can delete own content" ON public.content_history FOR DELETE USING ((auth.uid() = user_id));


--
-- Name: content_sections Users can delete own content sections; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can delete own content sections" ON public.content_sections FOR DELETE USING ((EXISTS ( SELECT 1
   FROM public.content_drafts
  WHERE ((content_drafts.id = content_sections.draft_id) AND (content_drafts.user_id = auth.uid())))));


--
-- Name: content_drafts Users can delete own drafts; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can delete own drafts" ON public.content_drafts FOR DELETE USING ((auth.uid() = user_id));


--
-- Name: drafts Users can delete own drafts; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can delete own drafts" ON public.drafts FOR DELETE USING ((auth.uid() = user_id));


--
-- Name: reports Users can delete own reports; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can delete own reports" ON public.reports FOR DELETE USING (((auth.uid() = user_id) OR (auth.uid() = created_by) OR ((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text)));


--
-- Name: integrations Users can delete their own integrations; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can delete their own integrations" ON public.integrations FOR DELETE USING ((auth.uid() = user_id));


--
-- Name: billing_periods Users can insert own billing; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can insert own billing" ON public.billing_periods FOR INSERT WITH CHECK ((auth.uid() = user_id));


--
-- Name: content_history Users can insert own content; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can insert own content" ON public.content_history FOR INSERT WITH CHECK ((auth.uid() = user_id));


--
-- Name: drafts Users can insert own drafts; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can insert own drafts" ON public.drafts FOR INSERT WITH CHECK ((auth.uid() = user_id));


--
-- Name: user_profiles Users can insert own profile; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can insert own profile" ON public.user_profiles FOR INSERT WITH CHECK ((auth.uid() = id));


--
-- Name: users Users can insert own profile; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can insert own profile" ON public.users FOR INSERT WITH CHECK ((auth.email() = email));


--
-- Name: autowriter_usage Users can insert own usage; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can insert own usage" ON public.autowriter_usage FOR INSERT WITH CHECK ((auth.uid() = user_id));


--
-- Name: analytics Users can insert their own analytics; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can insert their own analytics" ON public.analytics FOR INSERT WITH CHECK ((auth.uid() = user_id));


--
-- Name: integrations Users can insert their own integrations; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can insert their own integrations" ON public.integrations FOR INSERT WITH CHECK ((auth.uid() = user_id));


--
-- Name: notifications Users can insert their own notifications; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can insert their own notifications" ON public.notifications FOR INSERT WITH CHECK ((auth.uid() = user_id));


--
-- Name: notification_preferences Users can manage their own notification preferences; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can manage their own notification preferences" ON public.notification_preferences USING ((auth.uid() = user_id));


--
-- Name: api_keys Users can update own API keys; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can update own API keys" ON public.api_keys FOR UPDATE USING (((auth.uid() = user_id) OR (auth.uid() = created_by) OR ((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text)));


--
-- Name: billing_periods Users can update own billing; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can update own billing" ON public.billing_periods FOR UPDATE USING ((auth.uid() = user_id));


--
-- Name: content_history Users can update own content; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can update own content" ON public.content_history FOR UPDATE USING ((auth.uid() = user_id));


--
-- Name: content_sections Users can update own content sections; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can update own content sections" ON public.content_sections FOR UPDATE USING ((EXISTS ( SELECT 1
   FROM public.content_drafts
  WHERE ((content_drafts.id = content_sections.draft_id) AND (content_drafts.user_id = auth.uid())))));


--
-- Name: content_drafts Users can update own drafts; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can update own drafts" ON public.content_drafts FOR UPDATE USING ((auth.uid() = user_id));


--
-- Name: drafts Users can update own drafts; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can update own drafts" ON public.drafts FOR UPDATE USING ((auth.uid() = user_id));


--
-- Name: user_profiles Users can update own profile; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can update own profile" ON public.user_profiles FOR UPDATE USING ((auth.uid() = id));


--
-- Name: users Users can update own profile; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can update own profile" ON public.users FOR UPDATE USING ((auth.email() = email));


--
-- Name: reports Users can update own reports; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can update own reports" ON public.reports FOR UPDATE USING (((auth.uid() = user_id) OR (auth.uid() = created_by) OR ((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text)));


--
-- Name: autowriter_usage Users can update own usage; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can update own usage" ON public.autowriter_usage FOR UPDATE USING ((auth.uid() = user_id));


--
-- Name: analytics Users can update their own analytics; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can update their own analytics" ON public.analytics FOR UPDATE USING ((auth.uid() = user_id));


--
-- Name: integrations Users can update their own integrations; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can update their own integrations" ON public.integrations FOR UPDATE USING ((auth.uid() = user_id));


--
-- Name: notifications Users can update their own notifications; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can update their own notifications" ON public.notifications FOR UPDATE USING ((auth.uid() = user_id));


--
-- Name: templates_categories Users can update their own templates; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can update their own templates" ON public.templates_categories FOR UPDATE USING ((created_by = auth.uid()));


--
-- Name: api_keys Users can view own API keys; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can view own API keys" ON public.api_keys FOR SELECT USING (((auth.uid() = user_id) OR (auth.uid() = created_by) OR ((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text)));


--
-- Name: audit_logs Users can view own audit logs; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can view own audit logs" ON public.audit_logs FOR SELECT USING (((auth.uid() = user_id) OR ((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text)));


--
-- Name: billing_periods Users can view own billing; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can view own billing" ON public.billing_periods FOR SELECT USING ((auth.uid() = user_id));


--
-- Name: content_history Users can view own content; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can view own content" ON public.content_history FOR SELECT USING ((auth.uid() = user_id));


--
-- Name: content_sections Users can view own content sections; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can view own content sections" ON public.content_sections FOR SELECT USING ((EXISTS ( SELECT 1
   FROM public.content_drafts
  WHERE ((content_drafts.id = content_sections.draft_id) AND (content_drafts.user_id = auth.uid())))));


--
-- Name: content_downloads Users can view own downloads; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can view own downloads" ON public.content_downloads FOR SELECT USING ((auth.uid() = user_id));


--
-- Name: content_drafts Users can view own drafts; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can view own drafts" ON public.content_drafts FOR SELECT USING ((auth.uid() = user_id));


--
-- Name: drafts Users can view own drafts; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can view own drafts" ON public.drafts FOR SELECT USING ((auth.uid() = user_id));


--
-- Name: email_reminders Users can view own email reminders; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can view own email reminders" ON public.email_reminders FOR SELECT USING ((auth.uid() = user_id));


--
-- Name: user_profiles Users can view own profile; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can view own profile" ON public.user_profiles FOR SELECT USING ((auth.uid() = id));


--
-- Name: users Users can view own profile; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can view own profile" ON public.users FOR SELECT USING ((auth.email() = email));


--
-- Name: reports Users can view own reports; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can view own reports" ON public.reports FOR SELECT USING (((auth.uid() = user_id) OR (auth.uid() = created_by) OR (auth.uid() = ANY (shared_with)) OR (is_public = true) OR ((( SELECT users.email
   FROM auth.users
  WHERE (users.id = auth.uid())))::text = 'anlouis4@gmail.com'::text)));


--
-- Name: autowriter_usage Users can view own usage; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can view own usage" ON public.autowriter_usage FOR SELECT USING ((auth.uid() = user_id));


--
-- Name: templates_categories Users can view premium templates if they have access; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can view premium templates if they have access" ON public.templates_categories FOR SELECT USING (((access_level = 'premium'::text) AND (EXISTS ( SELECT 1
   FROM (auth.users u
     JOIN public.autowriter_usage au ON ((u.id = au.user_id)))
  WHERE ((u.id = auth.uid()) AND (au.plan_name = COALESCE(templates_categories.plan_requirement, 'Launch'::text)))))));


--
-- Name: templates_categories Users can view public templates; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can view public templates" ON public.templates_categories FOR SELECT USING ((access_level = 'public'::text));


--
-- Name: analytics Users can view their own analytics; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can view their own analytics" ON public.analytics FOR SELECT USING ((auth.uid() = user_id));


--
-- Name: integration_logs Users can view their own integration logs; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can view their own integration logs" ON public.integration_logs FOR SELECT USING ((auth.uid() = user_id));


--
-- Name: integrations Users can view their own integrations; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can view their own integrations" ON public.integrations FOR SELECT USING ((auth.uid() = user_id));


--
-- Name: notifications Users can view their own notifications; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can view their own notifications" ON public.notifications FOR SELECT USING ((auth.uid() = user_id));


--
-- Name: templates_categories Users can view their own templates; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Users can view their own templates" ON public.templates_categories FOR SELECT USING ((created_by = auth.uid()));


--
-- Name: accounts; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.accounts ENABLE ROW LEVEL SECURITY;

--
-- Name: analytics; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.analytics ENABLE ROW LEVEL SECURITY;

--
-- Name: api_keys; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.api_keys ENABLE ROW LEVEL SECURITY;

--
-- Name: audit_logs; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.audit_logs ENABLE ROW LEVEL SECURITY;

--
-- Name: autowriter_usage; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.autowriter_usage ENABLE ROW LEVEL SECURITY;

--
-- Name: billing_periods; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.billing_periods ENABLE ROW LEVEL SECURITY;

--
-- Name: content_downloads; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.content_downloads ENABLE ROW LEVEL SECURITY;

--
-- Name: content_drafts; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.content_drafts ENABLE ROW LEVEL SECURITY;

--
-- Name: content_history; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.content_history ENABLE ROW LEVEL SECURITY;

--
-- Name: content_sections; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.content_sections ENABLE ROW LEVEL SECURITY;

--
-- Name: drafts; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.drafts ENABLE ROW LEVEL SECURITY;

--
-- Name: email_reminders; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.email_reminders ENABLE ROW LEVEL SECURITY;

--
-- Name: integration_logs; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.integration_logs ENABLE ROW LEVEL SECURITY;

--
-- Name: integrations; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.integrations ENABLE ROW LEVEL SECURITY;

--
-- Name: notification_preferences; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.notification_preferences ENABLE ROW LEVEL SECURITY;

--
-- Name: notifications; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.notifications ENABLE ROW LEVEL SECURITY;

--
-- Name: reports; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.reports ENABLE ROW LEVEL SECURITY;

--
-- Name: sessions; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.sessions ENABLE ROW LEVEL SECURITY;

--
-- Name: system_config; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.system_config ENABLE ROW LEVEL SECURITY;

--
-- Name: templates_categories; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.templates_categories ENABLE ROW LEVEL SECURITY;

--
-- Name: token_usage; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.token_usage ENABLE ROW LEVEL SECURITY;

--
-- Name: token_usage token_usage_policy; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY token_usage_policy ON public.token_usage USING (true);


--
-- Name: user_profiles; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.user_profiles ENABLE ROW LEVEL SECURITY;

--
-- Name: user_tokens; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.user_tokens ENABLE ROW LEVEL SECURITY;

--
-- Name: user_tokens user_tokens_policy; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY user_tokens_policy ON public.user_tokens USING (true);


--
-- Name: users; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;

--
-- Name: verification_tokens; Type: ROW SECURITY; Schema: public; Owner: postgres
--

ALTER TABLE public.verification_tokens ENABLE ROW LEVEL SECURITY;

--
-- Name: messages; Type: ROW SECURITY; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE realtime.messages ENABLE ROW LEVEL SECURITY;

--
-- Name: buckets; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.buckets ENABLE ROW LEVEL SECURITY;

--
-- Name: buckets_analytics; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.buckets_analytics ENABLE ROW LEVEL SECURITY;

--
-- Name: migrations; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.migrations ENABLE ROW LEVEL SECURITY;

--
-- Name: objects; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.objects ENABLE ROW LEVEL SECURITY;

--
-- Name: prefixes; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.prefixes ENABLE ROW LEVEL SECURITY;

--
-- Name: s3_multipart_uploads; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.s3_multipart_uploads ENABLE ROW LEVEL SECURITY;

--
-- Name: s3_multipart_uploads_parts; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.s3_multipart_uploads_parts ENABLE ROW LEVEL SECURITY;

--
-- Name: supabase_realtime; Type: PUBLICATION; Schema: -; Owner: postgres
--

CREATE PUBLICATION supabase_realtime WITH (publish = 'insert, update, delete, truncate');


ALTER PUBLICATION supabase_realtime OWNER TO postgres;

--
-- Name: SCHEMA auth; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA auth TO anon;
GRANT USAGE ON SCHEMA auth TO authenticated;
GRANT USAGE ON SCHEMA auth TO service_role;
GRANT ALL ON SCHEMA auth TO supabase_auth_admin;
GRANT ALL ON SCHEMA auth TO dashboard_user;
GRANT USAGE ON SCHEMA auth TO postgres;


--
-- Name: SCHEMA extensions; Type: ACL; Schema: -; Owner: postgres
--

GRANT USAGE ON SCHEMA extensions TO anon;
GRANT USAGE ON SCHEMA extensions TO authenticated;
GRANT USAGE ON SCHEMA extensions TO service_role;
GRANT ALL ON SCHEMA extensions TO dashboard_user;


--
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: pg_database_owner
--

GRANT USAGE ON SCHEMA public TO postgres;
GRANT USAGE ON SCHEMA public TO anon;
GRANT USAGE ON SCHEMA public TO authenticated;
GRANT USAGE ON SCHEMA public TO service_role;


--
-- Name: SCHEMA realtime; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA realtime TO postgres;
GRANT USAGE ON SCHEMA realtime TO anon;
GRANT USAGE ON SCHEMA realtime TO authenticated;
GRANT USAGE ON SCHEMA realtime TO service_role;
GRANT ALL ON SCHEMA realtime TO supabase_realtime_admin;


--
-- Name: SCHEMA storage; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA storage TO postgres WITH GRANT OPTION;
GRANT USAGE ON SCHEMA storage TO anon;
GRANT USAGE ON SCHEMA storage TO authenticated;
GRANT USAGE ON SCHEMA storage TO service_role;
GRANT ALL ON SCHEMA storage TO supabase_storage_admin;
GRANT ALL ON SCHEMA storage TO dashboard_user;


--
-- Name: SCHEMA vault; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA vault TO postgres WITH GRANT OPTION;
GRANT USAGE ON SCHEMA vault TO service_role;


--
-- Name: FUNCTION email(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.email() TO dashboard_user;


--
-- Name: FUNCTION jwt(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.jwt() TO postgres;
GRANT ALL ON FUNCTION auth.jwt() TO dashboard_user;


--
-- Name: FUNCTION role(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.role() TO dashboard_user;


--
-- Name: FUNCTION uid(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.uid() TO dashboard_user;


--
-- Name: FUNCTION armor(bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.armor(bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.armor(bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.armor(bytea) TO dashboard_user;


--
-- Name: FUNCTION armor(bytea, text[], text[]); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.armor(bytea, text[], text[]) FROM postgres;
GRANT ALL ON FUNCTION extensions.armor(bytea, text[], text[]) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.armor(bytea, text[], text[]) TO dashboard_user;


--
-- Name: FUNCTION crypt(text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.crypt(text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.crypt(text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.crypt(text, text) TO dashboard_user;


--
-- Name: FUNCTION dearmor(text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.dearmor(text) FROM postgres;
GRANT ALL ON FUNCTION extensions.dearmor(text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.dearmor(text) TO dashboard_user;


--
-- Name: FUNCTION decrypt(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.decrypt(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.decrypt(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.decrypt(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION decrypt_iv(bytea, bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.decrypt_iv(bytea, bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.decrypt_iv(bytea, bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.decrypt_iv(bytea, bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION digest(bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.digest(bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.digest(bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.digest(bytea, text) TO dashboard_user;


--
-- Name: FUNCTION digest(text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.digest(text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.digest(text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.digest(text, text) TO dashboard_user;


--
-- Name: FUNCTION encrypt(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.encrypt(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.encrypt(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.encrypt(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION encrypt_iv(bytea, bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.encrypt_iv(bytea, bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.encrypt_iv(bytea, bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.encrypt_iv(bytea, bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION gen_random_bytes(integer); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.gen_random_bytes(integer) FROM postgres;
GRANT ALL ON FUNCTION extensions.gen_random_bytes(integer) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.gen_random_bytes(integer) TO dashboard_user;


--
-- Name: FUNCTION gen_random_uuid(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.gen_random_uuid() FROM postgres;
GRANT ALL ON FUNCTION extensions.gen_random_uuid() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.gen_random_uuid() TO dashboard_user;


--
-- Name: FUNCTION gen_salt(text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.gen_salt(text) FROM postgres;
GRANT ALL ON FUNCTION extensions.gen_salt(text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.gen_salt(text) TO dashboard_user;


--
-- Name: FUNCTION gen_salt(text, integer); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.gen_salt(text, integer) FROM postgres;
GRANT ALL ON FUNCTION extensions.gen_salt(text, integer) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.gen_salt(text, integer) TO dashboard_user;


--
-- Name: FUNCTION grant_pg_cron_access(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION extensions.grant_pg_cron_access() FROM supabase_admin;
GRANT ALL ON FUNCTION extensions.grant_pg_cron_access() TO supabase_admin WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.grant_pg_cron_access() TO dashboard_user;


--
-- Name: FUNCTION grant_pg_graphql_access(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.grant_pg_graphql_access() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION grant_pg_net_access(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION extensions.grant_pg_net_access() FROM supabase_admin;
GRANT ALL ON FUNCTION extensions.grant_pg_net_access() TO supabase_admin WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.grant_pg_net_access() TO dashboard_user;


--
-- Name: FUNCTION hmac(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.hmac(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.hmac(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.hmac(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION hmac(text, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.hmac(text, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.hmac(text, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.hmac(text, text, text) TO dashboard_user;


--
-- Name: FUNCTION pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone) FROM postgres;
GRANT ALL ON FUNCTION extensions.pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone) TO dashboard_user;


--
-- Name: FUNCTION pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone) FROM postgres;
GRANT ALL ON FUNCTION extensions.pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone) TO dashboard_user;


--
-- Name: FUNCTION pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean) FROM postgres;
GRANT ALL ON FUNCTION extensions.pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean) TO dashboard_user;


--
-- Name: FUNCTION pgp_armor_headers(text, OUT key text, OUT value text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_armor_headers(text, OUT key text, OUT value text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_armor_headers(text, OUT key text, OUT value text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_armor_headers(text, OUT key text, OUT value text) TO dashboard_user;


--
-- Name: FUNCTION pgp_key_id(bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_key_id(bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_key_id(bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_key_id(bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt(bytea, bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt(bytea, bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt_bytea(bytea, bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt_bytea(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt_bytea(bytea, bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_encrypt(text, bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_encrypt(text, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_encrypt_bytea(bytea, bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_encrypt_bytea(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_decrypt(bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_decrypt(bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_decrypt_bytea(bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_decrypt_bytea(bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_encrypt(text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_encrypt(text, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_encrypt_bytea(bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_encrypt_bytea(bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgrst_ddl_watch(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgrst_ddl_watch() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pgrst_drop_watch(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgrst_drop_watch() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION set_graphql_placeholder(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.set_graphql_placeholder() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION uuid_generate_v1(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v1() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1() TO dashboard_user;


--
-- Name: FUNCTION uuid_generate_v1mc(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v1mc() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1mc() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1mc() TO dashboard_user;


--
-- Name: FUNCTION uuid_generate_v3(namespace uuid, name text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v3(namespace uuid, name text) FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v3(namespace uuid, name text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v3(namespace uuid, name text) TO dashboard_user;


--
-- Name: FUNCTION uuid_generate_v4(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v4() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v4() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v4() TO dashboard_user;


--
-- Name: FUNCTION uuid_generate_v5(namespace uuid, name text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v5(namespace uuid, name text) FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v5(namespace uuid, name text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v5(namespace uuid, name text) TO dashboard_user;


--
-- Name: FUNCTION uuid_nil(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_nil() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_nil() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_nil() TO dashboard_user;


--
-- Name: FUNCTION uuid_ns_dns(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_ns_dns() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_ns_dns() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_ns_dns() TO dashboard_user;


--
-- Name: FUNCTION uuid_ns_oid(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_ns_oid() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_ns_oid() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_ns_oid() TO dashboard_user;


--
-- Name: FUNCTION uuid_ns_url(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_ns_url() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_ns_url() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_ns_url() TO dashboard_user;


--
-- Name: FUNCTION uuid_ns_x500(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_ns_x500() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_ns_x500() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_ns_x500() TO dashboard_user;


--
-- Name: FUNCTION graphql("operationName" text, query text, variables jsonb, extensions jsonb); Type: ACL; Schema: graphql_public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO postgres;
GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO anon;
GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO authenticated;
GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO service_role;


--
-- Name: FUNCTION get_auth(p_usename text); Type: ACL; Schema: pgbouncer; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION pgbouncer.get_auth(p_usename text) FROM PUBLIC;
GRANT ALL ON FUNCTION pgbouncer.get_auth(p_usename text) TO pgbouncer;
GRANT ALL ON FUNCTION pgbouncer.get_auth(p_usename text) TO postgres;


--
-- Name: FUNCTION _slugify(txt text); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public._slugify(txt text) TO anon;
GRANT ALL ON FUNCTION public._slugify(txt text) TO authenticated;
GRANT ALL ON FUNCTION public._slugify(txt text) TO service_role;


--
-- Name: FUNCTION calculate_billing_tokens_remaining(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.calculate_billing_tokens_remaining() TO anon;
GRANT ALL ON FUNCTION public.calculate_billing_tokens_remaining() TO authenticated;
GRANT ALL ON FUNCTION public.calculate_billing_tokens_remaining() TO service_role;


--
-- Name: FUNCTION calculate_content_history_word_count(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.calculate_content_history_word_count() TO anon;
GRANT ALL ON FUNCTION public.calculate_content_history_word_count() TO authenticated;
GRANT ALL ON FUNCTION public.calculate_content_history_word_count() TO service_role;


--
-- Name: FUNCTION calculate_drafts_word_count(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.calculate_drafts_word_count() TO anon;
GRANT ALL ON FUNCTION public.calculate_drafts_word_count() TO authenticated;
GRANT ALL ON FUNCTION public.calculate_drafts_word_count() TO service_role;


--
-- Name: FUNCTION calculate_engagement_score(p_time_spent integer, p_actions_performed integer, p_completion_rate numeric); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.calculate_engagement_score(p_time_spent integer, p_actions_performed integer, p_completion_rate numeric) TO anon;
GRANT ALL ON FUNCTION public.calculate_engagement_score(p_time_spent integer, p_actions_performed integer, p_completion_rate numeric) TO authenticated;
GRANT ALL ON FUNCTION public.calculate_engagement_score(p_time_spent integer, p_actions_performed integer, p_completion_rate numeric) TO service_role;


--
-- Name: FUNCTION calculate_next_rotation_date(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.calculate_next_rotation_date() TO anon;
GRANT ALL ON FUNCTION public.calculate_next_rotation_date() TO authenticated;
GRANT ALL ON FUNCTION public.calculate_next_rotation_date() TO service_role;


--
-- Name: FUNCTION calculate_report_generation_duration(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.calculate_report_generation_duration() TO anon;
GRANT ALL ON FUNCTION public.calculate_report_generation_duration() TO authenticated;
GRANT ALL ON FUNCTION public.calculate_report_generation_duration() TO service_role;


--
-- Name: FUNCTION calculate_template_success_rate(p_template_id uuid); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.calculate_template_success_rate(p_template_id uuid) TO anon;
GRANT ALL ON FUNCTION public.calculate_template_success_rate(p_template_id uuid) TO authenticated;
GRANT ALL ON FUNCTION public.calculate_template_success_rate(p_template_id uuid) TO service_role;


--
-- Name: FUNCTION check_api_rate_limit(p_integration_id uuid); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.check_api_rate_limit(p_integration_id uuid) TO anon;
GRANT ALL ON FUNCTION public.check_api_rate_limit(p_integration_id uuid) TO authenticated;
GRANT ALL ON FUNCTION public.check_api_rate_limit(p_integration_id uuid) TO service_role;


--
-- Name: FUNCTION check_api_rate_limit(p_key_id uuid, p_request_type character varying); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.check_api_rate_limit(p_key_id uuid, p_request_type character varying) TO anon;
GRANT ALL ON FUNCTION public.check_api_rate_limit(p_key_id uuid, p_request_type character varying) TO authenticated;
GRANT ALL ON FUNCTION public.check_api_rate_limit(p_key_id uuid, p_request_type character varying) TO service_role;


--
-- Name: FUNCTION cleanup_expired_audit_logs(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.cleanup_expired_audit_logs() TO anon;
GRANT ALL ON FUNCTION public.cleanup_expired_audit_logs() TO authenticated;
GRANT ALL ON FUNCTION public.cleanup_expired_audit_logs() TO service_role;


--
-- Name: FUNCTION cleanup_expired_content(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.cleanup_expired_content() TO anon;
GRANT ALL ON FUNCTION public.cleanup_expired_content() TO authenticated;
GRANT ALL ON FUNCTION public.cleanup_expired_content() TO service_role;


--
-- Name: FUNCTION create_sample_content(p_user_id uuid); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.create_sample_content(p_user_id uuid) TO anon;
GRANT ALL ON FUNCTION public.create_sample_content(p_user_id uuid) TO authenticated;
GRANT ALL ON FUNCTION public.create_sample_content(p_user_id uuid) TO service_role;


--
-- Name: FUNCTION delete_expired_content(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.delete_expired_content() TO anon;
GRANT ALL ON FUNCTION public.delete_expired_content() TO authenticated;
GRANT ALL ON FUNCTION public.delete_expired_content() TO service_role;


--
-- Name: FUNCTION generate_api_key_hash(p_api_key text, p_salt text); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.generate_api_key_hash(p_api_key text, p_salt text) TO anon;
GRANT ALL ON FUNCTION public.generate_api_key_hash(p_api_key text, p_salt text) TO authenticated;
GRANT ALL ON FUNCTION public.generate_api_key_hash(p_api_key text, p_salt text) TO service_role;


--
-- Name: FUNCTION get_api_key_statistics(p_user_id uuid); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.get_api_key_statistics(p_user_id uuid) TO anon;
GRANT ALL ON FUNCTION public.get_api_key_statistics(p_user_id uuid) TO authenticated;
GRANT ALL ON FUNCTION public.get_api_key_statistics(p_user_id uuid) TO service_role;


--
-- Name: FUNCTION get_config_by_category_v2(category_param character varying, env_param character varying); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.get_config_by_category_v2(category_param character varying, env_param character varying) TO anon;
GRANT ALL ON FUNCTION public.get_config_by_category_v2(category_param character varying, env_param character varying) TO authenticated;
GRANT ALL ON FUNCTION public.get_config_by_category_v2(category_param character varying, env_param character varying) TO service_role;


--
-- Name: FUNCTION get_config_json_v2(config_key_param character varying, default_value jsonb); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.get_config_json_v2(config_key_param character varying, default_value jsonb) TO anon;
GRANT ALL ON FUNCTION public.get_config_json_v2(config_key_param character varying, default_value jsonb) TO authenticated;
GRANT ALL ON FUNCTION public.get_config_json_v2(config_key_param character varying, default_value jsonb) TO service_role;


--
-- Name: FUNCTION get_config_value_v2(config_key_param character varying); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.get_config_value_v2(config_key_param character varying) TO anon;
GRANT ALL ON FUNCTION public.get_config_value_v2(config_key_param character varying) TO authenticated;
GRANT ALL ON FUNCTION public.get_config_value_v2(config_key_param character varying) TO service_role;


--
-- Name: FUNCTION get_next_report_run_time(p_frequency character varying, p_last_run timestamp with time zone); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.get_next_report_run_time(p_frequency character varying, p_last_run timestamp with time zone) TO anon;
GRANT ALL ON FUNCTION public.get_next_report_run_time(p_frequency character varying, p_last_run timestamp with time zone) TO authenticated;
GRANT ALL ON FUNCTION public.get_next_report_run_time(p_frequency character varying, p_last_run timestamp with time zone) TO service_role;


--
-- Name: FUNCTION get_report_statistics(p_user_id uuid); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.get_report_statistics(p_user_id uuid) TO anon;
GRANT ALL ON FUNCTION public.get_report_statistics(p_user_id uuid) TO authenticated;
GRANT ALL ON FUNCTION public.get_report_statistics(p_user_id uuid) TO service_role;


--
-- Name: FUNCTION get_reports_due_for_generation(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.get_reports_due_for_generation() TO anon;
GRANT ALL ON FUNCTION public.get_reports_due_for_generation() TO authenticated;
GRANT ALL ON FUNCTION public.get_reports_due_for_generation() TO service_role;


--
-- Name: FUNCTION get_resource_audit_trail(p_resource_type character varying, p_resource_id uuid, p_start_date timestamp with time zone, p_end_date timestamp with time zone); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.get_resource_audit_trail(p_resource_type character varying, p_resource_id uuid, p_start_date timestamp with time zone, p_end_date timestamp with time zone) TO anon;
GRANT ALL ON FUNCTION public.get_resource_audit_trail(p_resource_type character varying, p_resource_id uuid, p_start_date timestamp with time zone, p_end_date timestamp with time zone) TO authenticated;
GRANT ALL ON FUNCTION public.get_resource_audit_trail(p_resource_type character varying, p_resource_id uuid, p_start_date timestamp with time zone, p_end_date timestamp with time zone) TO service_role;


--
-- Name: FUNCTION get_token_limit_for_plan(plan_type text); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.get_token_limit_for_plan(plan_type text) TO anon;
GRANT ALL ON FUNCTION public.get_token_limit_for_plan(plan_type text) TO authenticated;
GRANT ALL ON FUNCTION public.get_token_limit_for_plan(plan_type text) TO service_role;


--
-- Name: FUNCTION get_unread_notification_count(p_user_id uuid); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.get_unread_notification_count(p_user_id uuid) TO anon;
GRANT ALL ON FUNCTION public.get_unread_notification_count(p_user_id uuid) TO authenticated;
GRANT ALL ON FUNCTION public.get_unread_notification_count(p_user_id uuid) TO service_role;


--
-- Name: FUNCTION get_user_activity_summary(p_user_id uuid, p_days integer); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.get_user_activity_summary(p_user_id uuid, p_days integer) TO anon;
GRANT ALL ON FUNCTION public.get_user_activity_summary(p_user_id uuid, p_days integer) TO authenticated;
GRANT ALL ON FUNCTION public.get_user_activity_summary(p_user_id uuid, p_days integer) TO service_role;


--
-- Name: FUNCTION handle_new_user(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.handle_new_user() TO anon;
GRANT ALL ON FUNCTION public.handle_new_user() TO authenticated;
GRANT ALL ON FUNCTION public.handle_new_user() TO service_role;


--
-- Name: FUNCTION handle_updated_at(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.handle_updated_at() TO anon;
GRANT ALL ON FUNCTION public.handle_updated_at() TO authenticated;
GRANT ALL ON FUNCTION public.handle_updated_at() TO service_role;


--
-- Name: FUNCTION increment_api_calls(p_integration_id uuid); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.increment_api_calls(p_integration_id uuid) TO anon;
GRANT ALL ON FUNCTION public.increment_api_calls(p_integration_id uuid) TO authenticated;
GRANT ALL ON FUNCTION public.increment_api_calls(p_integration_id uuid) TO service_role;


--
-- Name: FUNCTION increment_api_usage(p_key_id uuid, p_requests integer, p_tokens integer); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.increment_api_usage(p_key_id uuid, p_requests integer, p_tokens integer) TO anon;
GRANT ALL ON FUNCTION public.increment_api_usage(p_key_id uuid, p_requests integer, p_tokens integer) TO authenticated;
GRANT ALL ON FUNCTION public.increment_api_usage(p_key_id uuid, p_requests integer, p_tokens integer) TO service_role;


--
-- Name: FUNCTION increment_report_download_count(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.increment_report_download_count() TO anon;
GRANT ALL ON FUNCTION public.increment_report_download_count() TO authenticated;
GRANT ALL ON FUNCTION public.increment_report_download_count() TO service_role;


--
-- Name: FUNCTION is_feature_enabled_v2(feature_name character varying); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.is_feature_enabled_v2(feature_name character varying) TO anon;
GRANT ALL ON FUNCTION public.is_feature_enabled_v2(feature_name character varying) TO authenticated;
GRANT ALL ON FUNCTION public.is_feature_enabled_v2(feature_name character varying) TO service_role;


--
-- Name: FUNCTION log_content_event(p_event_type character varying, p_user_id uuid, p_resource_type character varying, p_resource_id uuid, p_resource_name character varying, p_event_description text, p_old_values jsonb, p_new_values jsonb, p_change_summary text); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.log_content_event(p_event_type character varying, p_user_id uuid, p_resource_type character varying, p_resource_id uuid, p_resource_name character varying, p_event_description text, p_old_values jsonb, p_new_values jsonb, p_change_summary text) TO anon;
GRANT ALL ON FUNCTION public.log_content_event(p_event_type character varying, p_user_id uuid, p_resource_type character varying, p_resource_id uuid, p_resource_name character varying, p_event_description text, p_old_values jsonb, p_new_values jsonb, p_change_summary text) TO authenticated;
GRANT ALL ON FUNCTION public.log_content_event(p_event_type character varying, p_user_id uuid, p_resource_type character varying, p_resource_id uuid, p_resource_name character varying, p_event_description text, p_old_values jsonb, p_new_values jsonb, p_change_summary text) TO service_role;


--
-- Name: FUNCTION log_security_event(p_event_type character varying, p_event_description text, p_event_severity character varying, p_user_id uuid, p_ip_address inet, p_event_details jsonb, p_stack_trace text); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.log_security_event(p_event_type character varying, p_event_description text, p_event_severity character varying, p_user_id uuid, p_ip_address inet, p_event_details jsonb, p_stack_trace text) TO anon;
GRANT ALL ON FUNCTION public.log_security_event(p_event_type character varying, p_event_description text, p_event_severity character varying, p_user_id uuid, p_ip_address inet, p_event_details jsonb, p_stack_trace text) TO authenticated;
GRANT ALL ON FUNCTION public.log_security_event(p_event_type character varying, p_event_description text, p_event_severity character varying, p_user_id uuid, p_ip_address inet, p_event_details jsonb, p_stack_trace text) TO service_role;


--
-- Name: FUNCTION log_user_auth_event(p_event_type character varying, p_user_id uuid, p_event_description text, p_ip_address inet, p_user_agent text, p_event_details jsonb); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.log_user_auth_event(p_event_type character varying, p_user_id uuid, p_event_description text, p_ip_address inet, p_user_agent text, p_event_details jsonb) TO anon;
GRANT ALL ON FUNCTION public.log_user_auth_event(p_event_type character varying, p_user_id uuid, p_event_description text, p_ip_address inet, p_user_agent text, p_event_details jsonb) TO authenticated;
GRANT ALL ON FUNCTION public.log_user_auth_event(p_event_type character varying, p_user_id uuid, p_event_description text, p_ip_address inet, p_user_agent text, p_event_details jsonb) TO service_role;


--
-- Name: FUNCTION mark_notifications_read(p_user_id uuid, p_notification_ids uuid[]); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.mark_notifications_read(p_user_id uuid, p_notification_ids uuid[]) TO anon;
GRANT ALL ON FUNCTION public.mark_notifications_read(p_user_id uuid, p_notification_ids uuid[]) TO authenticated;
GRANT ALL ON FUNCTION public.mark_notifications_read(p_user_id uuid, p_notification_ids uuid[]) TO service_role;


--
-- Name: FUNCTION reset_monthly_api_usage(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.reset_monthly_api_usage() TO anon;
GRANT ALL ON FUNCTION public.reset_monthly_api_usage() TO authenticated;
GRANT ALL ON FUNCTION public.reset_monthly_api_usage() TO service_role;


--
-- Name: FUNCTION rotate_api_key(p_key_id uuid, p_new_api_key text, p_rotated_by uuid); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.rotate_api_key(p_key_id uuid, p_new_api_key text, p_rotated_by uuid) TO anon;
GRANT ALL ON FUNCTION public.rotate_api_key(p_key_id uuid, p_new_api_key text, p_rotated_by uuid) TO authenticated;
GRANT ALL ON FUNCTION public.rotate_api_key(p_key_id uuid, p_new_api_key text, p_rotated_by uuid) TO service_role;


--
-- Name: FUNCTION save_generated_content(p_user_id uuid, p_title text, p_content_type text, p_topic text, p_main_content text, p_audience text, p_goal text, p_sections jsonb, p_generation_config jsonb, p_tags text[]); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.save_generated_content(p_user_id uuid, p_title text, p_content_type text, p_topic text, p_main_content text, p_audience text, p_goal text, p_sections jsonb, p_generation_config jsonb, p_tags text[]) TO anon;
GRANT ALL ON FUNCTION public.save_generated_content(p_user_id uuid, p_title text, p_content_type text, p_topic text, p_main_content text, p_audience text, p_goal text, p_sections jsonb, p_generation_config jsonb, p_tags text[]) TO authenticated;
GRANT ALL ON FUNCTION public.save_generated_content(p_user_id uuid, p_title text, p_content_type text, p_topic text, p_main_content text, p_audience text, p_goal text, p_sections jsonb, p_generation_config jsonb, p_tags text[]) TO service_role;


--
-- Name: FUNCTION set_file_name(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.set_file_name() TO anon;
GRANT ALL ON FUNCTION public.set_file_name() TO authenticated;
GRANT ALL ON FUNCTION public.set_file_name() TO service_role;


--
-- Name: FUNCTION set_usage_window(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.set_usage_window() TO anon;
GRANT ALL ON FUNCTION public.set_usage_window() TO authenticated;
GRANT ALL ON FUNCTION public.set_usage_window() TO service_role;


--
-- Name: FUNCTION test_integration_connection(p_integration_id uuid); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.test_integration_connection(p_integration_id uuid) TO anon;
GRANT ALL ON FUNCTION public.test_integration_connection(p_integration_id uuid) TO authenticated;
GRANT ALL ON FUNCTION public.test_integration_connection(p_integration_id uuid) TO service_role;


--
-- Name: FUNCTION track_system_config_changes_v2(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.track_system_config_changes_v2() TO anon;
GRANT ALL ON FUNCTION public.track_system_config_changes_v2() TO authenticated;
GRANT ALL ON FUNCTION public.track_system_config_changes_v2() TO service_role;


--
-- Name: FUNCTION update_analytics_updated_at(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.update_analytics_updated_at() TO anon;
GRANT ALL ON FUNCTION public.update_analytics_updated_at() TO authenticated;
GRANT ALL ON FUNCTION public.update_analytics_updated_at() TO service_role;


--
-- Name: FUNCTION update_api_keys_updated_at(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.update_api_keys_updated_at() TO anon;
GRANT ALL ON FUNCTION public.update_api_keys_updated_at() TO authenticated;
GRANT ALL ON FUNCTION public.update_api_keys_updated_at() TO service_role;


--
-- Name: FUNCTION update_audit_logs_updated_at(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.update_audit_logs_updated_at() TO anon;
GRANT ALL ON FUNCTION public.update_audit_logs_updated_at() TO authenticated;
GRANT ALL ON FUNCTION public.update_audit_logs_updated_at() TO service_role;


--
-- Name: FUNCTION update_autowriter_usage_updated_at(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.update_autowriter_usage_updated_at() TO anon;
GRANT ALL ON FUNCTION public.update_autowriter_usage_updated_at() TO authenticated;
GRANT ALL ON FUNCTION public.update_autowriter_usage_updated_at() TO service_role;


--
-- Name: FUNCTION update_billing_periods_updated_at(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.update_billing_periods_updated_at() TO anon;
GRANT ALL ON FUNCTION public.update_billing_periods_updated_at() TO authenticated;
GRANT ALL ON FUNCTION public.update_billing_periods_updated_at() TO service_role;


--
-- Name: FUNCTION update_config_with_audit_v2(config_key_param character varying, new_value text, user_id uuid, change_reason_param text, ticket_param character varying); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.update_config_with_audit_v2(config_key_param character varying, new_value text, user_id uuid, change_reason_param text, ticket_param character varying) TO anon;
GRANT ALL ON FUNCTION public.update_config_with_audit_v2(config_key_param character varying, new_value text, user_id uuid, change_reason_param text, ticket_param character varying) TO authenticated;
GRANT ALL ON FUNCTION public.update_config_with_audit_v2(config_key_param character varying, new_value text, user_id uuid, change_reason_param text, ticket_param character varying) TO service_role;


--
-- Name: FUNCTION update_content_draft(p_draft_id uuid, p_user_id uuid, p_create_version boolean, p_main_content text, p_sections jsonb); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.update_content_draft(p_draft_id uuid, p_user_id uuid, p_create_version boolean, p_main_content text, p_sections jsonb) TO anon;
GRANT ALL ON FUNCTION public.update_content_draft(p_draft_id uuid, p_user_id uuid, p_create_version boolean, p_main_content text, p_sections jsonb) TO authenticated;
GRANT ALL ON FUNCTION public.update_content_draft(p_draft_id uuid, p_user_id uuid, p_create_version boolean, p_main_content text, p_sections jsonb) TO service_role;


--
-- Name: FUNCTION update_content_history_updated_at(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.update_content_history_updated_at() TO anon;
GRANT ALL ON FUNCTION public.update_content_history_updated_at() TO authenticated;
GRANT ALL ON FUNCTION public.update_content_history_updated_at() TO service_role;


--
-- Name: FUNCTION update_content_search_vector(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.update_content_search_vector() TO anon;
GRANT ALL ON FUNCTION public.update_content_search_vector() TO authenticated;
GRANT ALL ON FUNCTION public.update_content_search_vector() TO service_role;


--
-- Name: FUNCTION update_drafts_updated_at(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.update_drafts_updated_at() TO anon;
GRANT ALL ON FUNCTION public.update_drafts_updated_at() TO authenticated;
GRANT ALL ON FUNCTION public.update_drafts_updated_at() TO service_role;


--
-- Name: FUNCTION update_integration_updated_at(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.update_integration_updated_at() TO anon;
GRANT ALL ON FUNCTION public.update_integration_updated_at() TO authenticated;
GRANT ALL ON FUNCTION public.update_integration_updated_at() TO service_role;


--
-- Name: FUNCTION update_notification_read_status(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.update_notification_read_status() TO anon;
GRANT ALL ON FUNCTION public.update_notification_read_status() TO authenticated;
GRANT ALL ON FUNCTION public.update_notification_read_status() TO service_role;


--
-- Name: FUNCTION update_reports_updated_at(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.update_reports_updated_at() TO anon;
GRANT ALL ON FUNCTION public.update_reports_updated_at() TO authenticated;
GRANT ALL ON FUNCTION public.update_reports_updated_at() TO service_role;


--
-- Name: FUNCTION update_system_config_updated_at_v2(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.update_system_config_updated_at_v2() TO anon;
GRANT ALL ON FUNCTION public.update_system_config_updated_at_v2() TO authenticated;
GRANT ALL ON FUNCTION public.update_system_config_updated_at_v2() TO service_role;


--
-- Name: FUNCTION update_templates_updated_at(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.update_templates_updated_at() TO anon;
GRANT ALL ON FUNCTION public.update_templates_updated_at() TO authenticated;
GRANT ALL ON FUNCTION public.update_templates_updated_at() TO service_role;


--
-- Name: FUNCTION update_updated_at_column(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.update_updated_at_column() TO anon;
GRANT ALL ON FUNCTION public.update_updated_at_column() TO authenticated;
GRANT ALL ON FUNCTION public.update_updated_at_column() TO service_role;


--
-- Name: FUNCTION validate_api_key(p_api_key_hash text, p_allowed_ips inet[], p_client_ip inet); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.validate_api_key(p_api_key_hash text, p_allowed_ips inet[], p_client_ip inet) TO anon;
GRANT ALL ON FUNCTION public.validate_api_key(p_api_key_hash text, p_allowed_ips inet[], p_client_ip inet) TO authenticated;
GRANT ALL ON FUNCTION public.validate_api_key(p_api_key_hash text, p_allowed_ips inet[], p_client_ip inet) TO service_role;


--
-- Name: FUNCTION validate_api_key_permissions(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.validate_api_key_permissions() TO anon;
GRANT ALL ON FUNCTION public.validate_api_key_permissions() TO authenticated;
GRANT ALL ON FUNCTION public.validate_api_key_permissions() TO service_role;


--
-- Name: FUNCTION validate_audit_log_data(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.validate_audit_log_data() TO anon;
GRANT ALL ON FUNCTION public.validate_audit_log_data() TO authenticated;
GRANT ALL ON FUNCTION public.validate_audit_log_data() TO service_role;


--
-- Name: FUNCTION validate_report_schedule(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.validate_report_schedule() TO anon;
GRANT ALL ON FUNCTION public.validate_report_schedule() TO authenticated;
GRANT ALL ON FUNCTION public.validate_report_schedule() TO service_role;


--
-- Name: FUNCTION validate_system_config_value_v2(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.validate_system_config_value_v2() TO anon;
GRANT ALL ON FUNCTION public.validate_system_config_value_v2() TO authenticated;
GRANT ALL ON FUNCTION public.validate_system_config_value_v2() TO service_role;


--
-- Name: FUNCTION apply_rls(wal jsonb, max_record_bytes integer); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO postgres;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO anon;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO authenticated;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO service_role;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO supabase_realtime_admin;


--
-- Name: FUNCTION broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text) TO postgres;
GRANT ALL ON FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text) TO dashboard_user;


--
-- Name: FUNCTION build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO postgres;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO anon;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO authenticated;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO service_role;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO supabase_realtime_admin;


--
-- Name: FUNCTION "cast"(val text, type_ regtype); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO postgres;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO dashboard_user;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO anon;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO authenticated;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO service_role;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO supabase_realtime_admin;


--
-- Name: FUNCTION check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO postgres;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO anon;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO authenticated;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO service_role;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO supabase_realtime_admin;


--
-- Name: FUNCTION is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO postgres;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO anon;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO authenticated;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO service_role;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO supabase_realtime_admin;


--
-- Name: FUNCTION list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) TO postgres;
GRANT ALL ON FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) TO anon;
GRANT ALL ON FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) TO authenticated;
GRANT ALL ON FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) TO service_role;
GRANT ALL ON FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) TO supabase_realtime_admin;


--
-- Name: FUNCTION quote_wal2json(entity regclass); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO postgres;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO anon;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO authenticated;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO service_role;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO supabase_realtime_admin;


--
-- Name: FUNCTION send(payload jsonb, event text, topic text, private boolean); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean) TO postgres;
GRANT ALL ON FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean) TO dashboard_user;


--
-- Name: FUNCTION subscription_check_filters(); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO postgres;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO dashboard_user;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO anon;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO authenticated;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO service_role;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO supabase_realtime_admin;


--
-- Name: FUNCTION to_regrole(role_name text); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO postgres;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO anon;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO authenticated;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO service_role;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO supabase_realtime_admin;


--
-- Name: FUNCTION topic(); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.topic() TO postgres;
GRANT ALL ON FUNCTION realtime.topic() TO dashboard_user;


--
-- Name: FUNCTION _crypto_aead_det_decrypt(message bytea, additional bytea, key_id bigint, context bytea, nonce bytea); Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT ALL ON FUNCTION vault._crypto_aead_det_decrypt(message bytea, additional bytea, key_id bigint, context bytea, nonce bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION vault._crypto_aead_det_decrypt(message bytea, additional bytea, key_id bigint, context bytea, nonce bytea) TO service_role;


--
-- Name: FUNCTION create_secret(new_secret text, new_name text, new_description text, new_key_id uuid); Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT ALL ON FUNCTION vault.create_secret(new_secret text, new_name text, new_description text, new_key_id uuid) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION vault.create_secret(new_secret text, new_name text, new_description text, new_key_id uuid) TO service_role;


--
-- Name: FUNCTION update_secret(secret_id uuid, new_secret text, new_name text, new_description text, new_key_id uuid); Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT ALL ON FUNCTION vault.update_secret(secret_id uuid, new_secret text, new_name text, new_description text, new_key_id uuid) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION vault.update_secret(secret_id uuid, new_secret text, new_name text, new_description text, new_key_id uuid) TO service_role;


--
-- Name: TABLE audit_log_entries; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.audit_log_entries TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.audit_log_entries TO postgres;
GRANT SELECT ON TABLE auth.audit_log_entries TO postgres WITH GRANT OPTION;


--
-- Name: TABLE flow_state; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.flow_state TO postgres;
GRANT SELECT ON TABLE auth.flow_state TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.flow_state TO dashboard_user;


--
-- Name: TABLE identities; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.identities TO postgres;
GRANT SELECT ON TABLE auth.identities TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.identities TO dashboard_user;


--
-- Name: TABLE instances; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.instances TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.instances TO postgres;
GRANT SELECT ON TABLE auth.instances TO postgres WITH GRANT OPTION;


--
-- Name: TABLE mfa_amr_claims; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.mfa_amr_claims TO postgres;
GRANT SELECT ON TABLE auth.mfa_amr_claims TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.mfa_amr_claims TO dashboard_user;


--
-- Name: TABLE mfa_challenges; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.mfa_challenges TO postgres;
GRANT SELECT ON TABLE auth.mfa_challenges TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.mfa_challenges TO dashboard_user;


--
-- Name: TABLE mfa_factors; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.mfa_factors TO postgres;
GRANT SELECT ON TABLE auth.mfa_factors TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.mfa_factors TO dashboard_user;


--
-- Name: TABLE oauth_clients; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.oauth_clients TO postgres;
GRANT ALL ON TABLE auth.oauth_clients TO dashboard_user;


--
-- Name: TABLE one_time_tokens; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.one_time_tokens TO postgres;
GRANT SELECT ON TABLE auth.one_time_tokens TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.one_time_tokens TO dashboard_user;


--
-- Name: TABLE refresh_tokens; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.refresh_tokens TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.refresh_tokens TO postgres;
GRANT SELECT ON TABLE auth.refresh_tokens TO postgres WITH GRANT OPTION;


--
-- Name: SEQUENCE refresh_tokens_id_seq; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON SEQUENCE auth.refresh_tokens_id_seq TO dashboard_user;
GRANT ALL ON SEQUENCE auth.refresh_tokens_id_seq TO postgres;


--
-- Name: TABLE saml_providers; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.saml_providers TO postgres;
GRANT SELECT ON TABLE auth.saml_providers TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.saml_providers TO dashboard_user;


--
-- Name: TABLE saml_relay_states; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.saml_relay_states TO postgres;
GRANT SELECT ON TABLE auth.saml_relay_states TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.saml_relay_states TO dashboard_user;


--
-- Name: TABLE sessions; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.sessions TO postgres;
GRANT SELECT ON TABLE auth.sessions TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.sessions TO dashboard_user;


--
-- Name: TABLE sso_domains; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.sso_domains TO postgres;
GRANT SELECT ON TABLE auth.sso_domains TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.sso_domains TO dashboard_user;


--
-- Name: TABLE sso_providers; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.sso_providers TO postgres;
GRANT SELECT ON TABLE auth.sso_providers TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.sso_providers TO dashboard_user;


--
-- Name: TABLE users; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.users TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.users TO postgres;
GRANT SELECT ON TABLE auth.users TO postgres WITH GRANT OPTION;


--
-- Name: TABLE pg_stat_statements; Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON TABLE extensions.pg_stat_statements FROM postgres;
GRANT ALL ON TABLE extensions.pg_stat_statements TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE extensions.pg_stat_statements TO dashboard_user;


--
-- Name: TABLE pg_stat_statements_info; Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON TABLE extensions.pg_stat_statements_info FROM postgres;
GRANT ALL ON TABLE extensions.pg_stat_statements_info TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE extensions.pg_stat_statements_info TO dashboard_user;


--
-- Name: TABLE accounts; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.accounts TO anon;
GRANT ALL ON TABLE public.accounts TO authenticated;
GRANT ALL ON TABLE public.accounts TO service_role;


--
-- Name: TABLE analytics; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.analytics TO anon;
GRANT ALL ON TABLE public.analytics TO authenticated;
GRANT ALL ON TABLE public.analytics TO service_role;


--
-- Name: TABLE api_keys; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.api_keys TO anon;
GRANT ALL ON TABLE public.api_keys TO authenticated;
GRANT ALL ON TABLE public.api_keys TO service_role;


--
-- Name: TABLE audit_logs; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.audit_logs TO anon;
GRANT ALL ON TABLE public.audit_logs TO authenticated;
GRANT ALL ON TABLE public.audit_logs TO service_role;


--
-- Name: TABLE autowriter_usage; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.autowriter_usage TO anon;
GRANT ALL ON TABLE public.autowriter_usage TO authenticated;
GRANT ALL ON TABLE public.autowriter_usage TO service_role;


--
-- Name: TABLE billing_periods; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.billing_periods TO anon;
GRANT ALL ON TABLE public.billing_periods TO authenticated;
GRANT ALL ON TABLE public.billing_periods TO service_role;


--
-- Name: TABLE content_downloads; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.content_downloads TO anon;
GRANT ALL ON TABLE public.content_downloads TO authenticated;
GRANT ALL ON TABLE public.content_downloads TO service_role;


--
-- Name: TABLE content_drafts; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.content_drafts TO anon;
GRANT ALL ON TABLE public.content_drafts TO authenticated;
GRANT ALL ON TABLE public.content_drafts TO service_role;


--
-- Name: TABLE content_history; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.content_history TO anon;
GRANT ALL ON TABLE public.content_history TO authenticated;
GRANT ALL ON TABLE public.content_history TO service_role;


--
-- Name: TABLE user_profiles; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.user_profiles TO anon;
GRANT ALL ON TABLE public.user_profiles TO authenticated;
GRANT ALL ON TABLE public.user_profiles TO service_role;


--
-- Name: TABLE content_reminder_queue; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.content_reminder_queue TO anon;
GRANT ALL ON TABLE public.content_reminder_queue TO authenticated;
GRANT ALL ON TABLE public.content_reminder_queue TO service_role;


--
-- Name: TABLE content_sections; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.content_sections TO anon;
GRANT ALL ON TABLE public.content_sections TO authenticated;
GRANT ALL ON TABLE public.content_sections TO service_role;


--
-- Name: TABLE download_tokens; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.download_tokens TO anon;
GRANT ALL ON TABLE public.download_tokens TO authenticated;
GRANT ALL ON TABLE public.download_tokens TO service_role;


--
-- Name: TABLE downloads; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.downloads TO anon;
GRANT ALL ON TABLE public.downloads TO authenticated;
GRANT ALL ON TABLE public.downloads TO service_role;


--
-- Name: TABLE drafts; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.drafts TO anon;
GRANT ALL ON TABLE public.drafts TO authenticated;
GRANT ALL ON TABLE public.drafts TO service_role;


--
-- Name: TABLE email_reminders; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.email_reminders TO anon;
GRANT ALL ON TABLE public.email_reminders TO authenticated;
GRANT ALL ON TABLE public.email_reminders TO service_role;


--
-- Name: TABLE generated_content; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.generated_content TO anon;
GRANT ALL ON TABLE public.generated_content TO authenticated;
GRANT ALL ON TABLE public.generated_content TO service_role;


--
-- Name: TABLE generated_content_files; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.generated_content_files TO anon;
GRANT ALL ON TABLE public.generated_content_files TO authenticated;
GRANT ALL ON TABLE public.generated_content_files TO service_role;


--
-- Name: TABLE integration_logs; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.integration_logs TO anon;
GRANT ALL ON TABLE public.integration_logs TO authenticated;
GRANT ALL ON TABLE public.integration_logs TO service_role;


--
-- Name: TABLE integrations; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.integrations TO anon;
GRANT ALL ON TABLE public.integrations TO authenticated;
GRANT ALL ON TABLE public.integrations TO service_role;


--
-- Name: TABLE notification_preferences; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.notification_preferences TO anon;
GRANT ALL ON TABLE public.notification_preferences TO authenticated;
GRANT ALL ON TABLE public.notification_preferences TO service_role;


--
-- Name: TABLE notifications; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.notifications TO anon;
GRANT ALL ON TABLE public.notifications TO authenticated;
GRANT ALL ON TABLE public.notifications TO service_role;


--
-- Name: TABLE reports; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.reports TO anon;
GRANT ALL ON TABLE public.reports TO authenticated;
GRANT ALL ON TABLE public.reports TO service_role;


--
-- Name: TABLE sessions; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.sessions TO anon;
GRANT ALL ON TABLE public.sessions TO authenticated;
GRANT ALL ON TABLE public.sessions TO service_role;


--
-- Name: TABLE system_config; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.system_config TO anon;
GRANT ALL ON TABLE public.system_config TO authenticated;
GRANT ALL ON TABLE public.system_config TO service_role;


--
-- Name: TABLE templates_categories; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.templates_categories TO anon;
GRANT ALL ON TABLE public.templates_categories TO authenticated;
GRANT ALL ON TABLE public.templates_categories TO service_role;


--
-- Name: TABLE template_performance; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.template_performance TO anon;
GRANT ALL ON TABLE public.template_performance TO authenticated;
GRANT ALL ON TABLE public.template_performance TO service_role;


--
-- Name: TABLE token_usage; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.token_usage TO anon;
GRANT ALL ON TABLE public.token_usage TO authenticated;
GRANT ALL ON TABLE public.token_usage TO service_role;


--
-- Name: TABLE user_drafts_summary; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.user_drafts_summary TO anon;
GRANT ALL ON TABLE public.user_drafts_summary TO authenticated;
GRANT ALL ON TABLE public.user_drafts_summary TO service_role;


--
-- Name: TABLE user_tokens; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.user_tokens TO anon;
GRANT ALL ON TABLE public.user_tokens TO authenticated;
GRANT ALL ON TABLE public.user_tokens TO service_role;


--
-- Name: TABLE users; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.users TO anon;
GRANT ALL ON TABLE public.users TO authenticated;
GRANT ALL ON TABLE public.users TO service_role;


--
-- Name: TABLE verification_tokens; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.verification_tokens TO anon;
GRANT ALL ON TABLE public.verification_tokens TO authenticated;
GRANT ALL ON TABLE public.verification_tokens TO service_role;


--
-- Name: TABLE messages; Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON TABLE realtime.messages TO postgres;
GRANT ALL ON TABLE realtime.messages TO dashboard_user;
GRANT SELECT,INSERT,UPDATE ON TABLE realtime.messages TO anon;
GRANT SELECT,INSERT,UPDATE ON TABLE realtime.messages TO authenticated;
GRANT SELECT,INSERT,UPDATE ON TABLE realtime.messages TO service_role;


--
-- Name: TABLE schema_migrations; Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON TABLE realtime.schema_migrations TO postgres;
GRANT ALL ON TABLE realtime.schema_migrations TO dashboard_user;
GRANT SELECT ON TABLE realtime.schema_migrations TO anon;
GRANT SELECT ON TABLE realtime.schema_migrations TO authenticated;
GRANT SELECT ON TABLE realtime.schema_migrations TO service_role;
GRANT ALL ON TABLE realtime.schema_migrations TO supabase_realtime_admin;


--
-- Name: TABLE subscription; Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON TABLE realtime.subscription TO postgres;
GRANT ALL ON TABLE realtime.subscription TO dashboard_user;
GRANT SELECT ON TABLE realtime.subscription TO anon;
GRANT SELECT ON TABLE realtime.subscription TO authenticated;
GRANT SELECT ON TABLE realtime.subscription TO service_role;
GRANT ALL ON TABLE realtime.subscription TO supabase_realtime_admin;


--
-- Name: SEQUENCE subscription_id_seq; Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON SEQUENCE realtime.subscription_id_seq TO postgres;
GRANT ALL ON SEQUENCE realtime.subscription_id_seq TO dashboard_user;
GRANT USAGE ON SEQUENCE realtime.subscription_id_seq TO anon;
GRANT USAGE ON SEQUENCE realtime.subscription_id_seq TO authenticated;
GRANT USAGE ON SEQUENCE realtime.subscription_id_seq TO service_role;
GRANT ALL ON SEQUENCE realtime.subscription_id_seq TO supabase_realtime_admin;


--
-- Name: TABLE buckets; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.buckets TO anon;
GRANT ALL ON TABLE storage.buckets TO authenticated;
GRANT ALL ON TABLE storage.buckets TO service_role;
GRANT ALL ON TABLE storage.buckets TO postgres WITH GRANT OPTION;


--
-- Name: TABLE buckets_analytics; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.buckets_analytics TO service_role;
GRANT ALL ON TABLE storage.buckets_analytics TO authenticated;
GRANT ALL ON TABLE storage.buckets_analytics TO anon;


--
-- Name: TABLE objects; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.objects TO anon;
GRANT ALL ON TABLE storage.objects TO authenticated;
GRANT ALL ON TABLE storage.objects TO service_role;
GRANT ALL ON TABLE storage.objects TO postgres WITH GRANT OPTION;


--
-- Name: TABLE prefixes; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.prefixes TO service_role;
GRANT ALL ON TABLE storage.prefixes TO authenticated;
GRANT ALL ON TABLE storage.prefixes TO anon;


--
-- Name: TABLE s3_multipart_uploads; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.s3_multipart_uploads TO service_role;
GRANT SELECT ON TABLE storage.s3_multipart_uploads TO authenticated;
GRANT SELECT ON TABLE storage.s3_multipart_uploads TO anon;


--
-- Name: TABLE s3_multipart_uploads_parts; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.s3_multipart_uploads_parts TO service_role;
GRANT SELECT ON TABLE storage.s3_multipart_uploads_parts TO authenticated;
GRANT SELECT ON TABLE storage.s3_multipart_uploads_parts TO anon;


--
-- Name: TABLE secrets; Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT SELECT,REFERENCES,DELETE,TRUNCATE ON TABLE vault.secrets TO postgres WITH GRANT OPTION;
GRANT SELECT,DELETE ON TABLE vault.secrets TO service_role;


--
-- Name: TABLE decrypted_secrets; Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT SELECT,REFERENCES,DELETE,TRUNCATE ON TABLE vault.decrypted_secrets TO postgres WITH GRANT OPTION;
GRANT SELECT,DELETE ON TABLE vault.decrypted_secrets TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: auth; Owner: supabase_auth_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON SEQUENCES TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: auth; Owner: supabase_auth_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON FUNCTIONS TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: auth; Owner: supabase_auth_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON TABLES TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: extensions; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA extensions GRANT ALL ON SEQUENCES TO postgres WITH GRANT OPTION;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: extensions; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA extensions GRANT ALL ON FUNCTIONS TO postgres WITH GRANT OPTION;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: extensions; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA extensions GRANT ALL ON TABLES TO postgres WITH GRANT OPTION;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: graphql; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: graphql; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: graphql; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: graphql_public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: graphql_public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: graphql_public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: public; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: public; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: public; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON TABLES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON TABLES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: realtime; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON SEQUENCES TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: realtime; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON FUNCTIONS TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: realtime; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON TABLES TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: storage; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: storage; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: storage; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO service_role;


--
-- Name: issue_graphql_placeholder; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_graphql_placeholder ON sql_drop
         WHEN TAG IN ('DROP EXTENSION')
   EXECUTE FUNCTION extensions.set_graphql_placeholder();


ALTER EVENT TRIGGER issue_graphql_placeholder OWNER TO supabase_admin;

--
-- Name: issue_pg_cron_access; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_pg_cron_access ON ddl_command_end
         WHEN TAG IN ('CREATE EXTENSION')
   EXECUTE FUNCTION extensions.grant_pg_cron_access();


ALTER EVENT TRIGGER issue_pg_cron_access OWNER TO supabase_admin;

--
-- Name: issue_pg_graphql_access; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_pg_graphql_access ON ddl_command_end
         WHEN TAG IN ('CREATE FUNCTION')
   EXECUTE FUNCTION extensions.grant_pg_graphql_access();


ALTER EVENT TRIGGER issue_pg_graphql_access OWNER TO supabase_admin;

--
-- Name: issue_pg_net_access; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_pg_net_access ON ddl_command_end
         WHEN TAG IN ('CREATE EXTENSION')
   EXECUTE FUNCTION extensions.grant_pg_net_access();


ALTER EVENT TRIGGER issue_pg_net_access OWNER TO supabase_admin;

--
-- Name: pgrst_ddl_watch; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER pgrst_ddl_watch ON ddl_command_end
   EXECUTE FUNCTION extensions.pgrst_ddl_watch();


ALTER EVENT TRIGGER pgrst_ddl_watch OWNER TO supabase_admin;

--
-- Name: pgrst_drop_watch; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER pgrst_drop_watch ON sql_drop
   EXECUTE FUNCTION extensions.pgrst_drop_watch();


ALTER EVENT TRIGGER pgrst_drop_watch OWNER TO supabase_admin;

--
-- PostgreSQL database dump complete
--

\unrestrict FTcgkiv1WLcbRqUnHGmAZaxwqF1dHy89Yhxq2zHefdkqGQc0fhGTfzVatJvwya2

