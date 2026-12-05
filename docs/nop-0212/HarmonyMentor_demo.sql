--
-- PostgreSQL database dump
--


-- Dumped from database version 16.16 (Debian 16.16-1.pgdg12+1)
-- Dumped by pg_dump version 16.16 (Debian 16.16-1.pgdg12+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

ALTER TABLE IF EXISTS ONLY public.source_documents DROP CONSTRAINT IF EXISTS source_documents_uploaded_by_fkey;
ALTER TABLE IF EXISTS ONLY public.skill_prerequisites DROP CONSTRAINT IF EXISTS skill_prerequisites_skill_id_fkey;
ALTER TABLE IF EXISTS ONLY public.skill_prerequisites DROP CONSTRAINT IF EXISTS skill_prerequisites_prerequisite_skill_id_fkey;
ALTER TABLE IF EXISTS ONLY public.review_states DROP CONSTRAINT IF EXISTS review_states_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.review_states DROP CONSTRAINT IF EXISTS review_states_review_item_id_fkey;
ALTER TABLE IF EXISTS ONLY public.review_items DROP CONSTRAINT IF EXISTS review_items_skill_id_fkey;
ALTER TABLE IF EXISTS ONLY public.review_items DROP CONSTRAINT IF EXISTS review_items_lesson_id_fkey;
ALTER TABLE IF EXISTS ONLY public.review_attempts DROP CONSTRAINT IF EXISTS review_attempts_review_state_id_fkey;
ALTER TABLE IF EXISTS ONLY public.refresh_tokens DROP CONSTRAINT IF EXISTS refresh_tokens_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.recommendation_logs DROP CONSTRAINT IF EXISTS recommendation_logs_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.practice_attempts DROP CONSTRAINT IF EXISTS practice_attempts_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.placement_results DROP CONSTRAINT IF EXISTS placement_results_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.password_reset_tokens DROP CONSTRAINT IF EXISTS password_reset_tokens_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.media_files DROP CONSTRAINT IF EXISTS media_files_created_by_fkey;
ALTER TABLE IF EXISTS ONLY public.mastery_states DROP CONSTRAINT IF EXISTS mastery_states_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.mastery_states DROP CONSTRAINT IF EXISTS mastery_states_skill_id_fkey;
ALTER TABLE IF EXISTS ONLY public.mastery_events DROP CONSTRAINT IF EXISTS mastery_events_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.mastery_events DROP CONSTRAINT IF EXISTS mastery_events_skill_id_fkey;
ALTER TABLE IF EXISTS ONLY public.lesson_sources DROP CONSTRAINT IF EXISTS lesson_sources_source_work_id_fkey;
ALTER TABLE IF EXISTS ONLY public.lesson_sources DROP CONSTRAINT IF EXISTS lesson_sources_lesson_id_fkey;
ALTER TABLE IF EXISTS ONLY public.lesson_progress DROP CONSTRAINT IF EXISTS lesson_progress_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.lesson_progress DROP CONSTRAINT IF EXISTS lesson_progress_lesson_id_fkey;
ALTER TABLE IF EXISTS ONLY public.lesson_blocks DROP CONSTRAINT IF EXISTS lesson_blocks_lesson_id_fkey;
ALTER TABLE IF EXISTS ONLY public.exercises DROP CONSTRAINT IF EXISTS exercises_skill_id_fkey;
ALTER TABLE IF EXISTS ONLY public.exercises DROP CONSTRAINT IF EXISTS exercises_lesson_id_fkey;
ALTER TABLE IF EXISTS ONLY public.exercise_versions DROP CONSTRAINT IF EXISTS exercise_versions_exercise_id_fkey;
ALTER TABLE IF EXISTS ONLY public.email_verification_tokens DROP CONSTRAINT IF EXISTS email_verification_tokens_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.drum_events DROP CONSTRAINT IF EXISTS drum_events_project_id_fkey;
ALTER TABLE IF EXISTS ONLY public.content_revisions DROP CONSTRAINT IF EXISTS content_revisions_published_by_fkey;
ALTER TABLE IF EXISTS ONLY public.content_revisions DROP CONSTRAINT IF EXISTS content_revisions_lesson_id_fkey;
ALTER TABLE IF EXISTS ONLY public.content_revisions DROP CONSTRAINT IF EXISTS content_revisions_created_by_fkey;
ALTER TABLE IF EXISTS ONLY public.composition_projects DROP CONSTRAINT IF EXISTS composition_projects_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.chord_events DROP CONSTRAINT IF EXISTS chord_events_project_id_fkey;
ALTER TABLE IF EXISTS ONLY public.chat_sessions DROP CONSTRAINT IF EXISTS chat_sessions_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.chat_messages DROP CONSTRAINT IF EXISTS chat_messages_session_id_fkey;
ALTER TABLE IF EXISTS ONLY public.chat_feedback DROP CONSTRAINT IF EXISTS chat_feedback_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.chat_feedback DROP CONSTRAINT IF EXISTS chat_feedback_message_id_fkey;
ALTER TABLE IF EXISTS ONLY public.attempts DROP CONSTRAINT IF EXISTS attempts_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.attempts DROP CONSTRAINT IF EXISTS attempts_exercise_version_id_fkey;
ALTER TABLE IF EXISTS ONLY public.attempt_errors DROP CONSTRAINT IF EXISTS attempt_errors_attempt_id_fkey;
ALTER TABLE IF EXISTS ONLY public.app_settings DROP CONSTRAINT IF EXISTS app_settings_updated_by_fkey;
ALTER TABLE IF EXISTS ONLY public.ai_summary_jobs DROP CONSTRAINT IF EXISTS ai_summary_jobs_document_id_fkey;
ALTER TABLE IF EXISTS ONLY public.ai_summary_jobs DROP CONSTRAINT IF EXISTS ai_summary_jobs_created_by_fkey;
ALTER TABLE IF EXISTS ONLY public.ai_lesson_drafts DROP CONSTRAINT IF EXISTS ai_lesson_drafts_document_id_fkey;
ALTER TABLE IF EXISTS ONLY public.ai_lesson_drafts DROP CONSTRAINT IF EXISTS ai_lesson_drafts_created_by_fkey;
ALTER TABLE IF EXISTS ONLY public.admin_audit_log DROP CONSTRAINT IF EXISTS admin_audit_log_actor_id_fkey;
DROP TRIGGER IF EXISTS hm_bao_ve_phien_ban_bai_tap ON public.exercise_versions;
DROP TRIGGER IF EXISTS hm_bao_ve_danh_tinh_cau_hoi ON public.exercises;
DROP INDEX IF EXISTS public.ix_users_email;
DROP INDEX IF EXISTS public.ix_source_documents_uploaded_by;
DROP INDEX IF EXISTS public.ix_skills_group_code;
DROP INDEX IF EXISTS public.ix_skill_prerequisites_skill_id;
DROP INDEX IF EXISTS public.ix_skill_prerequisites_prerequisite_skill_id;
DROP INDEX IF EXISTS public.ix_review_states_user_id;
DROP INDEX IF EXISTS public.ix_review_states_review_item_id;
DROP INDEX IF EXISTS public.ix_review_states_due_at;
DROP INDEX IF EXISTS public.ix_review_items_skill_id;
DROP INDEX IF EXISTS public.ix_review_items_lesson_id;
DROP INDEX IF EXISTS public.ix_review_attempts_review_state_id;
DROP INDEX IF EXISTS public.ix_review_attempts_created_at;
DROP INDEX IF EXISTS public.ix_refresh_tokens_user_id;
DROP INDEX IF EXISTS public.ix_refresh_tokens_token_hash;
DROP INDEX IF EXISTS public.ix_recommendation_logs_user_id;
DROP INDEX IF EXISTS public.ix_recommendation_logs_created_at;
DROP INDEX IF EXISTS public.ix_practice_attempts_user_id;
DROP INDEX IF EXISTS public.ix_practice_attempts_created_at;
DROP INDEX IF EXISTS public.ix_password_reset_tokens_user_id;
DROP INDEX IF EXISTS public.ix_password_reset_tokens_token_hash;
DROP INDEX IF EXISTS public.ix_mastery_states_user_id;
DROP INDEX IF EXISTS public.ix_mastery_states_skill_id;
DROP INDEX IF EXISTS public.ix_mastery_events_vn_day;
DROP INDEX IF EXISTS public.ix_mastery_events_user_id;
DROP INDEX IF EXISTS public.ix_mastery_events_skill_id;
DROP INDEX IF EXISTS public.ix_mastery_events_created_at;
DROP INDEX IF EXISTS public.ix_lessons_order_index;
DROP INDEX IF EXISTS public.ix_lesson_sources_source_work_id;
DROP INDEX IF EXISTS public.ix_lesson_sources_lesson_id;
DROP INDEX IF EXISTS public.ix_lesson_progress_user_id;
DROP INDEX IF EXISTS public.ix_lesson_progress_lesson_id;
DROP INDEX IF EXISTS public.ix_lesson_blocks_lesson_id;
DROP INDEX IF EXISTS public.ix_exercises_skill_id;
DROP INDEX IF EXISTS public.ix_exercises_lesson_id;
DROP INDEX IF EXISTS public.ix_exercise_versions_exercise_id;
DROP INDEX IF EXISTS public.ix_email_verification_tokens_user_id;
DROP INDEX IF EXISTS public.ix_email_verification_tokens_token_hash;
DROP INDEX IF EXISTS public.ix_drum_events_project_id;
DROP INDEX IF EXISTS public.ix_content_revisions_lesson_id;
DROP INDEX IF EXISTS public.ix_composition_projects_user_id;
DROP INDEX IF EXISTS public.ix_chord_events_project_id;
DROP INDEX IF EXISTS public.ix_chat_sessions_user_id;
DROP INDEX IF EXISTS public.ix_chat_sessions_updated_at;
DROP INDEX IF EXISTS public.ix_chat_messages_session_id;
DROP INDEX IF EXISTS public.ix_chat_messages_created_at;
DROP INDEX IF EXISTS public.ix_chat_feedback_user_id;
DROP INDEX IF EXISTS public.ix_attempts_user_id;
DROP INDEX IF EXISTS public.ix_attempts_exercise_version_id;
DROP INDEX IF EXISTS public.ix_attempts_created_at;
DROP INDEX IF EXISTS public.ix_attempt_errors_attempt_id;
DROP INDEX IF EXISTS public.ix_ai_summary_jobs_document_id;
DROP INDEX IF EXISTS public.ix_ai_lesson_drafts_document_id;
DROP INDEX IF EXISTS public.ix_admin_audit_log_actor_id;
DROP INDEX IF EXISTS public.ix_admin_audit_log_action;
ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS users_pkey;
ALTER TABLE IF EXISTS ONLY public.review_states DROP CONSTRAINT IF EXISTS uq_user_review_item;
ALTER TABLE IF EXISTS ONLY public.lesson_progress DROP CONSTRAINT IF EXISTS uq_user_lesson_progress;
ALTER TABLE IF EXISTS ONLY public.skill_prerequisites DROP CONSTRAINT IF EXISTS uq_skill_prerequisite;
ALTER TABLE IF EXISTS ONLY public.mastery_states DROP CONSTRAINT IF EXISTS uq_mastery_user_skill;
ALTER TABLE IF EXISTS ONLY public.lesson_sources DROP CONSTRAINT IF EXISTS uq_lesson_source;
ALTER TABLE IF EXISTS ONLY public.lesson_blocks DROP CONSTRAINT IF EXISTS uq_lesson_block_position;
ALTER TABLE IF EXISTS ONLY public.exercise_versions DROP CONSTRAINT IF EXISTS uq_exercise_version;
ALTER TABLE IF EXISTS ONLY public.source_works DROP CONSTRAINT IF EXISTS source_works_pkey;
ALTER TABLE IF EXISTS ONLY public.source_documents DROP CONSTRAINT IF EXISTS source_documents_pkey;
ALTER TABLE IF EXISTS ONLY public.skills DROP CONSTRAINT IF EXISTS skills_pkey;
ALTER TABLE IF EXISTS ONLY public.skill_prerequisites DROP CONSTRAINT IF EXISTS skill_prerequisites_pkey;
ALTER TABLE IF EXISTS ONLY public.review_states DROP CONSTRAINT IF EXISTS review_states_pkey;
ALTER TABLE IF EXISTS ONLY public.review_items DROP CONSTRAINT IF EXISTS review_items_pkey;
ALTER TABLE IF EXISTS ONLY public.review_attempts DROP CONSTRAINT IF EXISTS review_attempts_pkey;
ALTER TABLE IF EXISTS ONLY public.refresh_tokens DROP CONSTRAINT IF EXISTS refresh_tokens_pkey;
ALTER TABLE IF EXISTS ONLY public.recommendation_logs DROP CONSTRAINT IF EXISTS recommendation_logs_pkey;
ALTER TABLE IF EXISTS ONLY public.practice_attempts DROP CONSTRAINT IF EXISTS practice_attempts_pkey;
ALTER TABLE IF EXISTS ONLY public.placement_results DROP CONSTRAINT IF EXISTS placement_results_pkey;
ALTER TABLE IF EXISTS ONLY public.password_reset_tokens DROP CONSTRAINT IF EXISTS password_reset_tokens_pkey;
ALTER TABLE IF EXISTS ONLY public.media_files DROP CONSTRAINT IF EXISTS media_files_pkey;
ALTER TABLE IF EXISTS ONLY public.mastery_states DROP CONSTRAINT IF EXISTS mastery_states_pkey;
ALTER TABLE IF EXISTS ONLY public.mastery_events DROP CONSTRAINT IF EXISTS mastery_events_pkey;
ALTER TABLE IF EXISTS ONLY public.lessons DROP CONSTRAINT IF EXISTS lessons_pkey;
ALTER TABLE IF EXISTS ONLY public.lesson_sources DROP CONSTRAINT IF EXISTS lesson_sources_pkey;
ALTER TABLE IF EXISTS ONLY public.lesson_progress DROP CONSTRAINT IF EXISTS lesson_progress_pkey;
ALTER TABLE IF EXISTS ONLY public.lesson_blocks DROP CONSTRAINT IF EXISTS lesson_blocks_pkey;
ALTER TABLE IF EXISTS ONLY public.exercises DROP CONSTRAINT IF EXISTS exercises_pkey;
ALTER TABLE IF EXISTS ONLY public.exercise_versions DROP CONSTRAINT IF EXISTS exercise_versions_pkey;
ALTER TABLE IF EXISTS ONLY public.email_verification_tokens DROP CONSTRAINT IF EXISTS email_verification_tokens_pkey;
ALTER TABLE IF EXISTS ONLY public.drum_events DROP CONSTRAINT IF EXISTS drum_events_pkey;
ALTER TABLE IF EXISTS ONLY public.content_revisions DROP CONSTRAINT IF EXISTS content_revisions_pkey;
ALTER TABLE IF EXISTS ONLY public.composition_projects DROP CONSTRAINT IF EXISTS composition_projects_pkey;
ALTER TABLE IF EXISTS ONLY public.chord_events DROP CONSTRAINT IF EXISTS chord_events_pkey;
ALTER TABLE IF EXISTS ONLY public.chat_sessions DROP CONSTRAINT IF EXISTS chat_sessions_pkey;
ALTER TABLE IF EXISTS ONLY public.chat_messages DROP CONSTRAINT IF EXISTS chat_messages_pkey;
ALTER TABLE IF EXISTS ONLY public.chat_feedback DROP CONSTRAINT IF EXISTS chat_feedback_pkey;
ALTER TABLE IF EXISTS ONLY public.chat_feedback DROP CONSTRAINT IF EXISTS chat_feedback_message_id_key;
ALTER TABLE IF EXISTS ONLY public.attempts DROP CONSTRAINT IF EXISTS attempts_pkey;
ALTER TABLE IF EXISTS ONLY public.attempt_errors DROP CONSTRAINT IF EXISTS attempt_errors_pkey;
ALTER TABLE IF EXISTS ONLY public.app_settings DROP CONSTRAINT IF EXISTS app_settings_pkey;
ALTER TABLE IF EXISTS ONLY public.alembic_version DROP CONSTRAINT IF EXISTS alembic_version_pkc;
ALTER TABLE IF EXISTS ONLY public.ai_summary_jobs DROP CONSTRAINT IF EXISTS ai_summary_jobs_pkey;
ALTER TABLE IF EXISTS ONLY public.ai_lesson_drafts DROP CONSTRAINT IF EXISTS ai_lesson_drafts_pkey;
ALTER TABLE IF EXISTS ONLY public.admin_audit_log DROP CONSTRAINT IF EXISTS admin_audit_log_pkey;
ALTER TABLE IF EXISTS public.skill_prerequisites ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.review_states ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.mastery_states ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.mastery_events ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.lesson_sources ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.lesson_progress ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.chat_messages ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.chat_feedback ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.attempt_errors ALTER COLUMN id DROP DEFAULT;
ALTER TABLE IF EXISTS public.admin_audit_log ALTER COLUMN id DROP DEFAULT;
DROP TABLE IF EXISTS public.users;
DROP TABLE IF EXISTS public.source_works;
DROP TABLE IF EXISTS public.source_documents;
DROP TABLE IF EXISTS public.skills;
DROP SEQUENCE IF EXISTS public.skill_prerequisites_id_seq;
DROP TABLE IF EXISTS public.skill_prerequisites;
DROP SEQUENCE IF EXISTS public.review_states_id_seq;
DROP TABLE IF EXISTS public.review_states;
DROP TABLE IF EXISTS public.review_items;
DROP TABLE IF EXISTS public.review_attempts;
DROP TABLE IF EXISTS public.refresh_tokens;
DROP TABLE IF EXISTS public.recommendation_logs;
DROP TABLE IF EXISTS public.practice_attempts;
DROP TABLE IF EXISTS public.placement_results;
DROP TABLE IF EXISTS public.password_reset_tokens;
DROP TABLE IF EXISTS public.media_files;
DROP SEQUENCE IF EXISTS public.mastery_states_id_seq;
DROP TABLE IF EXISTS public.mastery_states;
DROP SEQUENCE IF EXISTS public.mastery_events_id_seq;
DROP TABLE IF EXISTS public.mastery_events;
DROP TABLE IF EXISTS public.lessons;
DROP SEQUENCE IF EXISTS public.lesson_sources_id_seq;
DROP TABLE IF EXISTS public.lesson_sources;
DROP SEQUENCE IF EXISTS public.lesson_progress_id_seq;
DROP TABLE IF EXISTS public.lesson_progress;
DROP TABLE IF EXISTS public.lesson_blocks;
DROP TABLE IF EXISTS public.exercises;
DROP TABLE IF EXISTS public.exercise_versions;
DROP TABLE IF EXISTS public.email_verification_tokens;
DROP TABLE IF EXISTS public.drum_events;
DROP TABLE IF EXISTS public.content_revisions;
DROP TABLE IF EXISTS public.composition_projects;
DROP TABLE IF EXISTS public.chord_events;
DROP TABLE IF EXISTS public.chat_sessions;
DROP SEQUENCE IF EXISTS public.chat_messages_id_seq;
DROP TABLE IF EXISTS public.chat_messages;
DROP SEQUENCE IF EXISTS public.chat_feedback_id_seq;
DROP TABLE IF EXISTS public.chat_feedback;
DROP TABLE IF EXISTS public.attempts;
DROP SEQUENCE IF EXISTS public.attempt_errors_id_seq;
DROP TABLE IF EXISTS public.attempt_errors;
DROP TABLE IF EXISTS public.app_settings;
DROP TABLE IF EXISTS public.alembic_version;
DROP TABLE IF EXISTS public.ai_summary_jobs;
DROP TABLE IF EXISTS public.ai_lesson_drafts;
DROP SEQUENCE IF EXISTS public.admin_audit_log_id_seq;
DROP TABLE IF EXISTS public.admin_audit_log;
DROP FUNCTION IF EXISTS public.hm_bao_ve_phien_ban_bai_tap();
DROP FUNCTION IF EXISTS public.hm_bao_ve_danh_tinh_cau_hoi();
DROP EXTENSION IF EXISTS vector;
--
-- Name: vector; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS vector WITH SCHEMA public;


--
-- Name: EXTENSION vector; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION vector IS 'vector data type and ivfflat and hnsw access methods';


--
-- Name: hm_bao_ve_danh_tinh_cau_hoi(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.hm_bao_ve_danh_tinh_cau_hoi() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    IF (NEW.lesson_id IS DISTINCT FROM OLD.lesson_id OR NEW.skill_id IS DISTINCT FROM OLD.skill_id)
       AND EXISTS (SELECT 1 FROM exercise_versions WHERE exercise_id = OLD.id) THEN
        RAISE EXCEPTION 'EXERCISE_IDENTITY_IMMUTABLE: câu % đã có phiên bản; đổi bài hoặc kỹ năng thì tạo câu mới', OLD.id
            USING ERRCODE = 'check_violation';
    END IF;
    RETURN NEW;
END;
$$;


--
-- Name: hm_bao_ve_phien_ban_bai_tap(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.hm_bao_ve_phien_ban_bai_tap() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
    locked boolean;
BEGIN
    locked := OLD.status = 'published'
        OR EXISTS (SELECT 1 FROM attempts WHERE exercise_version_id = OLD.id);
    IF TG_OP = 'DELETE' THEN
        IF locked THEN
            RAISE EXCEPTION 'EXERCISE_VERSION_IMMUTABLE: không xóa phiên bản % (đã phát hành hoặc đã có lượt làm)', OLD.id
                USING ERRCODE = 'check_violation';
        END IF;
        RETURN OLD;
    END IF;
    IF OLD.status = 'published' AND NEW.status <> 'published' THEN
        RAISE EXCEPTION 'EXERCISE_VERSION_IMMUTABLE: phiên bản % đã phát hành, không chuyển về %', OLD.id, NEW.status
            USING ERRCODE = 'check_violation';
    END IF;
    IF locked AND (
        NEW.id IS DISTINCT FROM OLD.id OR NEW.exercise_id IS DISTINCT FROM OLD.exercise_id
        OR NEW.version IS DISTINCT FROM OLD.version OR NEW.kind IS DISTINCT FROM OLD.kind
        OR NEW.prompt IS DISTINCT FROM OLD.prompt OR NEW.options::jsonb IS DISTINCT FROM OLD.options::jsonb
        OR NEW.grading_strategy IS DISTINCT FROM OLD.grading_strategy
        OR NEW.answer_key::jsonb IS DISTINCT FROM OLD.answer_key::jsonb
        OR NEW.grader_config::jsonb IS DISTINCT FROM OLD.grader_config::jsonb
        OR NEW.explanation IS DISTINCT FROM OLD.explanation
        OR NEW.provenance::jsonb IS DISTINCT FROM OLD.provenance::jsonb
        OR NEW.content_hash IS DISTINCT FROM OLD.content_hash
        OR NEW.snapshot_origin IS DISTINCT FROM OLD.snapshot_origin
    ) THEN
        RAISE EXCEPTION 'EXERCISE_VERSION_IMMUTABLE: phiên bản % đã khóa; hãy phát hành phiên bản mới', OLD.id
            USING ERRCODE = 'check_violation';
    END IF;
    RETURN NEW;
END;
$$;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: admin_audit_log; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.admin_audit_log (
    id integer NOT NULL,
    actor_id character varying(64),
    action character varying(48) NOT NULL,
    target_type character varying(32) NOT NULL,
    target_id character varying(96) NOT NULL,
    detail json NOT NULL,
    created_at timestamp with time zone NOT NULL
);


--
-- Name: admin_audit_log_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.admin_audit_log_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: admin_audit_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.admin_audit_log_id_seq OWNED BY public.admin_audit_log.id;


--
-- Name: ai_lesson_drafts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ai_lesson_drafts (
    id character varying(36) NOT NULL,
    document_id character varying(36) NOT NULL,
    created_by character varying(64),
    status character varying(16) NOT NULL,
    page_from integer NOT NULL,
    page_to integer NOT NULL,
    content json NOT NULL,
    engine_report json NOT NULL,
    model character varying(80),
    tokens_in integer,
    tokens_out integer,
    published_lesson_id character varying(32),
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    CONSTRAINT ck_ai_lesson_drafts_status CHECK (((status)::text = ANY ((ARRAY['draft'::character varying, 'published'::character varying, 'rejected'::character varying])::text[])))
);


--
-- Name: ai_summary_jobs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ai_summary_jobs (
    id character varying(36) NOT NULL,
    document_id character varying(36) NOT NULL,
    created_by character varying(64),
    status character varying(12) NOT NULL,
    pause_reason character varying(24),
    parts json NOT NULL,
    skipped_pages json NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    CONSTRAINT ck_ai_summary_jobs_status CHECK (((status)::text = ANY ((ARRAY['running'::character varying, 'paused'::character varying, 'done'::character varying, 'cancelled'::character varying])::text[])))
);


--
-- Name: alembic_version; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.alembic_version (
    version_num character varying(32) NOT NULL
);


--
-- Name: app_settings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.app_settings (
    key character varying(64) NOT NULL,
    value json NOT NULL,
    updated_by character varying(64),
    updated_at timestamp with time zone NOT NULL
);


--
-- Name: attempt_errors; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.attempt_errors (
    id integer NOT NULL,
    attempt_id character varying(64) NOT NULL,
    code character varying(100) NOT NULL,
    detail json NOT NULL
);


--
-- Name: attempt_errors_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.attempt_errors_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: attempt_errors_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.attempt_errors_id_seq OWNED BY public.attempt_errors.id;


--
-- Name: attempts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.attempts (
    id character varying(64) NOT NULL,
    user_id character varying(64) NOT NULL,
    exercise_version_id character varying(80) NOT NULL,
    answer json NOT NULL,
    correct boolean NOT NULL,
    score double precision NOT NULL,
    primary_error character varying(100),
    feedback text,
    created_at timestamp with time zone NOT NULL,
    is_test boolean DEFAULT false NOT NULL
);


--
-- Name: chat_feedback; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.chat_feedback (
    id integer NOT NULL,
    message_id integer NOT NULL,
    user_id character varying(64) NOT NULL,
    stars integer NOT NULL,
    comment text,
    CONSTRAINT ck_chat_feedback_stars CHECK (((stars >= 1) AND (stars <= 5)))
);


--
-- Name: chat_feedback_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.chat_feedback_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: chat_feedback_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.chat_feedback_id_seq OWNED BY public.chat_feedback.id;


--
-- Name: chat_messages; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.chat_messages (
    id integer NOT NULL,
    session_id character varying(36) NOT NULL,
    role character varying(16) NOT NULL,
    content text NOT NULL,
    intent character varying(32),
    citations json NOT NULL,
    engine_claims json NOT NULL,
    tool_calls json NOT NULL,
    hint_level integer,
    status character varying(16) NOT NULL,
    latency_ms integer,
    tokens_in integer,
    tokens_out integer,
    created_at timestamp with time zone NOT NULL,
    CONSTRAINT ck_chat_messages_role CHECK (((role)::text = ANY ((ARRAY['user'::character varying, 'assistant'::character varying, 'tool'::character varying])::text[]))),
    CONSTRAINT ck_chat_messages_status CHECK (((status)::text = ANY ((ARRAY['ok'::character varying, 'failed'::character varying, 'fallback'::character varying])::text[])))
);


--
-- Name: chat_messages_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.chat_messages_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: chat_messages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.chat_messages_id_seq OWNED BY public.chat_messages.id;


--
-- Name: chat_sessions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.chat_sessions (
    id character varying(36) NOT NULL,
    user_id character varying(64) NOT NULL,
    mode character varying(24) NOT NULL,
    summary text,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    CONSTRAINT ck_chat_sessions_mode CHECK (((mode)::text = ANY ((ARRAY['companion'::character varying, 'harmony_assistant'::character varying])::text[])))
);


--
-- Name: chord_events; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.chord_events (
    id character varying(36) NOT NULL,
    project_id character varying(36) NOT NULL,
    start_beat double precision NOT NULL,
    duration_beats double precision NOT NULL,
    symbol character varying(32) NOT NULL
);


--
-- Name: composition_projects; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.composition_projects (
    id character varying(36) NOT NULL,
    user_id character varying(64) NOT NULL,
    name character varying(120) NOT NULL,
    key character varying(8) NOT NULL,
    tempo_bpm integer NOT NULL,
    time_signature character varying(8) DEFAULT '4/4'::character varying NOT NULL,
    bars integer NOT NULL,
    style character varying(16) NOT NULL,
    is_test boolean DEFAULT false NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    deleted_at timestamp with time zone,
    seed integer DEFAULT 1 NOT NULL,
    energy integer DEFAULT 2 NOT NULL,
    mix json,
    arrangement_version integer DEFAULT 0 NOT NULL,
    form json,
    CONSTRAINT ck_composition_bars CHECK (((bars >= 4) AND (bars <= 8))),
    CONSTRAINT ck_composition_tempo CHECK (((tempo_bpm >= 60) AND (tempo_bpm <= 160)))
);


--
-- Name: content_revisions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.content_revisions (
    id character varying(36) NOT NULL,
    lesson_id character varying(32) NOT NULL,
    kind character varying(16) NOT NULL,
    target character varying(64) NOT NULL,
    payload json NOT NULL,
    status character varying(16) NOT NULL,
    note text,
    created_by character varying(64),
    created_at timestamp with time zone NOT NULL,
    published_by character varying(64),
    published_at timestamp with time zone,
    CONSTRAINT ck_content_revisions_kind CHECK (((kind)::text = ANY ((ARRAY['block'::character varying, 'visibility'::character varying])::text[]))),
    CONSTRAINT ck_content_revisions_status CHECK (((status)::text = ANY ((ARRAY['draft'::character varying, 'published'::character varying])::text[])))
);


--
-- Name: drum_events; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.drum_events (
    id character varying(36) NOT NULL,
    project_id character varying(36) NOT NULL,
    drum character varying(8) NOT NULL,
    start_beat double precision NOT NULL,
    velocity integer NOT NULL,
    CONSTRAINT ck_drum_kind CHECK (((drum)::text = ANY ((ARRAY['kick'::character varying, 'snare'::character varying, 'hat'::character varying, 'rim'::character varying, 'xstick'::character varying, 'br_snare'::character varying, 'hh_c'::character varying, 'hh_o'::character varying, 'hh_p'::character varying, 'br_hh'::character varying, 'ride'::character varying, 'ride_b'::character varying, 'br_ride'::character varying, 'crash'::character varying, 'tom_h'::character varying, 'tom_m'::character varying, 'tom_f'::character varying, 'conga_h'::character varying, 'conga_l'::character varying, 'shaker'::character varying, 'tamb'::character varying, 'tri'::character varying, 'clap'::character varying])::text[])))
);


--
-- Name: email_verification_tokens; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.email_verification_tokens (
    id character varying(36) NOT NULL,
    user_id character varying(64) NOT NULL,
    token_hash character varying(64) NOT NULL,
    created_at timestamp with time zone NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    used_at timestamp with time zone,
    requested_ip character varying(64)
);


--
-- Name: exercise_versions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.exercise_versions (
    id character varying(80) NOT NULL,
    exercise_id character varying(64) NOT NULL,
    version integer NOT NULL,
    answer_key json NOT NULL,
    grader_config json NOT NULL,
    explanation text,
    created_at timestamp with time zone NOT NULL,
    provenance json,
    kind character varying(40),
    prompt text,
    options json,
    grading_strategy character varying(40),
    status character varying(16) DEFAULT 'draft'::character varying NOT NULL,
    published_at timestamp with time zone,
    content_hash character varying(64),
    snapshot_origin character varying(16) DEFAULT 'missing'::character varying NOT NULL,
    CONSTRAINT ck_exercise_versions_origin CHECK (((snapshot_origin)::text = ANY ((ARRAY['seed'::character varying, 'git_history'::character varying, 'missing'::character varying])::text[]))),
    CONSTRAINT ck_exercise_versions_snapshot CHECK ((((snapshot_origin)::text = 'missing'::text) OR ((kind IS NOT NULL) AND (prompt IS NOT NULL) AND (grading_strategy IS NOT NULL) AND (content_hash IS NOT NULL)))),
    CONSTRAINT ck_exercise_versions_status CHECK (((status)::text = ANY ((ARRAY['draft'::character varying, 'published'::character varying])::text[])))
);


--
-- Name: exercises; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.exercises (
    id character varying(64) NOT NULL,
    lesson_id character varying(32) NOT NULL,
    skill_id character varying(120) NOT NULL,
    kind character varying(40) NOT NULL,
    prompt text NOT NULL,
    options json,
    grading_strategy character varying(40) NOT NULL,
    "position" integer NOT NULL,
    active boolean NOT NULL,
    deleted_at timestamp with time zone
);


--
-- Name: lesson_blocks; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lesson_blocks (
    id character varying(64) NOT NULL,
    lesson_id character varying(32) NOT NULL,
    "position" integer NOT NULL,
    block_type character varying(40) NOT NULL,
    payload json NOT NULL
);


--
-- Name: lesson_progress; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lesson_progress (
    id integer NOT NULL,
    user_id character varying(64) NOT NULL,
    lesson_id character varying(32) NOT NULL,
    status character varying(32) NOT NULL,
    started_at timestamp with time zone NOT NULL,
    completed_at timestamp with time zone
);


--
-- Name: lesson_progress_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.lesson_progress_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: lesson_progress_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.lesson_progress_id_seq OWNED BY public.lesson_progress.id;


--
-- Name: lesson_sources; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lesson_sources (
    id integer NOT NULL,
    lesson_id character varying(32) NOT NULL,
    source_work_id character varying(80) NOT NULL,
    locator character varying(300) NOT NULL,
    note text
);


--
-- Name: lesson_sources_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.lesson_sources_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: lesson_sources_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.lesson_sources_id_seq OWNED BY public.lesson_sources.id;


--
-- Name: lessons; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lessons (
    id character varying(32) NOT NULL,
    order_index integer NOT NULL,
    track character varying(80) NOT NULL,
    title character varying(240) NOT NULL,
    status character varying(32) NOT NULL,
    objectives json NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    sort_key integer,
    deleted_at timestamp with time zone,
    admin_meta json
);


--
-- Name: mastery_events; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.mastery_events (
    id integer NOT NULL,
    user_id character varying(64) NOT NULL,
    skill_id character varying(120) NOT NULL,
    source character varying(16) NOT NULL,
    source_id character varying(64) NOT NULL,
    result double precision,
    counted boolean NOT NULL,
    score_before double precision,
    score_after double precision NOT NULL,
    vn_day character varying(10) NOT NULL,
    created_at timestamp with time zone NOT NULL,
    CONSTRAINT ck_mastery_event_source CHECK (((source)::text = ANY ((ARRAY['attempt'::character varying, 'review'::character varying, 'placement'::character varying])::text[])))
);


--
-- Name: mastery_events_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.mastery_events_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: mastery_events_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.mastery_events_id_seq OWNED BY public.mastery_events.id;


--
-- Name: mastery_states; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.mastery_states (
    id integer NOT NULL,
    user_id character varying(64) NOT NULL,
    skill_id character varying(120) NOT NULL,
    score double precision NOT NULL,
    attempts_count integer NOT NULL,
    last_error_code character varying(100),
    updated_at timestamp with time zone NOT NULL
);


--
-- Name: mastery_states_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.mastery_states_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: mastery_states_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.mastery_states_id_seq OWNED BY public.mastery_states.id;


--
-- Name: media_files; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.media_files (
    id character varying(64) NOT NULL,
    filename character varying(200) NOT NULL,
    content_type character varying(60) NOT NULL,
    size integer NOT NULL,
    data bytea NOT NULL,
    created_by character varying(64),
    created_at timestamp with time zone NOT NULL
);


--
-- Name: password_reset_tokens; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.password_reset_tokens (
    id character varying(36) NOT NULL,
    user_id character varying(64) NOT NULL,
    token_hash character varying(64) NOT NULL,
    created_at timestamp with time zone NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    used_at timestamp with time zone,
    requested_ip character varying(64)
);


--
-- Name: placement_results; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.placement_results (
    user_id character varying(64) NOT NULL,
    status character varying(16) NOT NULL,
    answers json NOT NULL,
    taken_count integer NOT NULL,
    completed_at timestamp with time zone NOT NULL,
    CONSTRAINT ck_placement_status CHECK (((status)::text = ANY ((ARRAY['completed'::character varying, 'skipped'::character varying])::text[])))
);


--
-- Name: practice_attempts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.practice_attempts (
    id character varying(36) NOT NULL,
    user_id character varying(64) NOT NULL,
    kind character varying(16) NOT NULL,
    level character varying(8),
    question json NOT NULL,
    answer json NOT NULL,
    correct boolean NOT NULL,
    primary_error character varying(100),
    is_test boolean DEFAULT false NOT NULL,
    created_at timestamp with time zone NOT NULL,
    CONSTRAINT ck_practice_kind CHECK (((kind)::text = ANY ((ARRAY['chord'::character varying, 'interval'::character varying, 'scale'::character varying, 'roman'::character varying])::text[])))
);


--
-- Name: recommendation_logs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.recommendation_logs (
    id character varying(64) NOT NULL,
    user_id character varying(64) NOT NULL,
    lesson_ids json NOT NULL,
    scores json NOT NULL,
    explanation text,
    context json NOT NULL,
    clicked_lesson_id character varying(32),
    clicked_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL
);


--
-- Name: refresh_tokens; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.refresh_tokens (
    id character varying(36) NOT NULL,
    user_id character varying(64) NOT NULL,
    token_hash character varying(64) NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    revoked_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL,
    remember boolean DEFAULT true NOT NULL,
    session_started_at timestamp with time zone
);


--
-- Name: review_attempts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.review_attempts (
    id character varying(64) NOT NULL,
    review_state_id integer NOT NULL,
    answer json NOT NULL,
    correct boolean NOT NULL,
    rating character varying(16) NOT NULL,
    response_time_ms integer,
    created_at timestamp with time zone NOT NULL,
    due_before timestamp with time zone
);


--
-- Name: review_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.review_items (
    id character varying(64) NOT NULL,
    lesson_id character varying(32) NOT NULL,
    skill_id character varying(120) NOT NULL,
    mode character varying(32) NOT NULL,
    front text NOT NULL,
    back text NOT NULL,
    grading_strategy character varying(40) NOT NULL,
    answer_key json NOT NULL,
    grader_config json NOT NULL,
    provenance json,
    deleted_at timestamp with time zone
);


--
-- Name: review_states; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.review_states (
    id integer NOT NULL,
    user_id character varying(64) NOT NULL,
    review_item_id character varying(64) NOT NULL,
    status character varying(32) NOT NULL,
    stage integer NOT NULL,
    interval_days integer NOT NULL,
    due_at timestamp with time zone NOT NULL,
    success_streak integer NOT NULL,
    failure_count integer NOT NULL,
    last_reviewed_at timestamp with time zone
);


--
-- Name: review_states_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.review_states_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: review_states_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.review_states_id_seq OWNED BY public.review_states.id;


--
-- Name: skill_prerequisites; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.skill_prerequisites (
    id integer NOT NULL,
    skill_id character varying(120) NOT NULL,
    prerequisite_skill_id character varying(120) NOT NULL
);


--
-- Name: skill_prerequisites_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.skill_prerequisites_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: skill_prerequisites_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.skill_prerequisites_id_seq OWNED BY public.skill_prerequisites.id;


--
-- Name: skills; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.skills (
    id character varying(120) NOT NULL,
    name character varying(200) NOT NULL,
    domain character varying(80) NOT NULL,
    srs_code character varying(40),
    group_code character varying(40),
    ready_threshold double precision DEFAULT '0.6'::double precision NOT NULL,
    mastery_threshold double precision DEFAULT '0.8'::double precision NOT NULL
);


--
-- Name: source_documents; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.source_documents (
    id character varying(36) NOT NULL,
    uploaded_by character varying(64),
    filename character varying(240) NOT NULL,
    kind character varying(8) NOT NULL,
    size_bytes integer NOT NULL,
    sha256 character varying(64) NOT NULL,
    source_title character varying(300) NOT NULL,
    source_note character varying(300),
    consent boolean NOT NULL,
    pages json NOT NULL,
    created_at timestamp with time zone NOT NULL,
    deleted_at timestamp with time zone,
    relevance_status character varying(10) DEFAULT 'accepted'::character varying NOT NULL,
    relevance_score double precision,
    relevance_reason text,
    relevance_detail json,
    reviewed_by character varying(64),
    reviewed_at timestamp with time zone,
    CONSTRAINT ck_source_documents_relevance_status CHECK (((relevance_status)::text = ANY ((ARRAY['accepted'::character varying, 'pending'::character varying, 'rejected'::character varying])::text[])))
);


--
-- Name: source_works; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.source_works (
    id character varying(80) NOT NULL,
    title character varying(300) NOT NULL,
    author character varying(200),
    url character varying(800)
);


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id character varying(64) NOT NULL,
    display_name character varying(160) NOT NULL,
    created_at timestamp with time zone NOT NULL,
    email character varying(320),
    hashed_password character varying(128),
    role character varying(16) DEFAULT 'learner'::character varying NOT NULL,
    preferred_instrument character varying(16),
    goal_text text,
    is_active boolean DEFAULT true NOT NULL,
    is_synthetic boolean DEFAULT false NOT NULL,
    goal_embedding json,
    goal_embedding_model character varying(80),
    avatar_key character varying(24),
    password_changed_at timestamp with time zone,
    email_verified_at timestamp with time zone
);


--
-- Name: admin_audit_log id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.admin_audit_log ALTER COLUMN id SET DEFAULT nextval('public.admin_audit_log_id_seq'::regclass);


--
-- Name: attempt_errors id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attempt_errors ALTER COLUMN id SET DEFAULT nextval('public.attempt_errors_id_seq'::regclass);


--
-- Name: chat_feedback id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chat_feedback ALTER COLUMN id SET DEFAULT nextval('public.chat_feedback_id_seq'::regclass);


--
-- Name: chat_messages id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chat_messages ALTER COLUMN id SET DEFAULT nextval('public.chat_messages_id_seq'::regclass);


--
-- Name: lesson_progress id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_progress ALTER COLUMN id SET DEFAULT nextval('public.lesson_progress_id_seq'::regclass);


--
-- Name: lesson_sources id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_sources ALTER COLUMN id SET DEFAULT nextval('public.lesson_sources_id_seq'::regclass);


--
-- Name: mastery_events id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mastery_events ALTER COLUMN id SET DEFAULT nextval('public.mastery_events_id_seq'::regclass);


--
-- Name: mastery_states id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mastery_states ALTER COLUMN id SET DEFAULT nextval('public.mastery_states_id_seq'::regclass);


--
-- Name: review_states id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.review_states ALTER COLUMN id SET DEFAULT nextval('public.review_states_id_seq'::regclass);


--
-- Name: skill_prerequisites id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.skill_prerequisites ALTER COLUMN id SET DEFAULT nextval('public.skill_prerequisites_id_seq'::regclass);


--
-- Data for Name: admin_audit_log; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.admin_audit_log (id, actor_id, action, target_type, target_id, detail, created_at) FROM stdin;
\.


--
-- Data for Name: ai_lesson_drafts; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.ai_lesson_drafts (id, document_id, created_by, status, page_from, page_to, content, engine_report, model, tokens_in, tokens_out, published_lesson_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: ai_summary_jobs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.ai_summary_jobs (id, document_id, created_by, status, pause_reason, parts, skipped_pages, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: alembic_version; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.alembic_version (version_num) FROM stdin;
c3d4e5f6a7b9
\.


--
-- Data for Name: app_settings; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.app_settings (key, value, updated_by, updated_at) FROM stdin;
\.


--
-- Data for Name: attempt_errors; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.attempt_errors (id, attempt_id, code, detail) FROM stdin;
1	6de5dae2-fdf2-49bb-8f71-4c73758d3ef5	INCORRECT_ANSWER	{}
2	b48f5d75-f5a9-48d4-99f9-38e09b361931	INCORRECT_ANSWER	{}
\.


--
-- Data for Name: attempts; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.attempts (id, user_id, exercise_version_id, answer, correct, score, primary_error, feedback, created_at, is_test) FROM stdin;
3a7fd18e-a135-4496-998c-b0d8f966b3a2	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-Q01-v4	"M3"	t	1	\N	Chính xác.	2026-11-30 05:25:07.84493+00	f
4cafbed9-3e21-4093-9074-f87364c09e48	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-Q02-v4	"G B D"	t	1	\N	Chính xác!	2026-11-30 05:25:07.88066+00	f
b4a23d63-0068-427e-8489-b6c740f86d7c	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-Q03-v5	"1-b3-5"	t	1	\N	Chính xác.	2026-11-30 05:25:07.899674+00	f
676f71df-0d0b-4cf8-a261-f5a21b1b74b9	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-Q04-v4	"D F A"	t	1	\N	Chính xác!	2026-11-30 05:25:07.916962+00	f
a060c48c-2cb3-4d5d-ae30-4cdd4e1a2443	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-Q05-v6	"Kh\\u00f4ng, t\\u00ean \\u0111\\u00fang c\\u00f2n ph\\u1ee5 thu\\u1ed9c s\\u1ed1 qu\\u00e3ng v\\u00e0 ng\\u1eef c\\u1ea3nh"	t	1	\N	Chính xác.	2026-11-30 05:25:07.937733+00	f
e9b2fe8b-d0b8-4d53-9ac2-cea9e6a675ef	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-Q06-v4	"B D F"	t	1	\N	Chính xác!	2026-11-30 05:25:07.965564+00	f
9a8f5d5b-e4cf-4b71-af5e-058ccb094291	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-Q07-v4	"F#"	t	1	\N	Chính xác.	2026-11-30 05:25:07.98397+00	f
d552d3b2-5b9a-4543-91c6-6fdd4e468efe	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-Q08-v4	"C"	t	1	\N	Chính xác.	2026-11-30 05:25:08.010203+00	f
47467225-5218-4033-94db-6c17e7a8933b	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-Q09-v4	"P5"	t	1	\N	Chính xác.	2026-11-30 05:25:08.029426+00	f
75cb52c7-a12f-4864-ac4a-025d34926942	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-Q10-v4	"m3"	t	1	\N	Chính xác.	2026-11-30 05:25:08.046268+00	f
41632b1d-0271-4c83-9c74-814e052133ba	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-Q11-v4	"1-3-5"	t	1	\N	Chính xác.	2026-11-30 05:25:08.063561+00	f
c9d2de8a-4637-4a81-8208-777c3e7dc653	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-Q12-v4	"1-b3-b5"	t	1	\N	Chính xác.	2026-11-30 05:25:08.081244+00	f
7dea18dc-e94f-474f-9557-3f5875089b51	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-Q01-v1	"G A B C D E F#"	t	1	\N	Chính xác!	2026-11-30 05:25:08.1845+00	f
b1f2fd3e-044a-4fce-bcf3-cb50ba557a8b	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-Q02-v1	"C E G B"	t	1	\N	Chính xác!	2026-11-30 05:25:08.200597+00	f
7e24d0b5-5ebc-4b50-8b14-6b7db1e77949	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-Q03-v1	"ii7"	t	1	\N	Chính xác!	2026-11-30 05:25:08.221782+00	f
67f8d2e6-d3b4-47e9-b7af-501b6d1e4210	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-Q04-v1	"G7"	t	1	\N	Chính xác.	2026-11-30 05:25:08.259424+00	f
dda48202-b16b-4259-ab55-cf785a5f4067	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-Q05-v1	"Bm7b5"	t	1	\N	Chính xác.	2026-11-30 05:25:08.275789+00	f
ed0e7d8e-018b-439e-b258-cc866ca20d1b	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-Q06-v1	"G B D F"	t	1	\N	Chính xác!	2026-11-30 05:25:08.300272+00	f
e00eb05e-a395-4d88-8b73-3e282ef5515a	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-Q07-v1	"D7"	t	1	\N	Chính xác.	2026-11-30 05:25:08.317651+00	f
72c0cc09-bd5b-49a7-a932-cfab93a86a52	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-Q08-v1	"F A C E"	t	1	\N	Chính xác!	2026-11-30 05:25:08.343026+00	f
3d4df029-f2fe-4218-a554-9f716c0ac5e4	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-Q09-v1	"V7"	t	1	\N	Chính xác!	2026-11-30 05:25:08.359803+00	f
c0738d29-189b-4e46-8bd7-b0512d0d682f	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-Q10-v1	"vi7"	t	1	\N	Chính xác!	2026-11-30 05:25:08.376593+00	f
2891ac31-ba91-40b5-aa5b-8b2fb9747ec5	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-Q11-v1	"F G A Bb C D E"	t	1	\N	Chính xác!	2026-11-30 05:25:08.393146+00	f
121bf08a-d181-4332-b923-4fb7ce31733e	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-Q12-v1	"D E F# G A B C#"	t	1	\N	Chính xác!	2026-11-30 05:25:08.411188+00	f
4d2dabd6-b741-46a1-af2b-19b462601f59	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-Q01-v4	"M3"	t	1	\N	Chính xác.	2026-11-30 05:25:23.48212+00	f
318066b0-c7f0-45fa-aff1-93e92de96593	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-Q02-v4	"G B D"	t	1	\N	Chính xác!	2026-11-30 05:25:23.499186+00	f
30039d32-954a-4a28-bc5a-0f856d99db95	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-Q03-v5	"1-b3-5"	t	1	\N	Chính xác.	2026-11-30 05:25:23.513945+00	f
a7492cbf-dd90-46aa-8a57-c267cca4ec2f	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-Q04-v4	"D F A"	t	1	\N	Chính xác!	2026-11-30 05:25:23.529094+00	f
6de5dae2-fdf2-49bb-8f71-4c73758d3ef5	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-Q05-v6	"C\\u00f3, c\\u00f9ng m\\u1ed9t ph\\u00edm th\\u00ec lu\\u00f4n c\\u00f3 c\\u00f9ng m\\u1ed9t t\\u00ean"	f	0	INCORRECT_ANSWER	Hãy nhớ lại khái niệm rồi thử lại.	2026-11-30 05:25:23.546501+00	f
654b0b99-45cd-4615-953a-45ba3ea3c1d6	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-Q05-v6	"Kh\\u00f4ng, t\\u00ean \\u0111\\u00fang c\\u00f2n ph\\u1ee5 thu\\u1ed9c s\\u1ed1 qu\\u00e3ng v\\u00e0 ng\\u1eef c\\u1ea3nh"	t	1	\N	Chính xác.	2026-11-30 05:25:23.56554+00	f
adc5f813-0dcd-44d5-9820-134d4daa1d69	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-Q06-v4	"B D F"	t	1	\N	Chính xác!	2026-11-30 05:25:23.581735+00	f
bc8929f7-1536-4055-88e3-d878c46352c4	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-Q07-v4	"F#"	t	1	\N	Chính xác.	2026-11-30 05:25:23.599082+00	f
ba99e28d-82af-495f-8164-37830d368cc0	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-Q08-v4	"C"	t	1	\N	Chính xác.	2026-11-30 05:25:23.616633+00	f
b48f5d75-f5a9-48d4-99f9-38e09b361931	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-Q09-v4	"P4"	f	0	INCORRECT_ANSWER	Hãy nhớ lại khái niệm rồi thử lại.	2026-11-30 05:25:23.63552+00	f
2a2a09c8-bdb4-4e8a-a802-ea0cc2ac8274	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-Q09-v4	"P5"	t	1	\N	Chính xác.	2026-11-30 05:25:23.652984+00	f
18639e68-1b45-466e-abe6-7ba38ee47d43	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-Q10-v4	"m3"	t	1	\N	Chính xác.	2026-11-30 05:25:23.667707+00	f
8a714840-9753-483d-877e-1e59203f6f0c	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-Q11-v4	"1-3-5"	t	1	\N	Chính xác.	2026-11-30 05:25:23.684183+00	f
6f0bfb1a-5908-4c1f-927f-5c3009b4deff	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-Q12-v4	"1-b3-b5"	t	1	\N	Chính xác.	2026-11-30 05:25:23.700915+00	f
d7e3a5fd-a5ad-43c5-8f20-32ac137addd4	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-Q01-v1	"G A B C D E F#"	t	1	\N	Chính xác!	2026-11-30 05:25:23.760043+00	f
84a1d467-6ead-488c-bdd8-05fba69eb5ca	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-Q02-v1	"C E G B"	t	1	\N	Chính xác!	2026-11-30 05:25:23.776645+00	f
407f04a8-fd7d-4bd9-9e9d-4ccd73ec4d87	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-Q03-v1	"ii7"	t	1	\N	Chính xác!	2026-11-30 05:25:23.79308+00	f
18dc6d5d-cdf2-4faf-9442-ab25c7cc557d	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-Q04-v1	"G7"	t	1	\N	Chính xác.	2026-11-30 05:25:23.810997+00	f
5628a790-3d64-4a39-a300-c7d739d7739b	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-Q05-v1	"Bm7b5"	t	1	\N	Chính xác.	2026-11-30 05:25:23.828182+00	f
d727c339-6d70-4df9-be25-f83a1a22d91a	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-Q06-v1	"G B D F"	t	1	\N	Chính xác!	2026-11-30 05:25:23.846361+00	f
5462af30-4243-41dc-bb50-b3d741f9803c	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-Q07-v1	"D7"	t	1	\N	Chính xác.	2026-11-30 05:25:23.865476+00	f
a58c1d4b-f7bd-45b4-a3f4-0d692b3b807e	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-Q08-v1	"F A C E"	t	1	\N	Chính xác!	2026-11-30 05:25:23.893289+00	f
49d4fe03-8754-4708-89e0-3d904fb268dc	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-Q09-v1	"V7"	t	1	\N	Chính xác!	2026-11-30 05:25:23.912194+00	f
ea4cf425-0279-458e-8971-fffe568ab410	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-Q10-v1	"vi7"	t	1	\N	Chính xác!	2026-11-30 05:25:23.92851+00	f
d6ac810a-dfe9-4a72-8d9f-59bf7f8ea956	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-Q11-v1	"F G A Bb C D E"	t	1	\N	Chính xác!	2026-11-30 05:25:23.945361+00	f
1347c563-9c79-4a62-a11d-9892c293caad	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-Q12-v1	"D E F# G A B C#"	t	1	\N	Chính xác!	2026-11-30 05:25:23.962398+00	f
\.


--
-- Data for Name: chat_feedback; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.chat_feedback (id, message_id, user_id, stars, comment) FROM stdin;
\.


--
-- Data for Name: chat_messages; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.chat_messages (id, session_id, role, content, intent, citations, engine_claims, tool_calls, hint_level, status, latency_ms, tokens_in, tokens_out, created_at) FROM stdin;
\.


--
-- Data for Name: chat_sessions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.chat_sessions (id, user_id, mode, summary, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: chord_events; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.chord_events (id, project_id, start_beat, duration_beats, symbol) FROM stdin;
\.


--
-- Data for Name: composition_projects; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.composition_projects (id, user_id, name, key, tempo_bpm, time_signature, bars, style, is_test, created_at, updated_at, deleted_at, seed, energy, mix, arrangement_version, form) FROM stdin;
\.


--
-- Data for Name: content_revisions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.content_revisions (id, lesson_id, kind, target, payload, status, note, created_by, created_at, published_by, published_at) FROM stdin;
\.


--
-- Data for Name: drum_events; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.drum_events (id, project_id, drum, start_beat, velocity) FROM stdin;
\.


--
-- Data for Name: email_verification_tokens; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.email_verification_tokens (id, user_id, token_hash, created_at, expires_at, used_at, requested_ip) FROM stdin;
\.


--
-- Data for Name: exercise_versions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.exercise_versions (id, exercise_id, version, answer_key, grader_config, explanation, created_at, provenance, kind, prompt, options, grading_strategy, status, published_at, content_hash, snapshot_origin) FROM stdin;
L01-Q01-v4	L01-Q01	4	{"expected": "M3"}	{"case_sensitive": true}	F–A dùng ba tên chữ F–G–A và cách nhau 4 nửa cung, nên là M3.	2026-11-30 05:24:19.907861+00	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Intervals", "note": "Interval size/quality and enharmonic interval spelling."}, {"source_id": "FANK_WIH", "locator": "Unit 1: Music Fundamentals \\u2014 scales, intervals, triads", "note": "Current official unit verified; exact current PDF page locators not locked."}]	mcq	Quãng từ F lên A là gì?	["m3", "M3", "P5", "d5"]	exact	published	2026-11-30 05:24:19.852062+00	dbb1ce07e75e33a3ff8528803315d55b9728626de8b81c21cf383730794fc63a	seed
L01-Q02-v4	L01-Q02	4	{"expected": ["G", "B", "D"]}	{"kind": "build_chord", "symbol": "G"}	G major = G–B–D: M3 + P5 tính từ G.	2026-11-30 05:24:19.907867+00	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Triads", "note": "Triad structure, qualities, spelling, and listening."}, {"source_id": "FANK_WIH", "locator": "Unit 1: Music Fundamentals \\u2014 scales, intervals, triads", "note": "Current official unit verified; exact current PDF page locators not locked."}]	build	Dựng hợp âm G major bằng tên nốt. Nhập ba nốt theo cùng một định dạng, ví dụ Nốt-Nốt-Nốt.	null	music_engine	published	2026-11-30 05:24:19.852062+00	2f69475d3d52b2cc2d256f6850cf8b702b4a030094b96ccdf0293514d01a1a3e	seed
L01-Q03-v5	L01-Q03	5	{"expected": "1-b3-5"}	{"normalize_dashes": true, "normalize_accidentals": true, "sequence": true}	Minor triad = 1–♭3–5 = m3 + P5 tính từ root.	2026-11-30 05:24:19.907868+00	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Triads", "note": "Triad structure, qualities, spelling, and listening."}]	active_recall	Không nhìn đáp án: công thức minor triad là gì? Nhập theo định dạng như 1-3-5 (dùng chữ b thay cho ♭).	null	exact	published	2026-11-30 05:24:19.852062+00	84be0704f0af699cba9f65fb621710f6506142024038143962ba24cab17adbdf	seed
L01-Q04-v4	L01-Q04	4	{"expected": ["D", "F", "A"]}	{"kind": "build_chord", "symbol": "Dm"}	D minor = D–F–A: m3 + P5 tính từ D.	2026-11-30 05:24:19.907869+00	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Triads", "note": "Triad structure, qualities, spelling, and listening."}, {"source_id": "TEREFENKO_WB", "locator": "Part I, Ch.1 Music Fundamentals, PDF pp. 13\\u201322", "note": "Written notation plus interval/triad ear-training sequence."}]	build	Dựng hợp âm D minor bằng tên nốt. Nhập ba nốt, có thể ngăn cách bằng dấu -, khoảng trắng hoặc dấu phẩy.	null	music_engine	published	2026-11-30 05:24:19.852062+00	ad98347e1c24db0b7263b090dee97bb6cc64172b3b63be2f9f040c1963163f2c	seed
L01-Q05-v6	L01-Q05	6	{"expected": "Kh\\u00f4ng, t\\u00ean \\u0111\\u00fang c\\u00f2n ph\\u1ee5 thu\\u1ed9c s\\u1ed1 qu\\u00e3ng v\\u00e0 ng\\u1eef c\\u1ea3nh"}	{}	Không. Hai tên có thể cùng cao độ nhưng spelling đúng còn phụ thuộc số quãng, khung chữ cái và ngữ cảnh.	2026-11-30 05:24:19.907869+00	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Intervals", "note": "Interval size/quality and enharmonic interval spelling."}, {"source_id": "FANK_WIH", "locator": "Unit 1: Music Fundamentals \\u2014 scales, intervals, triads", "note": "Current official unit verified; exact current PDF page locators not locked."}]	context	F# và Gb có thể là cùng một phím trên piano. Điều đó có nghĩa chúng luôn được viết cùng một tên trong mọi ngữ cảnh không? Chọn câu trả lời đúng nhất.	["C\\u00f3, c\\u00f9ng m\\u1ed9t ph\\u00edm th\\u00ec lu\\u00f4n c\\u00f3 c\\u00f9ng m\\u1ed9t t\\u00ean", "Kh\\u00f4ng, t\\u00ean \\u0111\\u00fang c\\u00f2n ph\\u1ee5 thu\\u1ed9c s\\u1ed1 qu\\u00e3ng v\\u00e0 ng\\u1eef c\\u1ea3nh", "Ch\\u1ec9 F# m\\u1edbi l\\u00e0 t\\u00ean \\u0111\\u00fang, Gb l\\u00e0 t\\u00ean sai", "Ch\\u1ec9 Gb m\\u1edbi l\\u00e0 t\\u00ean \\u0111\\u00fang, F# l\\u00e0 t\\u00ean sai"]	exact	published	2026-11-30 05:24:19.852062+00	7cba2bb485b7483f319b940cb022e5637b1cbd21d723dfcd675ec09bb028506f	seed
L01-Q06-v4	L01-Q06	4	{"expected": ["B", "D", "F"]}	{"kind": "build_chord", "symbol": "Bdim"}	B diminished = B–D–F: m3 + d5 tính từ B.	2026-11-30 05:24:19.90787+00	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Triads", "note": "Triad structure, qualities, spelling, and listening."}, {"source_id": "TEREFENKO_WB", "locator": "Part I, Ch.1 Music Fundamentals, PDF pp. 13\\u201322", "note": "Written notation plus interval/triad ear-training sequence."}]	build	Dựng hợp âm B diminished. Nhập ba nốt, có thể ngăn cách bằng dấu -, khoảng trắng hoặc dấu phẩy.	null	music_engine	published	2026-11-30 05:24:19.852062+00	7ce2089a6b4a18ba995fd183e5eea3647e707fc3dc0a22e78019b1e30b659aa9	seed
L01-Q07-v4	L01-Q07	4	{"expected": "F#"}	{"case_sensitive": true}	Quãng 3 từ D phải dùng chữ F (D–E–F). D–F chỉ có 3 nửa cung (m3), nên nâng thành F# để đủ 4 nửa cung. Gb cùng phím với F# nhưng là chữ G, tức quãng 4.	2026-11-30 05:24:19.90787+00	[{"source_id": "MT21C", "locator": "Ch.5 \\u00a75.1 Introduction to Intervals", "note": "S\\u1ed1 qu\\u00e3ng \\u0111\\u1ebfm theo ch\\u1eef c\\u00e1i; qu\\u00e3ng 3 l\\u00e0 M ho\\u1eb7c m, m nh\\u1ecf h\\u01a1n M m\\u1ed9t n\\u1eeda cung."}, {"source_id": "MT21C", "locator": "Ch.1 \\u00a71.5 Enharmonic Notes", "note": "C\\u00f9ng ph\\u00edm piano nh\\u01b0ng kh\\u00e1c t\\u00ean ch\\u1eef l\\u00e0 hai n\\u1ed1t vi\\u1ebft kh\\u00e1c nhau."}, {"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Intervals", "note": "Interval size/quality and enharmonic interval spelling."}]	mcq	Viết nốt cách D một quãng 3 trưởng (M3) đi lên. Chọn tên nốt đúng.	["F#", "Gb", "F", "G"]	exact	published	2026-11-30 05:24:19.852062+00	f3000c6f90c9a8949fc01dd3000cfb1e378df7d37d02df450bc94415189e6010	seed
L01-Q08-v4	L01-Q08	4	{"expected": "C"}	{"case_sensitive": true}	Quãng 3 từ A dùng chữ C (A–B–C). A–C có 3 nửa cung nên đã là m3. B# cùng phím với C nhưng là chữ B, tức quãng 2; C# tạo M3.	2026-11-30 05:24:19.907871+00	[{"source_id": "MT21C", "locator": "Ch.5 \\u00a75.1 Introduction to Intervals", "note": "S\\u1ed1 qu\\u00e3ng \\u0111\\u1ebfm theo ch\\u1eef c\\u00e1i; qu\\u00e3ng 3 l\\u00e0 M ho\\u1eb7c m, m nh\\u1ecf h\\u01a1n M m\\u1ed9t n\\u1eeda cung."}, {"source_id": "MT21C", "locator": "Ch.1 \\u00a71.5 Enharmonic Notes", "note": "C\\u00f9ng ph\\u00edm piano nh\\u01b0ng kh\\u00e1c t\\u00ean ch\\u1eef l\\u00e0 hai n\\u1ed1t vi\\u1ebft kh\\u00e1c nhau."}, {"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Intervals", "note": "Interval size/quality and enharmonic interval spelling."}]	mcq	Viết nốt cách A một quãng 3 thứ (m3) đi lên. Chọn tên nốt đúng.	["C#", "B#", "C", "B"]	exact	published	2026-11-30 05:24:19.852062+00	2b71ff9f32c4def915ef2aaa4fc855a26220d133a9b5172b44b848244462d62f	seed
L01-Q09-v4	L01-Q09	4	{"expected": "P5"}	{"case_sensitive": true}	C lên G đếm chữ cái C–D–E–F–G là quãng 5, đi 7 nửa cung nên là quãng 5 đúng (P5). P4 chỉ 5 nửa cung, M6 là 9 nửa cung, m3 là 3 nửa cung.	2026-11-30 05:24:19.907871+00	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Intervals", "note": "Interval size/quality and enharmonic interval spelling."}, {"source_id": "MT21C", "locator": "Ch.5 \\u00a75.1 Introduction to Intervals", "note": "S\\u1ed1 qu\\u00e3ng \\u0111\\u1ebfm theo ch\\u1eef c\\u00e1i; qu\\u00e3ng 3 l\\u00e0 M ho\\u1eb7c m, m nh\\u1ecf h\\u01a1n M m\\u1ed9t n\\u1eeda cung."}]	mcq	Quãng từ C lên G là gì?	["P4", "P5", "M6", "m3"]	exact	published	2026-11-30 05:24:19.852062+00	2d1933441855e5aa3210b0daf40d444c9c2d6c4735da2a64e84fcbaa55172776	seed
L01-Q10-v4	L01-Q10	4	{"expected": "m3"}	{"case_sensitive": true}	E lên G đếm chữ cái E–F–G là quãng 3, đi 3 nửa cung (E–F là 1, F–G là 2) nên là quãng 3 thứ (m3). Quãng 3 trưởng (M3) phải đi 4 nửa cung.	2026-11-30 05:24:19.907871+00	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Intervals", "note": "Interval size/quality and enharmonic interval spelling."}, {"source_id": "MT21C", "locator": "Ch.5 \\u00a75.1 Introduction to Intervals", "note": "S\\u1ed1 qu\\u00e3ng \\u0111\\u1ebfm theo ch\\u1eef c\\u00e1i; qu\\u00e3ng 3 l\\u00e0 M ho\\u1eb7c m, m nh\\u1ecf h\\u01a1n M m\\u1ed9t n\\u1eeda cung."}]	mcq	Quãng từ E lên G là gì?	["M3", "m3", "P4", "m2"]	exact	published	2026-11-30 05:24:19.852062+00	d3bfb8eea2c7a98d9bd91b152a435ac64f5ed713e3bf3950077a81af3977815c	seed
L01-Q11-v4	L01-Q11	4	{"expected": "1-3-5"}	{"normalize_dashes": true, "normalize_accidentals": true, "sequence": true}	Hợp âm ba trưởng gồm gốc (1), quãng 3 trưởng (3) và quãng 5 đúng (5): công thức 1–3–5. Hợp âm thứ hạ bậc 3 thành b3.	2026-11-30 05:24:19.907872+00	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Triads", "note": "Triad structure, qualities, spelling, and listening."}]	active_recall	Không nhìn đáp án: công thức major triad (hợp âm ba trưởng) là gì? Nhập theo định dạng như 1-3-5 (dùng chữ b thay cho dấu giáng nếu cần).	null	exact	published	2026-11-30 05:24:19.852062+00	156b993c4c9cd346874671e8e0d9b82fdfc74e890a7de7bf91e95d652b935b44	seed
L01-Q12-v4	L01-Q12	4	{"expected": "1-b3-b5"}	{"normalize_dashes": true, "normalize_accidentals": true, "sequence": true}	Hợp âm ba giảm gồm gốc (1), quãng 3 thứ (b3) và quãng 5 giảm (b5): công thức 1–b3–b5. Ví dụ Bdim là B–D–F.	2026-11-30 05:24:19.907872+00	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Triads", "note": "Triad structure, qualities, spelling, and listening."}]	active_recall	Không nhìn đáp án: công thức diminished triad (hợp âm ba giảm) là gì? Nhập theo định dạng như 1-3-5 (dùng chữ b thay cho dấu giáng).	null	exact	published	2026-11-30 05:24:19.852062+00	bc83bc74645c34c4efc8bf8957fbda5cee510bb42e3a74f8dd0229c6a3aa74de	seed
L02-Q01-v1	L02-Q01	1	{"expected": ["G", "A", "B", "C", "D", "E", "F#"]}	{"kind": "build_scale", "tonic": "G", "scale_type": "major"}	G major dùng F# và mỗi chữ cái xuất hiện một lần.	2026-11-30 05:24:19.939952+00	[{"source_id": "FANK_WIH", "locator": "Unit 1: Music Fundamentals \\u2014 scales, intervals, triads", "note": "Current official unit verified; exact current PDF page locators not locked."}]	build	Dựng âm giai G major theo thứ tự đi lên, không lặp lại chủ âm ở cuối.	null	music_engine	published	2026-11-30 05:24:19.852062+00	ed3446a5bc5d662bb93c038266471114665556645d0c574e747b944522f378dd	seed
L02-Q02-v1	L02-Q02	1	{"expected": ["C", "E", "G", "B"]}	{"kind": "build_chord", "symbol": "Cmaj7"}	Cmaj7 = C–E–G–B.	2026-11-30 05:24:19.939958+00	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Seventh Chords", "note": "Seventh-chord structure and diatonic qualities."}, {"source_id": "TEREFENKO_WB", "locator": "Part I, Chs.4\\u20135 Four-Part/Five-Part Chords, PDF pp. 29\\u201343", "note": "Four/five-part chord construction, voicing, and ear training."}]	build	Dựng Cmaj7 đầy đủ bằng tên nốt.	null	music_engine	published	2026-11-30 05:24:19.852062+00	ec62b031c83a59f185950ab916dca678dd011b8506dd4d3d2d6242cee8779024	seed
L02-Q03-v1	L02-Q03	1	{"expected": "ii7"}	{"kind": "roman_numeral", "key": "C", "chord": "Dm7"}	Dm7 là seventh chord trên bậc 2 của C major.	2026-11-30 05:24:19.939959+00	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Roman Numerals", "note": "Relative labeling of diatonic harmony."}, {"source_id": "FANK_WIH", "locator": "Unit 2: Diatonic Harmony \\u2014 Roman-numeral analysis, dominant seventh, diatonic seventh chords, smooth voice leading", "note": "Supporting cross-check; exact current PDF pages pending local PDF access."}]	active_recall	Trong C major, Dm7 mang Roman numeral nào?	null	music_engine	published	2026-11-30 05:24:19.852062+00	87b4a88bedc62a5543726acd24bf96fb45d9dc1d42232ec9e9178302c160472d	seed
L02-Q04-v1	L02-Q04	1	{"expected": "G7"}	{}	Bậc V của major key tạo dominant seventh.	2026-11-30 05:24:19.939959+00	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Seventh Chords", "note": "Seventh-chord structure and diatonic qualities."}, {"source_id": "FANK_WIH", "locator": "Unit 2: Diatonic Harmony \\u2014 Roman-numeral analysis, dominant seventh, diatonic seventh chords, smooth voice leading", "note": "Supporting cross-check; exact current PDF pages pending local PDF access."}]	mcq	Trong C major, hợp âm bảy trên bậc V là gì?	["Gmaj7", "G7", "Gm7", "Gdim7"]	exact	published	2026-11-30 05:24:19.852062+00	250631dac201974844c03a1fcff79600613fe6b224ad5456e2b8caceef68f263	seed
L02-Q05-v1	L02-Q05	1	{"expected": "Bm7b5"}	{}	Bậc vii trong major key tạo half-diminished seventh chord.	2026-11-30 05:24:19.93996+00	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Seventh Chords", "note": "Seventh-chord structure and diatonic qualities."}]	mcq	Trong C major, hợp âm bảy trên bậc vii là gì?	["Bmaj7", "Bm7", "Bm7b5", "Bdim7"]	exact	published	2026-11-30 05:24:19.852062+00	823b2f4a58d92e75c539cd37311b75431b5a265840d42b8a75bd19342d2a195d	seed
L02-Q06-v1	L02-Q06	1	{"expected": ["G", "B", "D", "F"]}	{"kind": "build_chord", "symbol": "G7"}	G7 = G–B–D–F.	2026-11-30 05:24:19.93996+00	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Seventh Chords", "note": "Seventh-chord structure and diatonic qualities."}, {"source_id": "TEREFENKO_WB", "locator": "Part I, Chs.4\\u20135 Four-Part/Five-Part Chords, PDF pp. 29\\u201343", "note": "Four/five-part chord construction, voicing, and ear training."}]	build	Dựng G7 đầy đủ bằng tên nốt.	null	music_engine	published	2026-11-30 05:24:19.852062+00	6fc7132956ec2ac67ca4793ec99127b7b83a044b5c890b0cd3eecc655a8112fd	seed
L02-Q07-v1	L02-Q07	1	{"expected": "D7"}	{"case_sensitive": true}	Bậc V của G trưởng là D. Chồng quãng 3 bằng nốt của G trưởng được D–F#–A–C: triad trưởng + quãng 7 thứ, ký hiệu D7.	2026-11-30 05:24:19.93996+00	[{"source_id": "MT21C", "locator": "Ch.8 \\u00a78.1 Introduction to Seventh Chords", "note": "N\\u0103m lo\\u1ea1i h\\u1ee3p \\u00e2m b\\u1ea3y, g\\u1ed3m major seventh v\\u00e0 major-minor (dominant) seventh."}, {"source_id": "MT21C", "locator": "Ch.8 \\u00a78.3 Roman Numerals of Diatonic Seventh Chords", "note": "Hoa = triad tr\\u01b0\\u1edfng, th\\u01b0\\u1eddng = triad th\\u1ee9, \\"7\\" = qu\\u00e3ng 7 th\\u1ee9; s\\u00e1ch vi\\u1ebft V\\u2077, vi\\u2077, IM\\u2077."}, {"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Seventh Chords", "note": "Seventh-chord structure and diatonic qualities."}]	mcq	Trong giọng G trưởng (G major), hợp âm bảy dựng trên bậc V là hợp âm nào?	["Dmaj7", "D7", "Dm7", "Ddim7"]	exact	published	2026-11-30 05:24:19.852062+00	ec26621de25e601bae0eb7dbe0d0af055028de851325095398f64850246f58c7	seed
L02-Q08-v1	L02-Q08	1	{"expected": ["F", "A", "C", "E"]}	{"kind": "build_chord", "symbol": "Fmaj7"}	Fmaj7 = F–A–C–E: triad F trưởng thêm quãng 7 trưởng F–E.	2026-11-30 05:24:19.939961+00	[{"source_id": "MT21C", "locator": "Ch.8 \\u00a78.1 Introduction to Seventh Chords", "note": "N\\u0103m lo\\u1ea1i h\\u1ee3p \\u00e2m b\\u1ea3y, g\\u1ed3m major seventh v\\u00e0 major-minor (dominant) seventh."}, {"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Seventh Chords", "note": "Seventh-chord structure and diatonic qualities."}]	build	Dựng hợp âm Fmaj7 bằng tên nốt (đủ 4 nốt).	null	music_engine	published	2026-11-30 05:24:19.852062+00	dfe30d7bfe9d57709683074d900c1c1a2e85182274db74b7cb69ca96c7c3eed0	seed
L02-Q09-v1	L02-Q09	1	{"expected": "V7"}	{"kind": "roman_numeral", "key": "G", "chord": "D7"}	D là bậc 5 của G trưởng. Triad trưởng nên viết chữ hoa V, thêm 7 cho quãng 7 thứ: V7.	2026-11-30 05:24:19.939961+00	[{"source_id": "MT21C", "locator": "Ch.8 \\u00a78.3 Roman Numerals of Diatonic Seventh Chords", "note": "Hoa = triad tr\\u01b0\\u1edfng, th\\u01b0\\u1eddng = triad th\\u1ee9, \\"7\\" = qu\\u00e3ng 7 th\\u1ee9; s\\u00e1ch vi\\u1ebft V\\u2077, vi\\u2077, IM\\u2077."}, {"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Roman Numerals", "note": "Relative labeling of diatonic harmony."}]	active_recall	Trong giọng G trưởng, hợp âm D7 mang số La Mã nào? Viết như bài học, ví dụ ii7.	null	music_engine	published	2026-11-30 05:24:19.852062+00	8b603c88e321b81a9570450b4dc71137783914f81e49d5ffadaaabbf193125dd	seed
L02-Q10-v1	L02-Q10	1	{"expected": "vi7"}	{"kind": "roman_numeral", "key": "C", "chord": "Am7"}	A là bậc 6 của C trưởng. Triad thứ nên viết chữ thường vi, thêm 7 cho quãng 7 thứ: vi7.	2026-11-30 05:24:19.939961+00	[{"source_id": "MT21C", "locator": "Ch.8 \\u00a78.3 Roman Numerals of Diatonic Seventh Chords", "note": "Hoa = triad tr\\u01b0\\u1edfng, th\\u01b0\\u1eddng = triad th\\u1ee9, \\"7\\" = qu\\u00e3ng 7 th\\u1ee9; s\\u00e1ch vi\\u1ebft V\\u2077, vi\\u2077, IM\\u2077."}, {"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Roman Numerals", "note": "Relative labeling of diatonic harmony."}]	active_recall	Trong giọng C trưởng, hợp âm Am7 mang số La Mã nào? Viết như bài học, ví dụ ii7.	null	music_engine	published	2026-11-30 05:24:19.852062+00	e7d1385ba01cb126862dafc027a94f6f3a16c00a7a57a087cb83d91adca33528	seed
L02-Q11-v1	L02-Q11	1	{"expected": ["F", "G", "A", "Bb", "C", "D", "E"]}	{"kind": "build_scale", "tonic": "F", "scale_type": "major"}	Áp dụng mẫu 2–2–1–2–2–2–1 nửa cung từ F: F–G–A–Bb–C–D–E. Nốt thứ tư phải là Bb (không phải A#) để giữ mỗi chữ cái xuất hiện một lần.	2026-11-30 05:24:19.939962+00	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Seventh Chords", "note": "Seventh-chord structure and diatonic qualities."}, {"source_id": "FANK_WIH", "locator": "Unit 1: Music Fundamentals \\u2014 scales, intervals, triads", "note": "Current official unit verified; exact current PDF page locators not locked."}]	build	Dựng âm giai F major theo thứ tự đi lên, không lặp lại chủ âm ở cuối.	null	music_engine	published	2026-11-30 05:24:19.852062+00	843528db56a7f7cdf410ea983c748e5c840ce99a39f3d9092c2b4f51b11ebef2	seed
L02-Q12-v1	L02-Q12	1	{"expected": ["D", "E", "F#", "G", "A", "B", "C#"]}	{"kind": "build_scale", "tonic": "D", "scale_type": "major"}	Áp dụng mẫu 2–2–1–2–2–2–1 nửa cung từ D: D–E–F#–G–A–B–C#. Bậc 3 và bậc 7 phải nâng thành F# và C#.	2026-11-30 05:24:19.939962+00	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Seventh Chords", "note": "Seventh-chord structure and diatonic qualities."}, {"source_id": "FANK_WIH", "locator": "Unit 1: Music Fundamentals \\u2014 scales, intervals, triads", "note": "Current official unit verified; exact current PDF page locators not locked."}]	build	Dựng âm giai D major theo thứ tự đi lên, không lặp lại chủ âm ở cuối.	null	music_engine	published	2026-11-30 05:24:19.852062+00	833ab4929b123a76c8bafb348630129c7f802601536b18e2465c9b4c5e97fccb	seed
L03-Q01-v1	L03-Q01	1	{"expected": "Tonic"}	{}	I/Imaj7 là điểm quy chiếu tonic trong ngữ cảnh lesson này.	2026-11-30 05:24:19.968917+00	[{"source_id": "OMT_V2", "locator": "Introduction to Harmony, Cadences, and Phrase Endings", "note": "Tonic\\u2013predominant\\u2013dominant phrase model."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.1, printed pp. 21\\u201337", "note": "Tonic/subdominant/dominant grouping and ii\\u2013V\\u2013I context."}]	mcq	Trong C major, Cmaj7 ở vị trí ổn định cuối phrase thuộc chức năng nào?	["Tonic", "Predominant", "Dominant", "Applied dominant"]	exact	published	2026-11-30 05:24:19.852062+00	fb8b587b2e886d84387790801542b7e0fd0264319b1dc91244608089f308809a	seed
L03-Q02-v1	L03-Q02	1	{"expected": "Predominant"}	{}	ii7 thường chuẩn bị dominant.	2026-11-30 05:24:19.968923+00	[{"source_id": "OMT_V2", "locator": "Introduction to Harmony, Cadences, and Phrase Endings", "note": "Tonic\\u2013predominant\\u2013dominant phrase model."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.1, printed pp. 21\\u201337", "note": "Tonic/subdominant/dominant grouping and ii\\u2013V\\u2013I context."}]	mcq	Trong Dm7 → G7 → Cmaj7 ở C major, Dm7 thường giữ vai trò nào?	["Tonic", "Predominant", "Dominant", "Modulation"]	exact	published	2026-11-30 05:24:19.852062+00	238cb07a0ebe8b02678b8a12d257cad972f2a5503243936815853f943bb1659c	seed
L03-Q03-v1	L03-Q03	1	{"expected": "Dominant"}	{}	V7 tạo dominant function và hướng về tonic.	2026-11-30 05:24:19.968924+00	[{"source_id": "OMT_V2", "locator": "Introduction to Harmony, Cadences, and Phrase Endings", "note": "Tonic\\u2013predominant\\u2013dominant phrase model."}, {"source_id": "TEREFENKO_WB", "locator": "Part I, Ch.3 Harmonic Function, PDF pp. 25\\u201328", "note": "Written analysis, keyboard realization, and harmonic-function ear training."}]	mcq	Trong Dm7 → G7 → Cmaj7, G7 giữ chức năng nào?	["Tonic", "Predominant", "Dominant", "Modal"]	exact	published	2026-11-30 05:24:19.852062+00	aeb6cf46b069b59a1fbfb65ac8c8e0cdffc7026bab1baebcb1a2f38f35bfaf56	seed
L03-Q04-v2	L03-Q04	2	{"accepted": ["t-pd-d-t", "tonic-predominant-dominant-tonic", "t-subdominant-dominant-t", "tonic-subdominant-dominant-tonic", "t-sd-d-t"]}	{"mode": "equals_any", "normalize_dashes": true, "sequence": true}	Flow mục tiêu là T → PD/SD → D → T.	2026-11-30 05:24:19.968924+00	[{"source_id": "OMT_V2", "locator": "Introduction to Harmony, Cadences, and Phrase Endings", "note": "Tonic\\u2013predominant\\u2013dominant phrase model."}, {"source_id": "TEREFENKO_WB", "locator": "Part I, Ch.3 Harmonic Function, PDF pp. 25\\u201328", "note": "Written analysis, keyboard realization, and harmonic-function ear training."}]	active_recall	Viết thứ tự chức năng cơ bản của progression Cmaj7 → Dm7 → G7 → Cmaj7.	null	rubric	published	2026-11-30 05:24:19.852062+00	6a104ad8b9e3655b8285079c6af46defb54e07326785f68c701b47a36a36aaa8	seed
L03-Q05-v2	L03-Q05	2	{"expected": "V\\u00ec ch\\u1ee9c n\\u0103ng ph\\u1ee5 thu\\u1ed9c v\\u00e0o gi\\u1ecdng v\\u00e0 c\\u00e1c h\\u1ee3p \\u00e2m \\u0111\\u1ee9ng tr\\u01b0\\u1edbc, \\u0111\\u1ee9ng sau"}	{}	Harmonic function là quan hệ hành vi trong ngữ cảnh: cùng là G7 nhưng trong giọng C nó là Dominant, trong giọng F nó lại dẫn về C (dominant phụ).	2026-11-30 05:24:19.968925+00	[{"source_id": "OMT_V2", "locator": "Introduction to Harmony, Cadences, and Phrase Endings", "note": "Tonic\\u2013predominant\\u2013dominant phrase model."}, {"source_id": "TEREFENKO_WB", "locator": "Part I, Ch.3 Harmonic Function, PDF pp. 25\\u201328", "note": "Written analysis, keyboard realization, and harmonic-function ear training."}]	context	Vì sao không nên gán chức năng chỉ từ tên hợp âm mà bỏ qua progression xung quanh?	["V\\u00ec ch\\u1ee9c n\\u0103ng ph\\u1ee5 thu\\u1ed9c v\\u00e0o gi\\u1ecdng v\\u00e0 c\\u00e1c h\\u1ee3p \\u00e2m \\u0111\\u1ee9ng tr\\u01b0\\u1edbc, \\u0111\\u1ee9ng sau", "V\\u00ec t\\u00ean h\\u1ee3p \\u00e2m th\\u01b0\\u1eddng b\\u1ecb vi\\u1ebft sai", "V\\u00ec ch\\u1ec9 h\\u1ee3p \\u00e2m b\\u1ea3y m\\u1edbi c\\u00f3 ch\\u1ee9c n\\u0103ng", "V\\u00ec ch\\u1ee9c n\\u0103ng ch\\u1ec9 do n\\u1ed1t cao nh\\u1ea5t quy\\u1ebft \\u0111\\u1ecbnh"]	exact	published	2026-11-30 05:24:19.852062+00	245c0650818a73c348451f670c9ea95a7447feef24f61c20d03bbba3a6cbf39d	seed
L03-Q06-v1	L03-Q06	1	{"expected": "Cmaj7-Dm7-G7-Cmaj7"}	{"normalize_dashes": true}	Cmaj7–Dm7–G7–Cmaj7 thể hiện rõ tonic → predominant → dominant → tonic.	2026-11-30 05:24:19.968925+00	[{"source_id": "OMT_V2", "locator": "Introduction to Harmony, Cadences, and Phrase Endings", "note": "Tonic\\u2013predominant\\u2013dominant phrase model."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.1, printed pp. 21\\u201337", "note": "Tonic/subdominant/dominant grouping and ii\\u2013V\\u2013I context."}]	applied	Chọn progression thể hiện rõ T → PD → D → T trong C major.	["Cmaj7-Dm7-G7-Cmaj7", "Cmaj7-Am7-Em7-Dm7", "G7-Dm7-Cmaj7-Fmaj7", "Cmaj7-G7-Dm7-Cmaj7"]	exact	published	2026-11-30 05:24:19.852062+00	498a8885ee305c97f73f4bd665fcf73a9533002b43a5303d3dba51682d8c5736	seed
L03-Q07-v1	L03-Q07	1	{"expected": "Gmaj7"}	{"case_sensitive": true}	Tonic là hợp âm dựng trên chủ âm của giọng: trong G major là Gmaj7. D7 là Dominant, Am7 và Cmaj7 là Predominant.	2026-11-30 05:24:19.968926+00	[{"source_id": "OMT_V2", "locator": "Introduction to Harmony, Cadences, and Phrase Endings", "note": "Tonic\\u2013predominant\\u2013dominant phrase model."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.1, printed pp. 21\\u201337", "note": "Tonic/subdominant/dominant grouping and ii\\u2013V\\u2013I context."}]	mcq	Trong G major, hợp âm nào là hợp âm Tonic (chủ), nơi nhạc nghe như đã về đích?	["Gmaj7", "D7", "Am7", "Cmaj7"]	exact	published	2026-11-30 05:24:19.852062+00	af7156c55f358d7269394b41204b5d0ffcec27324ff40c452c472640e08ad7b6	seed
L03-Q08-v1	L03-Q08	1	{"expected": "Cmaj7"}	{"case_sensitive": true}	Cuối câu nhạc thường dùng hợp âm Tonic, trong C major là Cmaj7. G7 là Dominant (căng, muốn giải quyết), Dm7 và Fmaj7 là Predominant (chuẩn bị cho Dominant).	2026-11-30 05:24:19.968926+00	[{"source_id": "OMT_V2", "locator": "Introduction to Harmony, Cadences, and Phrase Endings", "note": "Tonic\\u2013predominant\\u2013dominant phrase model."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.1, printed pp. 21\\u201337", "note": "Tonic/subdominant/dominant grouping and ii\\u2013V\\u2013I context."}]	mcq	Trong C major, hợp âm nào thường đặt ở cuối câu nhạc để tạo cảm giác về đích?	["Cmaj7", "G7", "Dm7", "Fmaj7"]	exact	published	2026-11-30 05:24:19.852062+00	41e402975c27e8bdce0acf7cb59dd318bd11ac181808d4f635dc7bb74c60edb8	seed
L03-Q09-v1	L03-Q09	1	{"expected": "Fmaj7"}	{"case_sensitive": true}	Fmaj7 (bậc IV) là hợp âm Subdominant, thuộc nhóm Predominant. Cmaj7 là Tonic, G7 và Bm7b5 thuộc nhóm Dominant.	2026-11-30 05:24:19.968927+00	[{"source_id": "OMT_V2", "locator": "Introduction to Harmony, Cadences, and Phrase Endings", "note": "Tonic\\u2013predominant\\u2013dominant phrase model."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.1, printed pp. 21\\u201337", "note": "Tonic/subdominant/dominant grouping and ii\\u2013V\\u2013I context."}]	mcq	Trong C major, hợp âm nào thường giữ chức năng Predominant (chuẩn bị cho Dominant)?	["Fmaj7", "Cmaj7", "G7", "Bm7b5"]	exact	published	2026-11-30 05:24:19.852062+00	b667a809c5bc619f8e6bdc7a64ea87febb151afc936de5726443eb3bf350b7be	seed
L03-Q10-v1	L03-Q10	1	{"expected": "Predominant"}	{}	Am7 là hợp âm bậc ii của G major (như Dm7 trong C major), đứng trước D7 để chuẩn bị Dominant nên giữ vai trò Predominant.	2026-11-30 05:24:19.968927+00	[{"source_id": "OMT_V2", "locator": "Introduction to Harmony, Cadences, and Phrase Endings", "note": "Tonic\\u2013predominant\\u2013dominant phrase model."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.1, printed pp. 21\\u201337", "note": "Tonic/subdominant/dominant grouping and ii\\u2013V\\u2013I context."}]	mcq	Trong Am7 → D7 → Gmaj7 ở G major, Am7 thường giữ vai trò nào?	["Tonic", "Predominant", "Dominant", "Applied dominant"]	exact	published	2026-11-30 05:24:19.852062+00	58e05e782680dbfe645f240f3e47ca288ca5675f0e0ded0f87a46a7854336dc2	seed
L03-Q11-v1	L03-Q11	1	{"expected": "Dominant"}	{}	C7 là hợp âm bảy dựng trên bậc V của F major (F–G–A–Bb–C), nên là Dominant: căng và muốn giải về Tonic F.	2026-11-30 05:24:19.968927+00	[{"source_id": "OMT_V2", "locator": "Introduction to Harmony, Cadences, and Phrase Endings", "note": "Tonic\\u2013predominant\\u2013dominant phrase model."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.1, printed pp. 21\\u201337", "note": "Tonic/subdominant/dominant grouping and ii\\u2013V\\u2013I context."}]	mcq	Trong F major, hợp âm C7 giữ chức năng nào?	["Tonic", "Predominant", "Dominant", "Applied dominant"]	exact	published	2026-11-30 05:24:19.852062+00	3876e90eff38c5e666ef8ec82b39bcbc77014c7ebae18810bebb04fe957b1dbb	seed
L03-Q12-v1	L03-Q12	1	{"expected": "D7"}	{"case_sensitive": true}	Dominant dựng trên bậc V của giọng; trong G major bậc V là D nên hợp âm bảy là D7 (D–F#–A–C).	2026-11-30 05:24:19.968928+00	[{"source_id": "OMT_V2", "locator": "Introduction to Harmony, Cadences, and Phrase Endings", "note": "Tonic\\u2013predominant\\u2013dominant phrase model."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.1, printed pp. 21\\u201337", "note": "Tonic/subdominant/dominant grouping and ii\\u2013V\\u2013I context."}]	mcq	Trong G major, hợp âm nào giữ chức năng Dominant?	["D7", "Gmaj7", "Am7", "Cmaj7"]	exact	published	2026-11-30 05:24:19.852062+00	1da80bbede141c1364021a98100f287ce9ef8aaeeca2d5849cd2f331b0bc0102	seed
L04-Q01-v1	L04-Q01	1	{"expected": "Dm7-G7-Cmaj7"}	{"normalize_dashes": true}	ii7–V7–Imaj7 trong C = Dm7–G7–Cmaj7.	2026-11-30 05:24:19.992813+00	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 ii\\u2013V\\u2013I", "note": "ii\\u2013V\\u2013I schema and applied ii\\u2013V usage."}, {"source_id": "TEREFENKO_WB", "locator": "Part I, Ch.6 The II\\u2013V\\u2013I Progression, PDF pp. 44\\u201346", "note": "Guide tones, drop-2 voicings, and functional analysis."}]	mcq	ii–V–I trong C major là progression nào?	["Dm7-G7-Cmaj7", "Am7-Dm7-G7", "Cmaj7-Fmaj7-G7", "Em7-Am7-Dm7"]	exact	published	2026-11-30 05:24:19.852062+00	a27b84c200b021e3a08d230544d49c4151b210e30f0f7a62691d4268e1a4d17c	seed
L04-Q02-v2	L04-Q02	2	{"expected": "Gm7-C7-Fmaj7"}	{"normalize_dashes": true, "sequence": true}	Trong F major: ii=Gm7, V=C7, I=Fmaj7.	2026-11-30 05:24:19.992819+00	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 ii\\u2013V\\u2013I", "note": "ii\\u2013V\\u2013I schema and applied ii\\u2013V usage."}, {"source_id": "TEREFENKO_WB", "locator": "Part I, Ch.6 The II\\u2013V\\u2013I Progression, PDF pp. 44\\u201346", "note": "Guide tones, drop-2 voicings, and functional analysis."}]	active_recall	Viết ii–V–I trong F major bằng chord symbols.	null	exact	published	2026-11-30 05:24:19.852062+00	3b69a706f2fd35e068104443123191a3dfbeb062bb460a043c1c4b750cdc2ce8	seed
L04-Q03-v2	L04-Q03	2	{"expected": ["G", "B", "D", "F"]}	{"kind": "build_chord", "symbol": "G7", "allowed_input_methods": ["text", "piano"]}	G7 = G–B–D–F; guide tones là B và F.	2026-11-30 05:24:19.992819+00	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Seventh Chords", "note": "Seventh-chord structure and diatonic qualities."}, {"source_id": "TEREFENKO_WB", "locator": "Part I, Ch.6 The II\\u2013V\\u2013I Progression, PDF pp. 44\\u201346", "note": "Guide tones, drop-2 voicings, and functional analysis."}]	build	Dựng G7 đầy đủ; đây là bài chord inventory, chưa phải voicing.	null	music_engine	published	2026-11-30 05:24:19.852062+00	2914e4d40ffa1862a92c007f9f8345582150a39d278c0ba2bbde54455d6700bb	seed
L08-Q03-v1	L08-Q03	1	{"accepted": ["g b f", "g,b,f", "g-b-f"]}	{"mode": "equals_any", "normalize_dashes": true}	Trong rubric này: G–B–F; đây không phải full chord inventory.	2026-11-30 05:24:20.079497+00	[{"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.11, printed pp. 279\\u2013307", "note": "Three-note voicings, guide tones, root-motion voice leading, and advanced voicing families."}]	build	Nêu shell root–3rd–7th cho G7 bằng ba tên nốt.	null	rubric	published	2026-11-30 05:24:19.852062+00	b8bf6382bcb9c3b56d9d620c625ff94766b8fbb21369ef8ea6079838e35dabc0	seed
L04-Q04-v2	L04-Q04	2	{"accepted": ["b f"]}	{"mode": "equals_any", "unordered": true}	3rd = B và ♭7 = F.	2026-11-30 05:24:19.99282+00	[{"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.11, printed pp. 279\\u2013307", "note": "Three-note voicings, guide tones, root-motion voice leading, and advanced voicing families."}, {"source_id": "OMT_V2", "locator": "Jazz \\u2192 Jazz Voicings", "note": "Smooth/lazy voice leading and voicing guidelines."}]	active_recall	Guide tones cơ bản của G7 là hai nốt nào?	null	rubric	published	2026-11-30 05:24:19.852062+00	c4934c1ac9fffd60aa127ef2346cb82e95211d4d117c8e8b19c5c6f04e1fe1a5	seed
L04-Q05-v2	L04-Q05	2	{"expected": "Gi\\u1eef nguy\\u00ean B, h\\u1ea1 F xu\\u1ed1ng E"}	{}	Giữ B và hạ F xuống E tạo common tone + stepwise motion.	2026-11-30 05:24:19.99282+00	[{"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.11, printed pp. 279\\u2013307", "note": "Three-note voicings, guide tones, root-motion voice leading, and advanced voicing families."}, {"source_id": "OMT_V2", "locator": "Jazz \\u2192 Jazz Voicings", "note": "Smooth/lazy voice leading and voicing guidelines."}]	mcq	Khi nối G7 → Cmaj7, hai guide tone di chuyển thế nào thì mượt nhất?	["Gi\\u1eef nguy\\u00ean B, h\\u1ea1 F xu\\u1ed1ng E", "B l\\u00ean D, F xu\\u1ed1ng C", "C\\u1ea3 hai n\\u1ed1t nh\\u1ea3y m\\u1ed9t qu\\u00e3ng t\\u00e1m", "Gi\\u1eef nguy\\u00ean F, B nh\\u1ea3y l\\u00ean F"]	exact	published	2026-11-30 05:24:19.852062+00	fc8e91206ee756384835933559c7055cb71cf13e5cc4929b7ab5d94970398b39	seed
L04-Q06-v2	L04-Q06	2	{"expected": "M\\u1ed7i n\\u1ed1t di chuy\\u1ec3n \\u00edt nh\\u1ea5t c\\u00f3 th\\u1ec3, gi\\u1eef l\\u1ea1i n\\u1ed1t chung"}	{}	Ưu tiên giữ common tones và giảm quãng di chuyển của từng voice khi phù hợp.	2026-11-30 05:24:19.99282+00	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 Jazz Voicings", "note": "Smooth/lazy voice leading and voicing guidelines."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.11, printed pp. 279\\u2013307", "note": "Three-note voicings, guide tones, root-motion voice leading, and advanced voicing families."}]	applied	Mục tiêu chính của cách nối hợp âm mượt (smooth/lazy voice leading) là gì?	["M\\u1ed7i n\\u1ed1t di chuy\\u1ec3n \\u00edt nh\\u1ea5t c\\u00f3 th\\u1ec3, gi\\u1eef l\\u1ea1i n\\u1ed1t chung", "M\\u1ed7i n\\u1ed1t nh\\u1ea3y c\\u00e0ng xa c\\u00e0ng t\\u1ed1t cho k\\u1ecbch t\\u00ednh", "Lu\\u00f4n ch\\u01a1i h\\u1ee3p \\u00e2m \\u1edf th\\u1ebf g\\u1ed1c", "Ch\\u01a1i m\\u1ecdi n\\u1ed1t trong c\\u00f9ng m\\u1ed9t qu\\u00e3ng t\\u00e1m"]	exact	published	2026-11-30 05:24:19.852062+00	c93b3e72cf7f3ae57201c3a7dfd2f4e4fa845ee4b1be2b6a23de92f2e5128b52	seed
L04-Q07-v1	L04-Q07	1	{"expected": "Am7-D7-Gmaj7"}	{"normalize_dashes": true}	Trong G major, bậc ii là Am7, bậc V là D7 và bậc I là Gmaj7. Dm7-G7-Cmaj7 là ii–V–I của C major.	2026-11-30 05:24:19.992821+00	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 ii\\u2013V\\u2013I", "note": "ii\\u2013V\\u2013I schema and applied ii\\u2013V usage."}, {"source_id": "TEREFENKO_WB", "locator": "Part I, Ch.6 The II\\u2013V\\u2013I Progression, PDF pp. 44\\u201346", "note": "Guide tones, drop-2 voicings, and functional analysis."}]	mcq	ii–V–I trong G major là progression nào?	["Am7-D7-Gmaj7", "Bm7-E7-Amaj7", "Gmaj7-Cmaj7-D7", "Dm7-G7-Cmaj7"]	exact	published	2026-11-30 05:24:19.852062+00	84eaf420b11a646127b767604ab4b38d2eda2f9422b67ffc4fb81bdd6eda5ef4	seed
L04-Q08-v1	L04-Q08	1	{"accepted": ["f c"]}	{"mode": "equals_any", "unordered": true}	Guide tones là quãng 3 và quãng 7 của hợp âm bảy. Dm7 gồm D–F–A–C nên quãng 3 là F và quãng 7 là C.	2026-11-30 05:24:19.992821+00	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 Jazz Voicings", "note": "Smooth/lazy voice leading and voicing guidelines."}, {"source_id": "TEREFENKO_WB", "locator": "Part I, Ch.6 The II\\u2013V\\u2013I Progression, PDF pp. 44\\u201346", "note": "Guide tones, drop-2 voicings, and functional analysis."}]	active_recall	Guide tones cơ bản của Dm7 là hai nốt nào?	null	rubric	published	2026-11-30 05:24:19.852062+00	1768fd1a36dbdc14bdf21dc65575f33756c36d5af0cc317fe0ab6fd430b7a73a	seed
L04-Q09-v1	L04-Q09	1	{"expected": "Gi\\u1eef nguy\\u00ean F, h\\u1ea1 C xu\\u1ed1ng B"}	{}	Guide tone của Dm7 là F (quãng 3) và C (quãng 7). F cũng là quãng 7 của G7 nên giữ nguyên; C hạ nửa cung xuống B, là quãng 3 của G7.	2026-11-30 05:24:19.992821+00	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 Jazz Voicings", "note": "Smooth/lazy voice leading and voicing guidelines."}, {"source_id": "TEREFENKO_WB", "locator": "Part I, Ch.6 The II\\u2013V\\u2013I Progression, PDF pp. 44\\u201346", "note": "Guide tones, drop-2 voicings, and functional analysis."}]	mcq	Khi nối Dm7 → G7, hai guide tone di chuyển thế nào thì mượt nhất?	["Gi\\u1eef nguy\\u00ean F, h\\u1ea1 C xu\\u1ed1ng B", "N\\u00e2ng F l\\u00ean G, gi\\u1eef nguy\\u00ean C", "H\\u1ea1 F xu\\u1ed1ng E, n\\u00e2ng C l\\u00ean D", "C\\u1ea3 hai n\\u1ed1t c\\u00f9ng nh\\u1ea3y l\\u00ean qu\\u00e3ng 5"]	exact	published	2026-11-30 05:24:19.852062+00	f236fa8502e769ef67a4024d23b58f1a3a7ea8e5f900daeefcb28349ca063f3e	seed
L05-Q01-v2	L05-Q01	2	{"expected": "A7"}	{}	ii trong C major là Dm, nên V7/ii là hợp âm bảy át của D. Bậc V của D là A, vậy hợp âm là A7 (A–C#–E–G). C# không thuộc C major, đó là dấu hiệu của secondary dominant. D7 là V7/V, E7 là V7/vi, C7 là V7/IV.	2026-11-30 05:24:20.01493+00	[{"source_id": "OMT_V2", "locator": "Diatonic Harmony, Tonicization, and Modulation \\u2192 Tonicization", "note": "Secondary/applied dominant construction and temporary tonicization."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.2, printed pp. 71\\u2013102", "note": "Secondary dominants, extended dominants, and related ii."}]	mcq	Trong C major, V7/ii là hợp âm nào?	["A7", "D7", "E7", "C7"]	exact	published	2026-11-30 05:24:19.852062+00	8c68fb50e376ecd7f9cb44535b2785d8e6f99cb2deb950e9f446690a296ec794	seed
L05-Q02-v2	L05-Q02	2	{"expected": "D7"}	{}	V trong C major là G, nên V7/V là hợp âm bảy át của G. Bậc V của G là D, vậy hợp âm là D7 (D–F#–A–C). F# là nốt dẫn đi lên G. G7 là chính V7 của C, A7 là V7/ii, B7 là V7/iii.	2026-11-30 05:24:20.014936+00	[{"source_id": "OMT_V2", "locator": "Diatonic Harmony, Tonicization, and Modulation \\u2192 Tonicization", "note": "Secondary/applied dominant construction and temporary tonicization."}, {"source_id": "FANK_WIH", "locator": "Unit 3: Chromatic Harmony \\u2014 Secondary Dominants; Mode Mixture", "note": "Supporting cross-check; exact current PDF pages pending local PDF access."}]	mcq	Trong C major, V7/V là hợp âm nào?	["G7", "D7", "A7", "B7"]	exact	published	2026-11-30 05:24:19.852062+00	eeee74b8d82abf2f33460a2962bc95634cdefc7112823d1d4c92cbefe5e6c80a	seed
L05-Q03-v2	L05-Q03	2	{"expected": "E7"}	{}	vi trong C major là Am, nên V7/vi là hợp âm bảy át của A. Bậc V của A là E, vậy hợp âm là E7 (E–G#–B–D). G# là nốt dẫn đi lên A. Quy tắc: lấy nốt gốc của hợp âm đích rồi đi lên một quãng 5 đúng.	2026-11-30 05:24:20.014937+00	[{"source_id": "OMT_V2", "locator": "Diatonic Harmony, Tonicization, and Modulation \\u2192 Tonicization", "note": "Secondary/applied dominant construction and temporary tonicization."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.2, printed pp. 71\\u2013102", "note": "Secondary dominants, extended dominants, and related ii."}]	active_recall	Trong C major, V7/vi là gì?	null	exact	published	2026-11-30 05:24:19.852062+00	386c1f1e6ed941381bc721a5467188dc534425ad37090ff2813c29e420f2072f	seed
L05-Q04-v2	L05-Q04	2	{"expected": "V7/ii"}	{}	Dm7 là ii7 của C major, có nốt gốc D. A cách D một quãng 5 đúng đi lên và A7 là hợp âm bảy át, nên A7 là V7 của D, viết V7/ii. Đọc là “át bảy của ii”.	2026-11-30 05:24:20.014937+00	[{"source_id": "OMT_V2", "locator": "Diatonic Harmony, Tonicization, and Modulation \\u2192 Tonicization", "note": "Secondary/applied dominant construction and temporary tonicization."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.2, printed pp. 71\\u2013102", "note": "Secondary dominants, extended dominants, and related ii."}]	context	Trong C major, A7 → Dm7: A7 được phân tích thế nào?	null	exact	published	2026-11-30 05:24:19.852062+00	507c56e31d2c613b44dbb8ab086917efcb4e8f4a752cf72269df1753f6aafc4b	seed
L05-Q05-v2	L05-Q05	2	{"expected": "E7-Am"}	{"normalize_dashes": true}	Am là vi của C major. Muốn tăng lực đi tới Am thì thêm hợp âm bảy át của A, đó là E7. D7 dẫn tới G, C7 dẫn tới F, F7 dẫn tới Bb, không hướng tới Am.	2026-11-30 05:24:20.014938+00	[{"source_id": "OMT_V2", "locator": "Diatonic Harmony, Tonicization, and Modulation \\u2192 Tonicization", "note": "Secondary/applied dominant construction and temporary tonicization."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.2, printed pp. 71\\u2013102", "note": "Secondary dominants, extended dominants, and related ii."}]	applied	Chọn cách thêm secondary dominant để tăng lực đi tới Am trong C major.	["E7-Am", "D7-Am", "C7-Am", "F7-Am"]	exact	published	2026-11-30 05:24:19.852062+00	405843624af16811753780e5773ed2d8a817146e6c1f922a4e64af613da0264f	seed
L05-Q06-v3	L05-Q06	3	{"expected": "Kh\\u00f4ng b\\u1eaft bu\\u1ed9c: n\\u00f3 ch\\u1ec9 l\\u00e0m h\\u1ee3p \\u00e2m \\u0111\\u00edch nghe nh\\u01b0 ch\\u1ee7 \\u00e2m trong ch\\u1ed1c l\\u00e1t"}	{"strip_accents": true}	Không. Secondary dominant chỉ làm hợp âm đích nghe như chủ âm trong chốc lát (tonicization), thường chỉ một hợp âm, rồi giọng chính vẫn tiếp tục. Chỉ khi giọng mới được xác lập lâu dài thì mới gọi là chuyển giọng (modulation).	2026-11-30 05:24:20.014938+00	[{"source_id": "OMT_V2", "locator": "Diatonic Harmony, Tonicization, and Modulation \\u2192 Tonicization", "note": "Secondary/applied dominant construction and temporary tonicization."}]	mcq	Về secondary dominant, phát biểu nào đúng?	["B\\u1eaft bu\\u1ed9c thi\\u1ebft l\\u1eadp m\\u1ed9t tonic m\\u1edbi l\\u00e2u d\\u00e0i", "Kh\\u00f4ng b\\u1eaft bu\\u1ed9c: n\\u00f3 ch\\u1ec9 l\\u00e0m h\\u1ee3p \\u00e2m \\u0111\\u00edch nghe nh\\u01b0 ch\\u1ee7 \\u00e2m trong ch\\u1ed1c l\\u00e1t", "Ch\\u1ec9 d\\u00f9ng \\u0111\\u01b0\\u1ee3c khi \\u0111\\u00e3 chuy\\u1ec3n gi\\u1ecdng ho\\u00e0n to\\u00e0n", "Lu\\u00f4n ph\\u1ea3i \\u0111i k\\u00e8m m\\u1ed9t h\\u1ee3p \\u00e2m vay m\\u01b0\\u1ee3n"]	exact	published	2026-11-30 05:24:19.852062+00	567c47a3d7d8846e84e48c8a4f2e9da3960d862d8de4bf991fbf5f158a46bef9	seed
L05-Q07-v1	L05-Q07	1	{"expected": "A7-Dm"}	{"normalize_dashes": true}	Dm là ii của C major (nốt gốc D). Hợp âm bảy át của D là A7 (A–C#–E–G), nên A7–Dm làm Dm nghe như chủ âm trong chốc lát. E7 dẫn tới Am, G7 dẫn tới C, B7 dẫn tới Em, không hướng tới Dm.	2026-11-30 05:24:20.014938+00	[{"source_id": "OMT_V2", "locator": "Diatonic Harmony, Tonicization, and Modulation \\u2192 Tonicization", "note": "Secondary/applied dominant construction and temporary tonicization."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.2, printed pp. 71\\u2013102", "note": "Secondary dominants, extended dominants, and related ii."}]	applied	Chọn cách thêm secondary dominant để tăng lực đi tới Dm trong C major.	["A7-Dm", "E7-Dm", "G7-Dm", "B7-Dm"]	exact	draft	\N	37e6b0900ce5897b82846dfc0425e55f9f58eeb85e20509291bc0fb45eb8564f	seed
L05-Q08-v1	L05-Q08	1	{"expected": "D7-G"}	{"normalize_dashes": true}	G là V của C major. Hợp âm bảy át của G là D7 (D–F#–A–C), tức V7/V, nên D7–G tăng lực đi tới G. A7 dẫn tới D, E7 dẫn tới A, C7 dẫn tới F.	2026-11-30 05:24:20.014939+00	[{"source_id": "OMT_V2", "locator": "Diatonic Harmony, Tonicization, and Modulation \\u2192 Tonicization", "note": "Secondary/applied dominant construction and temporary tonicization."}, {"source_id": "FANK_WIH", "locator": "Unit 3: Chromatic Harmony \\u2014 Secondary Dominants; Mode Mixture", "note": "Supporting cross-check; exact current PDF pages pending local PDF access."}]	applied	Chọn cách thêm secondary dominant để tăng lực đi tới G trong C major.	["D7-G", "A7-G", "E7-G", "C7-G"]	exact	draft	\N	310546e5b7578d402c47f120ae9adb9f0e768bd8333792a862eb5e999495201e	seed
L05-Q09-v1	L05-Q09	1	{"expected": "V7/vi"}	{}	Am là vi của C major, có nốt gốc A. E cách A một quãng 5 đúng đi lên và E7 là hợp âm bảy át, nên E7 là V7 của A, viết V7/vi. Đọc là “át bảy của vi”.	2026-11-30 05:24:20.014939+00	[{"source_id": "OMT_V2", "locator": "Diatonic Harmony, Tonicization, and Modulation \\u2192 Tonicization", "note": "Secondary/applied dominant construction and temporary tonicization."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.2, printed pp. 71\\u2013102", "note": "Secondary dominants, extended dominants, and related ii."}]	context	Trong C major, E7 → Am: E7 được phân tích thế nào?	null	exact	draft	\N	e0b650d756e1f337a5c8c5b874320d57acbaf2a626d851da716be8a52c7f35b8	seed
L06-Q01-v2	L06-Q01	2	{"expected": "iv"}	{}	Fm không thuộc C major (có Ab). Nó mượn từ C minor, giọng song song cùng chủ âm C, nơi bậc IV là Fm. Bậc này viết iv bằng chữ thường vì là hợp âm thứ. Dm là ii, D7 là V/V, Db là bII.	2026-11-30 05:24:20.038532+00	[{"source_id": "OMT_V2", "locator": "Chromaticism \\u2192 Modal Mixture", "note": "Borrowing from the parallel key; quality/color can change without necessarily changing function."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.5, printed pp. 170\\u2013188", "note": "Modal interchange and subdominant-minor color."}]	mcq	Trong C major, Fm thường được hiểu là borrowed chord nào?	["ii", "iv", "V/V", "bII"]	exact	published	2026-11-30 05:24:19.852062+00	200c18a748d63317b0791e091fc2366266cd2d97a9840aaa7e3bc863bf0abdb3	seed
L06-Q02-v2	L06-Q02	2	{"expected": "C minor"}	{}	Parallel minor là giọng thứ cùng chủ âm: C major có parallel minor là C minor. A minor là relative minor (cùng dấu hóa, khác chủ âm). E minor và F minor không phải giọng song song của C major.	2026-11-30 05:24:20.038538+00	[{"source_id": "OMT_V2", "locator": "Chromaticism \\u2192 Modal Mixture", "note": "Borrowing from the parallel key; quality/color can change without necessarily changing function."}]	mcq	Parallel minor của C major là gì?	["A minor", "C minor", "E minor", "F minor"]	exact	published	2026-11-30 05:24:19.852062+00	c53f1858f5d4745cab327f0aa23cf508b9cea18dde84b7563184b58f3ad933f7	seed
L06-Q03-v2	L06-Q03	2	{"expected": "Ab"}	{}	C minor tự nhiên có các nốt C–D–Eb–F–G–Ab–Bb, nên bậc 6 là Ab. Triad ♭VI mượn về C major là Ab–C–Eb, root là Ab (cách C một quãng 6 thứ đi lên).	2026-11-30 05:24:20.038539+00	[{"source_id": "OMT_V2", "locator": "Chromaticism \\u2192 Modal Mixture", "note": "Borrowing from the parallel key; quality/color can change without necessarily changing function."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.5, printed pp. 170\\u2013188", "note": "Modal interchange and subdominant-minor color."}]	active_recall	Trong C major, borrowed ♭VI triad từ parallel minor có root nào?	null	exact	published	2026-11-30 05:24:19.852062+00	cebaf54ebf1f02f4954ae71e163e27e67554baf1860d3e50b021b7f59e5fe012	seed
L06-Q04-v2	L06-Q04	2	{"expected": "Fm"}	{}	F là IV của C major (F–A–C). Fm (F–Ab–C) đổi A thành Ab, nốt không thuộc C major và đến từ C minor. Đó là chỗ nghe thấy màu mượn rõ nhất, còn C và F đều nằm trong giọng.	2026-11-30 05:24:20.038539+00	[{"source_id": "OMT_V2", "locator": "Chromaticism \\u2192 Modal Mixture", "note": "Borrowing from the parallel key; quality/color can change without necessarily changing function."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.5, printed pp. 170\\u2013188", "note": "Modal interchange and subdominant-minor color."}]	context	Trong C–F–Fm–C, chord nào tạo modal-mixture color rõ nhất?	null	exact	published	2026-11-30 05:24:19.852062+00	e03bd5fb47eed7cf6e2817d170a25f89c92485c9ef9dd210714b25446abe6725	seed
L06-Q05-v2	L06-Q05	2	{"expected": "Kh\\u00f4ng nh\\u1ea5t thi\\u1ebft"}	{}	Không nhất thiết. Fm vẫn đứng ở vị trí bậc IV nên thường giữ chức năng subdominant như F; mượn hợp âm chủ yếu đổi màu (phẩm chất) chứ không bắt buộc đổi chức năng.	2026-11-30 05:24:20.038539+00	[{"source_id": "OMT_V2", "locator": "Chromaticism \\u2192 Modal Mixture", "note": "Borrowing from the parallel key; quality/color can change without necessarily changing function."}]	mcq	Modal mixture có nhất thiết đổi harmonic function của chord không?	["Lu\\u00f4n \\u0111\\u1ed5i", "Kh\\u00f4ng nh\\u1ea5t thi\\u1ebft", "Lu\\u00f4n th\\u00e0nh dominant", "Lu\\u00f4n th\\u00e0nh tonic"]	exact	published	2026-11-30 05:24:19.852062+00	121c634f7839243dff73b34d1c576853137f607c31f6a8a281d8ccd47febf6cf	seed
L06-Q06-v2	L06-Q06	2	{"expected": "C-G-Am-Fm"}	{"normalize_dashes": true}	C–G–Am–F có F là IV. Thay F bằng Fm (iv mượn từ C minor) được C–G–Am–Fm. C–G–Am–G không đổi bậc IV, còn C–D7–Am–F và C–G–E7–F thêm secondary dominant (D7 là V7/V, E7 là V7/vi), không phải hợp âm mượn.	2026-11-30 05:24:20.03854+00	[{"source_id": "OMT_V2", "locator": "Chromaticism \\u2192 Modal Mixture", "note": "Borrowing from the parallel key; quality/color can change without necessarily changing function."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.5, printed pp. 170\\u2013188", "note": "Modal interchange and subdominant-minor color."}]	applied	Chọn progression biến C–G–Am–F thành một phiên bản có borrowed iv.	["C-G-Am-Fm", "C-G-Am-G", "C-D7-Am-F", "C-G-E7-F"]	exact	published	2026-11-30 05:24:19.852062+00	1b18b0d80166947226e46cac9ee9b3f1aea03d83eb0e3f68b80da6880dd3de3d	seed
L06-Q07-v1	L06-Q07	1	{"expected": "C-F-Bb-C"}	{"normalize_dashes": true}	C minor tự nhiên có các nốt C–D–Eb–F–G–Ab–Bb, nên ♭VII là Bb (Bb–D–F), mượn về C major. C–F–G–C giữ G (V) nên không mượn gì. Bm không thuộc C major cũng không thuộc C minor. B7 là V7/iii, một secondary dominant, không phải hợp âm mượn.	2026-11-30 05:24:20.03854+00	[{"source_id": "OMT_V2", "locator": "Chromaticism \\u2192 Modal Mixture", "note": "Borrowing from the parallel key; quality/color can change without necessarily changing function."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.5, printed pp. 170\\u2013188", "note": "Modal interchange and subdominant-minor color."}]	applied	Chọn progression biến C–F–G–C thành phiên bản có ♭VII mượn từ parallel minor.	["C-F-Bb-C", "C-F-G-C", "C-F-Bm-C", "C-F-B7-C"]	exact	draft	\N	9bd6be88b68cc1e6d1cf9554229de5d249fb0e746dc3b0c1794457609824bd89	seed
L06-Q08-v1	L06-Q08	1	{"expected": "C-F-Ab-G"}	{"normalize_dashes": true}	C minor tự nhiên có bậc 6 là Ab, nên ♭VI là Ab (Ab–C–Eb). Thay Am bằng Ab được C–F–Ab–G. A là hợp âm trưởng không thuộc C major hay C minor. Eb là ♭III, cũng mượn từ C minor nhưng không phải ♭VI. E7 là V7/vi, một secondary dominant.	2026-11-30 05:24:20.038541+00	[{"source_id": "OMT_V2", "locator": "Chromaticism \\u2192 Modal Mixture", "note": "Borrowing from the parallel key; quality/color can change without necessarily changing function."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.5, printed pp. 170\\u2013188", "note": "Modal interchange and subdominant-minor color."}]	applied	Trong C–F–Am–G, chọn progression thay Am bằng ♭VI mượn từ C minor.	["C-F-Ab-G", "C-F-A-G", "C-F-Eb-G", "C-F-E7-G"]	exact	draft	\N	0f6644978b32e1f44b79c06b2754af99f7cb06443c2b78fec7686d745c19bf66	seed
L06-Q09-v1	L06-Q09	1	{"expected": "G minor"}	{}	Parallel minor là giọng thứ cùng chủ âm: G major có parallel minor là G minor. E minor là relative minor của G major (cùng dấu hóa, khác chủ âm). B minor và D minor không phải giọng song song của G major.	2026-11-30 05:24:20.038541+00	[{"source_id": "OMT_V2", "locator": "Chromaticism \\u2192 Modal Mixture", "note": "Borrowing from the parallel key; quality/color can change without necessarily changing function."}]	mcq	Parallel minor của G major là gì?	["E minor", "G minor", "B minor", "D minor"]	exact	draft	\N	b9c0579a5d5256cb7faa06d763af83f828e5044a8f2716f53d74313479d63874	seed
L06-Q10-v1	L06-Q10	1	{"expected": "F minor"}	{}	Parallel minor có cùng chủ âm với giọng trưởng: F major có parallel minor là F minor. D minor là relative minor của F major (cùng dấu hóa Bb, khác chủ âm). A minor và C minor có chủ âm khác F.	2026-11-30 05:24:20.038541+00	[{"source_id": "OMT_V2", "locator": "Chromaticism \\u2192 Modal Mixture", "note": "Borrowing from the parallel key; quality/color can change without necessarily changing function."}]	mcq	Giọng nào là parallel minor của F major?	["D minor", "F minor", "A minor", "C minor"]	exact	draft	\N	46fe850d490416145c10ee9d49c9e1bc136393e5cb41cfde645920524027676c	seed
L07-Q01-v2	L07-Q01	2	{"expected": "9, 11, 13"}	{}	Tension là các bậc 2, 4, 6 của âm giai nhưng tính ở quãng tám phía trên hợp âm bảy, nên gọi là 9, 11, 13. Chồng thêm quãng 3 lên hợp âm bảy (1–3–5–7) sẽ ra 9, 11, 13. 1, 3, 5 là chord tone của triad.	2026-11-30 05:24:20.060826+00	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 Chord Symbols", "note": "Triad/seventh/extension notation and absolute chord-symbol semantics."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Introduction + Ch.1, printed pp. 12\\u201318 and 45\\u201370", "note": "Chord tones, tensions, avoid-tone discussion, and chord scales."}]	mcq	Các extension/tension number cơ bản phía trên seventh chord là bộ nào?	["2, 4, 6", "9, 11, 13", "1, 3, 5", "7, 8, 10"]	exact	published	2026-11-30 05:24:19.852062+00	41caf57d9fa7d5c3eba8304de4ee3edc80e669014597fbb78b7b3915f6de2ac4	seed
L07-Q02-v2	L07-Q02	2	{"expected": ["C", "E", "G", "B"]}	{"kind": "build_chord", "symbol": "Cmaj7"}	Cmaj7 có root C, quãng 3 trưởng E, quãng 5 đúng G và quãng 7 trưởng B, tức C–E–G–B. Tension chỉ thêm vào sau khi bốn chord tone này đã đúng.	2026-11-30 05:24:20.060833+00	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Seventh Chords", "note": "Seventh-chord structure and diatonic qualities."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Introduction + Ch.1, printed pp. 12\\u201318 and 45\\u201370", "note": "Chord tones, tensions, avoid-tone discussion, and chord scales."}]	build	Dựng Cmaj7 chord tones trước khi thêm tension.	null	music_engine	published	2026-11-30 05:24:19.852062+00	e854c6609a2e940cbbd4ce002696f28a837d952030bf3d5d0ea61e5424f72d3b	seed
L07-Q03-v2	L07-Q03	2	{"expected": "D Dorian"}	{}	Trong ii–V–I ở C, Dm7 (D–F–A–C) dùng các nốt của C major bắt đầu từ D: D–E–F–G–A–B–C, tức D Dorian. Đây là mô hình cơ bản thường dùng, không phải quy tắc duy nhất.	2026-11-30 05:24:20.060834+00	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 Chord-Scale Theory", "note": "Basic ii\\u2013V\\u2013I chord-scale relationships and limitations of the approach."}, {"source_id": "TEREFENKO_WB", "locator": "Part I, Chs.7\\u20138 Modes and Chord-Scale Theory, PDF pp. 47\\u201353", "note": "Mode construction and contextual chord-scale exercises."}]	mcq	Trong basic ii–V–I chord-scale model ở C, Dm7 thường liên hệ với mode nào?	["D Ionian", "D Dorian", "D Mixolydian", "D Locrian"]	exact	published	2026-11-30 05:24:19.852062+00	4b5f0f718d57a473431849d56ac07866ae107bd2a7d9bec8dc2bf68188630b0d	seed
L07-Q04-v2	L07-Q04	2	{"expected": "G Mixolydian"}	{}	G7 (G–B–D–F) dùng các nốt của C major bắt đầu từ G: G–A–B–C–D–E–F, tức G Mixolydian. Nốt F tự nhiên khớp với quãng 7 thứ của G7.	2026-11-30 05:24:20.060834+00	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 Chord-Scale Theory", "note": "Basic ii\\u2013V\\u2013I chord-scale relationships and limitations of the approach."}, {"source_id": "TEREFENKO_WB", "locator": "Part I, Chs.7\\u20138 Modes and Chord-Scale Theory, PDF pp. 47\\u201353", "note": "Mode construction and contextual chord-scale exercises."}]	mcq	Trong cùng model, G7 thường liên hệ với mode nào?	["G Dorian", "G Ionian", "G Mixolydian", "G Aeolian"]	exact	published	2026-11-30 05:24:19.852062+00	121f7c2b026d0b020767556f8d7ba1139cd729386a4675eb95692ab731afc35b	seed
L07-Q05-v2	L07-Q05	2	{"expected": "C Ionian"}	{}	Cmaj7 (C–E–G–B) dùng chính C major: C–D–E–F–G–A–B, tức C Ionian. Các lựa chọn Dorian, Mixolydian, Locrian bắt đầu từ C sẽ có nốt thấp hơn C major và không khớp quãng 7 trưởng B.	2026-11-30 05:24:20.060835+00	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 Chord-Scale Theory", "note": "Basic ii\\u2013V\\u2013I chord-scale relationships and limitations of the approach."}, {"source_id": "TEREFENKO_WB", "locator": "Part I, Chs.7\\u20138 Modes and Chord-Scale Theory, PDF pp. 47\\u201353", "note": "Mode construction and contextual chord-scale exercises."}]	mcq	Trong cùng model, Cmaj7 thường liên hệ với mode nào?	["C Ionian", "C Dorian", "C Mixolydian", "C Locrian"]	exact	published	2026-11-30 05:24:19.852062+00	3326443aef4098f3effa651d857ddaa25c08d58cd05b60803ff8fa91ba47cf62	seed
L07-Q06-v1	L07-Q06	1	{"accepted": ["ng\\u1eef c\\u1ea3nh", "ngu canh", "function", "ch\\u1ee9c n\\u0103ng", "chuc nang", "voice leading", "melody"]}	{"mode": "contains_any", "strip_accents": true}	OMT nêu rõ các giới hạn của chord-scale approach; context, function, voice leading và idiom vẫn quan trọng.	2026-11-30 05:24:20.060835+00	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 Chord-Scale Theory", "note": "Basic ii\\u2013V\\u2013I chord-scale relationships and limitations of the approach."}]	context	Vì sao không nên coi chord-scale table là một đáp án duy nhất cho mọi chord symbol?	null	rubric	draft	\N	03bca43d2914bb06050a1d4c176073b2bb29e78c4ee04baf27c289fd04bfe6bf	seed
L07-Q07-v1	L07-Q07	1	{"expected": "D"}	{}	Tension 9 là bậc 2 của âm giai nhưng tính ở quãng tám phía trên, nên trong C9 nó là D (cách C một quãng 9 trưởng). F là 11, A là 13, còn B là quãng 7 trưởng, không phải Bb của C9.	2026-11-30 05:24:20.060835+00	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 Chord Symbols", "note": "Triad/seventh/extension notation and absolute chord-symbol semantics."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Introduction + Ch.1, printed pp. 12\\u201318 and 45\\u201370", "note": "Chord tones, tensions, avoid-tone discussion, and chord scales."}]	mcq	Trong hợp âm C9 (C–E–G–Bb–D), nốt nào là tension 9?	["D", "F", "A", "B"]	exact	draft	\N	9883cea3e7983e88bb445163545779936c58d8bccbd9b6cfad8cf8793d8c2835	seed
L07-Q08-v1	L07-Q08	1	{"expected": "C\\u00e1c \\u00e2m giai th\\u01b0\\u1eddng d\\u00f9ng l\\u00e0m g\\u1ee3i \\u00fd ch\\u1ecdn n\\u1ed1t v\\u00e0 tension, t\\u00f9y ng\\u1eef c\\u1ea3nh"}	{}	Chord-scale table là bảng gợi ý các âm giai hay dùng trên một hợp âm. Nó không phải đáp án duy nhất: ngữ cảnh, chức năng, giai điệu và voice leading vẫn quyết định lựa chọn.	2026-11-30 05:24:20.060836+00	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 Chord-Scale Theory", "note": "Basic ii\\u2013V\\u2013I chord-scale relationships and limitations of the approach."}]	mcq	Chord-scale table cho biết điều gì về một hợp âm?	["C\\u00e1c \\u00e2m giai th\\u01b0\\u1eddng d\\u00f9ng l\\u00e0m g\\u1ee3i \\u00fd ch\\u1ecdn n\\u1ed1t v\\u00e0 tension, t\\u00f9y ng\\u1eef c\\u1ea3nh", "Duy nh\\u1ea5t m\\u1ed9t \\u00e2m giai \\u0111\\u00fang cho h\\u1ee3p \\u00e2m \\u0111\\u00f3", "C\\u00e1ch \\u0111\\u1ecdc t\\u00ean n\\u1ed1t theo \\u0110\\u00f4\\u2013R\\u00ea\\u2013Mi", "Nh\\u1ecbp \\u0111\\u1ed9 n\\u00ean ch\\u01a1i h\\u1ee3p \\u00e2m \\u0111\\u00f3"]	exact	draft	\N	8ffba9aa55e3670c2e1e2c187bb3195f26a72065998debc818b81b34ab064353	seed
L07-Q09-v1	L07-Q09	1	{"expected": "Giai \\u0111i\\u1ec7u \\u0111ang ch\\u01a1i v\\u00e0 h\\u1ee3p \\u00e2m \\u0111i sau (ch\\u1ee9c n\\u0103ng, voice leading)"}	{}	Bảng chord-scale chỉ là điểm xuất phát. Tension phù hợp còn phụ thuộc giai điệu đang chơi, hợp âm đi sau và cách nối voice leading.	2026-11-30 05:24:20.060836+00	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 Chord-Scale Theory", "note": "Basic ii\\u2013V\\u2013I chord-scale relationships and limitations of the approach."}]	mcq	Khi chọn tension cho G7, ngoài bảng chord-scale nên cân nhắc điều gì?	["Giai \\u0111i\\u1ec7u \\u0111ang ch\\u01a1i v\\u00e0 h\\u1ee3p \\u00e2m \\u0111i sau (ch\\u1ee9c n\\u0103ng, voice leading)", "Ch\\u1ec9 c\\u1ea7n ch\\u1ecdn n\\u1ed1t c\\u00f3 t\\u00ean ch\\u1eef c\\u00e1i \\u0111\\u1eb9p nh\\u1ea5t", "Kh\\u00f4ng c\\u1ea7n c\\u00e2n nh\\u1eafc g\\u00ec th\\u00eam", "Lu\\u00f4n d\\u00f9ng c\\u00f9ng m\\u1ed9t tension cho m\\u1ecdi h\\u1ee3p \\u00e2m"]	exact	draft	\N	d671d3b4819ad740e0d3170025cb41e78d83d82290c2ce7bc2b252706887dd12	seed
L08-Q01-v2	L08-Q01	2	{"expected": "Root-3rd-7th"}	{"normalize_dashes": true}	Shell voicing giữ ba nốt: root, quãng 3 và quãng 7. Quãng 3 cho biết trưởng hay thứ, quãng 7 cho biết loại hợp âm bảy, root cho biết gốc; ba nốt này đủ để nhận ra chất lượng hợp âm.	2026-11-30 05:24:20.079491+00	[{"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.11, printed pp. 279\\u2013307", "note": "Three-note voicings, guide tones, root-motion voice leading, and advanced voicing families."}]	mcq	Trong basic shell/3-note frame của lesson, ba thành phần ưu tiên là gì?	["Root-3rd-7th", "Root-5th-9th", "3rd-5th-9th", "Root-2nd-5th"]	exact	published	2026-11-30 05:24:19.852062+00	fc7146b9df11429f76aa5e9460269b77c97e0cb1e032b3174708cf8d7b824ff5	seed
L08-Q02-v2	L08-Q02	2	{"expected": "Fifth"}	{}	Quãng 5 đúng thường lược được vì nó ít cho biết về chất lượng hợp âm (quãng 3 và 7 mới quyết định), và root có thể do bass chơi. Nếu là quãng 5 giảm hoặc tăng thì nó mang màu riêng nên không lược.	2026-11-30 05:24:20.079497+00	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 Jazz Voicings", "note": "Smooth/lazy voice leading and voicing guidelines."}]	mcq	Theo OMT Jazz Voicings, chord tone nào thường có thể lược bỏ an toàn nhất trong nhiều voicing?	["Root", "Third", "Fifth", "Seventh"]	exact	published	2026-11-30 05:24:19.852062+00	e82ff570d38f7b5bebd99556481f632eacc6ed5f363fbd02d0578810783d8cf2	seed
L08-Q04-v3	L08-Q04	3	{"expected": "M\\u1ed7i n\\u1ed1t di chuy\\u1ec3n c\\u00e0ng \\u00edt c\\u00e0ng t\\u1ed1t"}	{}	Smooth voice leading nghĩa là mỗi giọng đi một khoảng nhỏ nhất, giữ lại nốt chung và nếu đổi thì đi bậc liền. Nhảy quãng 5, luôn để root ở trên cùng hay luôn nhân đôi quãng 3 không phải nguyên tắc của lesson.	2026-11-30 05:24:20.079498+00	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 Jazz Voicings", "note": "Smooth/lazy voice leading and voicing guidelines."}]	mcq	Nối hợp âm mượt (smooth voice leading) ưu tiên điều gì?	["M\\u1ed7i n\\u1ed1t di chuy\\u1ec3n c\\u00e0ng \\u00edt c\\u00e0ng t\\u1ed1t", "Lu\\u00f4n nh\\u1ea3y qu\\u00e3ng 5", "Lu\\u00f4n \\u0111\\u1ec3 n\\u1ed1t g\\u1ed1c \\u1edf tr\\u00ean c\\u00f9ng", "Lu\\u00f4n nh\\u00e2n \\u0111\\u00f4i qu\\u00e3ng 3"]	exact	published	2026-11-30 05:24:19.852062+00	311d068fb853a5cc8164859a192a7f516e1fb68d2717fda56dc6329f8ac54b9b	seed
L08-Q05-v3	L08-Q05	3	{"expected": "B \\u0111\\u1ee9ng y\\u00ean; F h\\u1ea1 n\\u1eeda cung xu\\u1ed1ng E"}	{}	G7 = G–B–D–F và Cmaj7 = C–E–G–B. Quãng 3 của G7 là B, quãng 7 là F. B trở thành quãng 7 của Cmaj7 nên đứng yên, F hạ nửa cung xuống E là quãng 3 của Cmaj7. Hai guide tone nối nhau mà gần như không phải di chuyển.	2026-11-30 05:24:20.079498+00	[{"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.11, printed pp. 279\\u2013307", "note": "Three-note voicings, guide tones, root-motion voice leading, and advanced voicing families."}, {"source_id": "OMT_V2", "locator": "Jazz \\u2192 Jazz Voicings", "note": "Smooth/lazy voice leading and voicing guidelines."}]	context	Trong G7 → Cmaj7, cách nối hai guide tone nào mượt nhất?	["B \\u0111\\u1ee9ng y\\u00ean; F h\\u1ea1 n\\u1eeda cung xu\\u1ed1ng E", "B nh\\u1ea3y l\\u00ean F; F \\u0111\\u1ee9ng y\\u00ean", "C\\u1ea3 hai n\\u1ed1t c\\u00f9ng nh\\u1ea3y l\\u00ean m\\u1ed9t qu\\u00e3ng t\\u00e1m", "B l\\u00ean C; F l\\u00ean G"]	exact	published	2026-11-30 05:24:19.852062+00	3da57d3dd88fba43cd060095afee2971615a7cedf26bc2c755b1a89b9c69c5fe	seed
L08-Q06-v1	L08-Q06	1	{"accepted": ["voicing", "l\\u01b0\\u1ee3c", "luoc", "omit", "full chord", "inventory"]}	{"mode": "contains_any", "strip_accents": true}	Voicing có thể cố ý omit/double theo style; chord-inventory exercise kiểm tra đủ chord tones.	2026-11-30 05:24:20.079499+00	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 Jazz Voicings", "note": "Smooth/lazy voice leading and voicing guidelines."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.11, printed pp. 279\\u2013307", "note": "Three-note voicings, guide tones, root-motion voice leading, and advanced voicing families."}]	applied	Vì sao bài 'dựng đầy đủ G7' và bài 'tạo shell voicing G7' không dùng cùng rubric?	null	rubric	draft	\N	5e66026c97fecce13740529b0f1d404ba109b28726a32a1b8a5c6b5fbb7c0e63	seed
L11-Q01-v1	L11-Q01	1	{"expected": "C-G-Am-F"}	{"normalize_dashes": true}	Bậc 1, 5, 6, 4 của C major là C, G, Am, F. Am-F-C-G là vòng vi–IV–I–V, C-Am-F-G là vòng I–vi–IV–V, còn C-F-G-Am là thứ tự I–IV–V–vi, không phải vòng đã học.	2026-11-30 05:24:20.094511+00	[{"source_id": "OMT_V2", "locator": "Popular Music \\u2192 Harmonic Schemas", "note": "V\\u00f2ng h\\u1ee3p \\u00e2m l\\u1eb7p l\\u1ea1i trong nh\\u1ea1c pop; \\u0111\\u1ecbnh v\\u1ecb trang do Claude \\u0111\\u1ec1 xu\\u1ea5t, ch\\u01b0a \\u0111\\u1ed1i chi\\u1ebfu trang."}, {"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Roman Numerals", "note": "Relative labeling of diatonic harmony."}]	mcq	Vòng I–V–vi–IV trong C major gồm những hợp âm nào, theo đúng thứ tự?	["C-G-Am-F", "C-F-G-Am", "Am-F-C-G", "C-Am-F-G"]	exact	published	2026-11-30 05:24:19.852062+00	cea3c2c1d98809653955d44f23e569f0c9604cbbfa9586c22f11ead0447bf648	seed
L11-Q02-v1	L11-Q02	1	{"expected": "Am-F-C-G"}	{"normalize_dashes": true}	Bậc 6, 4, 1, 5 của C major là Am, F, C, G. C-G-Am-F bắt đầu từ I (vòng I–V–vi–IV), C-Am-F-G là I–vi–IV–V, F-C-G-Am bắt đầu từ IV nên không phải vòng này.	2026-11-30 05:24:20.094518+00	[{"source_id": "OMT_V2", "locator": "Popular Music \\u2192 Harmonic Schemas", "note": "V\\u00f2ng h\\u1ee3p \\u00e2m l\\u1eb7p l\\u1ea1i trong nh\\u1ea1c pop; \\u0111\\u1ecbnh v\\u1ecb trang do Claude \\u0111\\u1ec1 xu\\u1ea5t, ch\\u01b0a \\u0111\\u1ed1i chi\\u1ebfu trang."}, {"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Roman Numerals", "note": "Relative labeling of diatonic harmony."}]	mcq	Vòng vi–IV–I–V trong C major gồm những hợp âm nào, theo đúng thứ tự?	["C-G-Am-F", "Am-F-C-G", "C-Am-F-G", "F-C-G-Am"]	exact	published	2026-11-30 05:24:19.852062+00	9ebc905c2c7d81fe437a5459db44b991de37d57fe2f4dd25a85580a453919c78	seed
L11-Q03-v1	L11-Q03	1	{"expected": "G-D-Em-C"}	{"normalize_dashes": true}	G major gồm G–A–B–C–D–E–F#. Bậc 1 = G, bậc 5 = D, bậc 6 = Em, bậc 4 = C. Em-C-G-D là vi–IV–I–V, G-C-Em-D đảo thứ tự bậc 4 và 6, còn Bm là bậc 3 chứ không phải bậc 6.	2026-11-30 05:24:20.094518+00	[{"source_id": "OMT_V2", "locator": "Popular Music \\u2192 Harmonic Schemas", "note": "V\\u00f2ng h\\u1ee3p \\u00e2m l\\u1eb7p l\\u1ea1i trong nh\\u1ea1c pop; \\u0111\\u1ecbnh v\\u1ecb trang do Claude \\u0111\\u1ec1 xu\\u1ea5t, ch\\u01b0a \\u0111\\u1ed1i chi\\u1ebfu trang."}, {"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Roman Numerals", "note": "Relative labeling of diatonic harmony."}]	applied	Chuyển vòng I–V–vi–IV sang G major. Chọn vòng đúng.	["G-D-Em-C", "G-C-Em-D", "Em-C-G-D", "G-D-Bm-C"]	exact	published	2026-11-30 05:24:19.852062+00	32a3e625a848eef1896c8e5c08a2cad3c73660e9a61382cbbc659bfeb20987f6	seed
L11-Q04-v1	L11-Q04	1	{"expected": "C-Am-F-G"}	{"normalize_dashes": true, "sequence": true}	Bậc 1, 6, 4, 5 của C major là C, Am, F, G.	2026-11-30 05:24:20.094519+00	[{"source_id": "OMT_V2", "locator": "Popular Music \\u2192 Harmonic Schemas", "note": "V\\u00f2ng h\\u1ee3p \\u00e2m l\\u1eb7p l\\u1ea1i trong nh\\u1ea1c pop; \\u0111\\u1ecbnh v\\u1ecb trang do Claude \\u0111\\u1ec1 xu\\u1ea5t, ch\\u01b0a \\u0111\\u1ed1i chi\\u1ebfu trang."}, {"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Roman Numerals", "note": "Relative labeling of diatonic harmony."}]	active_recall	Viết vòng I–vi–IV–V trong C major bằng tên hợp âm, ngăn cách bằng dấu -.	null	exact	published	2026-11-30 05:24:19.852062+00	5555c5859bc96f84e1d462e28c9114144cdb9c5ccc3cea4d93bb62403e15e9c9	seed
L11-Q05-v1	L11-Q05	1	{"expected": ["E", "G", "B"]}	{"kind": "build_chord", "symbol": "Em"}	Em là hợp âm thứ: nốt gốc E, quãng 3 thứ lên G, quãng 5 đúng lên B.	2026-11-30 05:24:20.094519+00	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Triads", "note": "Triad structure, qualities, spelling, and listening."}, {"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Roman Numerals", "note": "Relative labeling of diatonic harmony."}]	build	Dựng hợp âm Em (bậc vi của G major) bằng tên nốt.	null	music_engine	published	2026-11-30 05:24:19.852062+00	0ef5d171f2444aee283cc2e3f09e76e76258b7d02c2d6695d7bfb598ad3be862	seed
L11-Q06-v1	L11-Q06	1	{"expected": "V\\u00ec m\\u1ed7i h\\u1ee3p \\u00e2m v\\u1eabn \\u1edf c\\u00f9ng b\\u1eadc so v\\u1edbi n\\u1ed1t ch\\u1ee7, ch\\u1ec9 d\\u1eddi c\\u1ea3 v\\u00f2ng l\\u00ean ho\\u1eb7c xu\\u1ed1ng"}	{}	Số La Mã chỉ bậc của hợp âm trong giọng. Đổi giọng thì tên hợp âm đổi nhưng dãy bậc I–V–vi–IV giữ nguyên, nên khoảng cách giữa các hợp âm và cảm giác chuyển động vẫn vậy.	2026-11-30 05:24:20.09452+00	[{"source_id": "OMT_V2", "locator": "Popular Music \\u2192 Harmonic Schemas", "note": "V\\u00f2ng h\\u1ee3p \\u00e2m l\\u1eb7p l\\u1ea1i trong nh\\u1ea1c pop; \\u0111\\u1ecbnh v\\u1ecb trang do Claude \\u0111\\u1ec1 xu\\u1ea5t, ch\\u01b0a \\u0111\\u1ed1i chi\\u1ebfu trang."}, {"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Roman Numerals", "note": "Relative labeling of diatonic harmony."}]	mcq	Vì sao cùng một vòng I–V–vi–IV nghe 'giống nhau' dù chơi ở C major hay G major?	["V\\u00ec m\\u1ed7i h\\u1ee3p \\u00e2m v\\u1eabn \\u1edf c\\u00f9ng b\\u1eadc so v\\u1edbi n\\u1ed1t ch\\u1ee7, ch\\u1ec9 d\\u1eddi c\\u1ea3 v\\u00f2ng l\\u00ean ho\\u1eb7c xu\\u1ed1ng", "V\\u00ec t\\u00ean c\\u00e1c h\\u1ee3p \\u00e2m kh\\u00f4ng \\u0111\\u1ed5i khi \\u0111\\u1ed5i gi\\u1ecdng", "V\\u00ec hai gi\\u1ecdng c\\u00f3 c\\u00f9ng s\\u1ed1 d\\u1ea5u th\\u0103ng", "V\\u00ec ch\\u1ec9 c\\u00f3 b\\u1ed1n h\\u1ee3p \\u00e2m trong m\\u1ecdi gi\\u1ecdng"]	exact	published	2026-11-30 05:24:19.852062+00	0fe5ff4d41e5e7f8ee349d0f36d2c252b805489e36666fe416ab071b9fd2de39	seed
\.


--
-- Data for Name: exercises; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.exercises (id, lesson_id, skill_id, kind, prompt, options, grading_strategy, "position", active, deleted_at) FROM stdin;
L01-Q01	L01	interval.naming	mcq	Quãng từ F lên A là gì?	["m3", "M3", "P5", "d5"]	exact	1	t	\N
L01-Q02	L01	chord.triad_build	build	Dựng hợp âm G major bằng tên nốt. Nhập ba nốt theo cùng một định dạng, ví dụ Nốt-Nốt-Nốt.	null	music_engine	2	t	\N
L01-Q03	L01	chord.triad_formula	active_recall	Không nhìn đáp án: công thức minor triad là gì? Nhập theo định dạng như 1-3-5 (dùng chữ b thay cho ♭).	null	exact	3	t	\N
L01-Q04	L01	chord.triad_build	build	Dựng hợp âm D minor bằng tên nốt. Nhập ba nốt, có thể ngăn cách bằng dấu -, khoảng trắng hoặc dấu phẩy.	null	music_engine	4	t	\N
L01-Q05	L01	pitch.spelling	context	F# và Gb có thể là cùng một phím trên piano. Điều đó có nghĩa chúng luôn được viết cùng một tên trong mọi ngữ cảnh không? Chọn câu trả lời đúng nhất.	["C\\u00f3, c\\u00f9ng m\\u1ed9t ph\\u00edm th\\u00ec lu\\u00f4n c\\u00f3 c\\u00f9ng m\\u1ed9t t\\u00ean", "Kh\\u00f4ng, t\\u00ean \\u0111\\u00fang c\\u00f2n ph\\u1ee5 thu\\u1ed9c s\\u1ed1 qu\\u00e3ng v\\u00e0 ng\\u1eef c\\u1ea3nh", "Ch\\u1ec9 F# m\\u1edbi l\\u00e0 t\\u00ean \\u0111\\u00fang, Gb l\\u00e0 t\\u00ean sai", "Ch\\u1ec9 Gb m\\u1edbi l\\u00e0 t\\u00ean \\u0111\\u00fang, F# l\\u00e0 t\\u00ean sai"]	exact	5	t	\N
L01-Q06	L01	chord.triad_build	build	Dựng hợp âm B diminished. Nhập ba nốt, có thể ngăn cách bằng dấu -, khoảng trắng hoặc dấu phẩy.	null	music_engine	6	t	\N
L01-Q07	L01	pitch.spelling	mcq	Viết nốt cách D một quãng 3 trưởng (M3) đi lên. Chọn tên nốt đúng.	["F#", "Gb", "F", "G"]	exact	7	t	\N
L01-Q08	L01	pitch.spelling	mcq	Viết nốt cách A một quãng 3 thứ (m3) đi lên. Chọn tên nốt đúng.	["C#", "B#", "C", "B"]	exact	8	t	\N
L01-Q09	L01	interval.naming	mcq	Quãng từ C lên G là gì?	["P4", "P5", "M6", "m3"]	exact	9	t	\N
L01-Q10	L01	interval.naming	mcq	Quãng từ E lên G là gì?	["M3", "m3", "P4", "m2"]	exact	10	t	\N
L01-Q11	L01	chord.triad_formula	active_recall	Không nhìn đáp án: công thức major triad (hợp âm ba trưởng) là gì? Nhập theo định dạng như 1-3-5 (dùng chữ b thay cho dấu giáng nếu cần).	null	exact	11	t	\N
L01-Q12	L01	chord.triad_formula	active_recall	Không nhìn đáp án: công thức diminished triad (hợp âm ba giảm) là gì? Nhập theo định dạng như 1-3-5 (dùng chữ b thay cho dấu giáng).	null	exact	12	t	\N
L02-Q01	L02	scale.major	build	Dựng âm giai G major theo thứ tự đi lên, không lặp lại chủ âm ở cuối.	null	music_engine	1	t	\N
L02-Q02	L02	chord.seventh_build	build	Dựng Cmaj7 đầy đủ bằng tên nốt.	null	music_engine	2	t	\N
L02-Q03	L02	roman.major_seventh	active_recall	Trong C major, Dm7 mang Roman numeral nào?	null	music_engine	3	t	\N
L02-Q04	L02	chord.seventh_quality	mcq	Trong C major, hợp âm bảy trên bậc V là gì?	["Gmaj7", "G7", "Gm7", "Gdim7"]	exact	4	t	\N
L02-Q05	L02	chord.seventh_quality	mcq	Trong C major, hợp âm bảy trên bậc vii là gì?	["Bmaj7", "Bm7", "Bm7b5", "Bdim7"]	exact	5	t	\N
L02-Q06	L02	chord.seventh_build	build	Dựng G7 đầy đủ bằng tên nốt.	null	music_engine	6	t	\N
L02-Q07	L02	chord.seventh_quality	mcq	Trong giọng G trưởng (G major), hợp âm bảy dựng trên bậc V là hợp âm nào?	["Dmaj7", "D7", "Dm7", "Ddim7"]	exact	7	t	\N
L02-Q08	L02	chord.seventh_build	build	Dựng hợp âm Fmaj7 bằng tên nốt (đủ 4 nốt).	null	music_engine	8	t	\N
L02-Q09	L02	roman.major_seventh	active_recall	Trong giọng G trưởng, hợp âm D7 mang số La Mã nào? Viết như bài học, ví dụ ii7.	null	music_engine	9	t	\N
L02-Q10	L02	roman.major_seventh	active_recall	Trong giọng C trưởng, hợp âm Am7 mang số La Mã nào? Viết như bài học, ví dụ ii7.	null	music_engine	10	t	\N
L02-Q11	L02	scale.major	build	Dựng âm giai F major theo thứ tự đi lên, không lặp lại chủ âm ở cuối.	null	music_engine	11	t	\N
L02-Q12	L02	scale.major	build	Dựng âm giai D major theo thứ tự đi lên, không lặp lại chủ âm ở cuối.	null	music_engine	12	t	\N
L03-Q01	L03	function.tonic	mcq	Trong C major, Cmaj7 ở vị trí ổn định cuối phrase thuộc chức năng nào?	["Tonic", "Predominant", "Dominant", "Applied dominant"]	exact	1	t	\N
L03-Q02	L03	function.predominant	mcq	Trong Dm7 → G7 → Cmaj7 ở C major, Dm7 thường giữ vai trò nào?	["Tonic", "Predominant", "Dominant", "Modulation"]	exact	2	t	\N
L03-Q03	L03	function.dominant	mcq	Trong Dm7 → G7 → Cmaj7, G7 giữ chức năng nào?	["Tonic", "Predominant", "Dominant", "Modal"]	exact	3	t	\N
L03-Q04	L03	function.progression	active_recall	Viết thứ tự chức năng cơ bản của progression Cmaj7 → Dm7 → G7 → Cmaj7.	null	rubric	4	t	\N
L03-Q05	L03	function.progression	context	Vì sao không nên gán chức năng chỉ từ tên hợp âm mà bỏ qua progression xung quanh?	["V\\u00ec ch\\u1ee9c n\\u0103ng ph\\u1ee5 thu\\u1ed9c v\\u00e0o gi\\u1ecdng v\\u00e0 c\\u00e1c h\\u1ee3p \\u00e2m \\u0111\\u1ee9ng tr\\u01b0\\u1edbc, \\u0111\\u1ee9ng sau", "V\\u00ec t\\u00ean h\\u1ee3p \\u00e2m th\\u01b0\\u1eddng b\\u1ecb vi\\u1ebft sai", "V\\u00ec ch\\u1ec9 h\\u1ee3p \\u00e2m b\\u1ea3y m\\u1edbi c\\u00f3 ch\\u1ee9c n\\u0103ng", "V\\u00ec ch\\u1ee9c n\\u0103ng ch\\u1ec9 do n\\u1ed1t cao nh\\u1ea5t quy\\u1ebft \\u0111\\u1ecbnh"]	exact	5	t	\N
L03-Q06	L03	function.progression	applied	Chọn progression thể hiện rõ T → PD → D → T trong C major.	["Cmaj7-Dm7-G7-Cmaj7", "Cmaj7-Am7-Em7-Dm7", "G7-Dm7-Cmaj7-Fmaj7", "Cmaj7-G7-Dm7-Cmaj7"]	exact	6	t	\N
L03-Q07	L03	function.tonic	mcq	Trong G major, hợp âm nào là hợp âm Tonic (chủ), nơi nhạc nghe như đã về đích?	["Gmaj7", "D7", "Am7", "Cmaj7"]	exact	7	t	\N
L03-Q08	L03	function.tonic	mcq	Trong C major, hợp âm nào thường đặt ở cuối câu nhạc để tạo cảm giác về đích?	["Cmaj7", "G7", "Dm7", "Fmaj7"]	exact	8	t	\N
L03-Q09	L03	function.predominant	mcq	Trong C major, hợp âm nào thường giữ chức năng Predominant (chuẩn bị cho Dominant)?	["Fmaj7", "Cmaj7", "G7", "Bm7b5"]	exact	9	t	\N
L03-Q10	L03	function.predominant	mcq	Trong Am7 → D7 → Gmaj7 ở G major, Am7 thường giữ vai trò nào?	["Tonic", "Predominant", "Dominant", "Applied dominant"]	exact	10	t	\N
L03-Q11	L03	function.dominant	mcq	Trong F major, hợp âm C7 giữ chức năng nào?	["Tonic", "Predominant", "Dominant", "Applied dominant"]	exact	11	t	\N
L03-Q12	L03	function.dominant	mcq	Trong G major, hợp âm nào giữ chức năng Dominant?	["D7", "Gmaj7", "Am7", "Cmaj7"]	exact	12	t	\N
L04-Q01	L04	progression.ii_v_i	mcq	ii–V–I trong C major là progression nào?	["Dm7-G7-Cmaj7", "Am7-Dm7-G7", "Cmaj7-Fmaj7-G7", "Em7-Am7-Dm7"]	exact	1	t	\N
L04-Q02	L04	progression.ii_v_i	active_recall	Viết ii–V–I trong F major bằng chord symbols.	null	exact	2	t	\N
L04-Q03	L04	voicing.guide_tones	build	Dựng G7 đầy đủ; đây là bài chord inventory, chưa phải voicing.	null	music_engine	3	t	\N
L04-Q04	L04	voicing.guide_tones	active_recall	Guide tones cơ bản của G7 là hai nốt nào?	null	rubric	4	t	\N
L04-Q05	L04	voicing.voice_leading	mcq	Khi nối G7 → Cmaj7, hai guide tone di chuyển thế nào thì mượt nhất?	["Gi\\u1eef nguy\\u00ean B, h\\u1ea1 F xu\\u1ed1ng E", "B l\\u00ean D, F xu\\u1ed1ng C", "C\\u1ea3 hai n\\u1ed1t nh\\u1ea3y m\\u1ed9t qu\\u00e3ng t\\u00e1m", "Gi\\u1eef nguy\\u00ean F, B nh\\u1ea3y l\\u00ean F"]	exact	5	t	\N
L04-Q06	L04	voicing.voice_leading	applied	Mục tiêu chính của cách nối hợp âm mượt (smooth/lazy voice leading) là gì?	["M\\u1ed7i n\\u1ed1t di chuy\\u1ec3n \\u00edt nh\\u1ea5t c\\u00f3 th\\u1ec3, gi\\u1eef l\\u1ea1i n\\u1ed1t chung", "M\\u1ed7i n\\u1ed1t nh\\u1ea3y c\\u00e0ng xa c\\u00e0ng t\\u1ed1t cho k\\u1ecbch t\\u00ednh", "Lu\\u00f4n ch\\u01a1i h\\u1ee3p \\u00e2m \\u1edf th\\u1ebf g\\u1ed1c", "Ch\\u01a1i m\\u1ecdi n\\u1ed1t trong c\\u00f9ng m\\u1ed9t qu\\u00e3ng t\\u00e1m"]	exact	6	t	\N
L04-Q07	L04	progression.ii_v_i	mcq	ii–V–I trong G major là progression nào?	["Am7-D7-Gmaj7", "Bm7-E7-Amaj7", "Gmaj7-Cmaj7-D7", "Dm7-G7-Cmaj7"]	exact	7	t	\N
L04-Q08	L04	voicing.guide_tones	active_recall	Guide tones cơ bản của Dm7 là hai nốt nào?	null	rubric	8	t	\N
L04-Q09	L04	voicing.voice_leading	mcq	Khi nối Dm7 → G7, hai guide tone di chuyển thế nào thì mượt nhất?	["Gi\\u1eef nguy\\u00ean F, h\\u1ea1 C xu\\u1ed1ng B", "N\\u00e2ng F l\\u00ean G, gi\\u1eef nguy\\u00ean C", "H\\u1ea1 F xu\\u1ed1ng E, n\\u00e2ng C l\\u00ean D", "C\\u1ea3 hai n\\u1ed1t c\\u00f9ng nh\\u1ea3y l\\u00ean qu\\u00e3ng 5"]	exact	9	t	\N
L05-Q01	L05	harmony.secondary_dominant.build	mcq	Trong C major, V7/ii là hợp âm nào?	["A7", "D7", "E7", "C7"]	exact	1	t	\N
L05-Q02	L05	harmony.secondary_dominant.build	mcq	Trong C major, V7/V là hợp âm nào?	["G7", "D7", "A7", "B7"]	exact	2	t	\N
L05-Q03	L05	harmony.secondary_dominant.build	active_recall	Trong C major, V7/vi là gì?	null	exact	3	t	\N
L05-Q04	L05	harmony.secondary_dominant.identify	context	Trong C major, A7 → Dm7: A7 được phân tích thế nào?	null	exact	4	t	\N
L05-Q05	L05	harmony.secondary_dominant.apply	applied	Chọn cách thêm secondary dominant để tăng lực đi tới Am trong C major.	["E7-Am", "D7-Am", "C7-Am", "F7-Am"]	exact	5	t	\N
L05-Q06	L05	harmony.secondary_dominant.identify	mcq	Về secondary dominant, phát biểu nào đúng?	["B\\u1eaft bu\\u1ed9c thi\\u1ebft l\\u1eadp m\\u1ed9t tonic m\\u1edbi l\\u00e2u d\\u00e0i", "Kh\\u00f4ng b\\u1eaft bu\\u1ed9c: n\\u00f3 ch\\u1ec9 l\\u00e0m h\\u1ee3p \\u00e2m \\u0111\\u00edch nghe nh\\u01b0 ch\\u1ee7 \\u00e2m trong ch\\u1ed1c l\\u00e1t", "Ch\\u1ec9 d\\u00f9ng \\u0111\\u01b0\\u1ee3c khi \\u0111\\u00e3 chuy\\u1ec3n gi\\u1ecdng ho\\u00e0n to\\u00e0n", "Lu\\u00f4n ph\\u1ea3i \\u0111i k\\u00e8m m\\u1ed9t h\\u1ee3p \\u00e2m vay m\\u01b0\\u1ee3n"]	exact	6	t	\N
L05-Q07	L05	harmony.secondary_dominant.apply	applied	Chọn cách thêm secondary dominant để tăng lực đi tới Dm trong C major.	["A7-Dm", "E7-Dm", "G7-Dm", "B7-Dm"]	exact	7	t	\N
L05-Q08	L05	harmony.secondary_dominant.apply	applied	Chọn cách thêm secondary dominant để tăng lực đi tới G trong C major.	["D7-G", "A7-G", "E7-G", "C7-G"]	exact	8	t	\N
L05-Q09	L05	harmony.secondary_dominant.identify	context	Trong C major, E7 → Am: E7 được phân tích thế nào?	null	exact	9	t	\N
L06-Q01	L06	harmony.modal_interchange.identify	mcq	Trong C major, Fm thường được hiểu là borrowed chord nào?	["ii", "iv", "V/V", "bII"]	exact	1	t	\N
L06-Q02	L06	scale.parallel_minor	mcq	Parallel minor của C major là gì?	["A minor", "C minor", "E minor", "F minor"]	exact	2	t	\N
L06-Q03	L06	harmony.modal_interchange.identify	active_recall	Trong C major, borrowed ♭VI triad từ parallel minor có root nào?	null	exact	3	t	\N
L06-Q04	L06	harmony.modal_interchange.identify	context	Trong C–F–Fm–C, chord nào tạo modal-mixture color rõ nhất?	null	exact	4	t	\N
L06-Q05	L06	harmony.modal_interchange.identify	mcq	Modal mixture có nhất thiết đổi harmonic function của chord không?	["Lu\\u00f4n \\u0111\\u1ed5i", "Kh\\u00f4ng nh\\u1ea5t thi\\u1ebft", "Lu\\u00f4n th\\u00e0nh dominant", "Lu\\u00f4n th\\u00e0nh tonic"]	exact	5	t	\N
L06-Q06	L06	harmony.modal_interchange.apply	applied	Chọn progression biến C–G–Am–F thành một phiên bản có borrowed iv.	["C-G-Am-Fm", "C-G-Am-G", "C-D7-Am-F", "C-G-E7-F"]	exact	6	t	\N
L06-Q07	L06	harmony.modal_interchange.apply	applied	Chọn progression biến C–F–G–C thành phiên bản có ♭VII mượn từ parallel minor.	["C-F-Bb-C", "C-F-G-C", "C-F-Bm-C", "C-F-B7-C"]	exact	7	t	\N
L06-Q08	L06	harmony.modal_interchange.apply	applied	Trong C–F–Am–G, chọn progression thay Am bằng ♭VI mượn từ C minor.	["C-F-Ab-G", "C-F-A-G", "C-F-Eb-G", "C-F-E7-G"]	exact	8	t	\N
L06-Q09	L06	scale.parallel_minor	mcq	Parallel minor của G major là gì?	["E minor", "G minor", "B minor", "D minor"]	exact	9	t	\N
L06-Q10	L06	scale.parallel_minor	mcq	Giọng nào là parallel minor của F major?	["D minor", "F minor", "A minor", "C minor"]	exact	10	t	\N
L07-Q01	L07	tension.naming	mcq	Các extension/tension number cơ bản phía trên seventh chord là bộ nào?	["2, 4, 6", "9, 11, 13", "1, 3, 5", "7, 8, 10"]	exact	1	t	\N
L07-Q02	L07	tension.naming	build	Dựng Cmaj7 chord tones trước khi thêm tension.	null	music_engine	2	t	\N
L07-Q03	L07	chord_scale.basic	mcq	Trong basic ii–V–I chord-scale model ở C, Dm7 thường liên hệ với mode nào?	["D Ionian", "D Dorian", "D Mixolydian", "D Locrian"]	exact	3	t	\N
L07-Q04	L07	chord_scale.basic	mcq	Trong cùng model, G7 thường liên hệ với mode nào?	["G Dorian", "G Ionian", "G Mixolydian", "G Aeolian"]	exact	4	t	\N
L07-Q05	L07	chord_scale.basic	mcq	Trong cùng model, Cmaj7 thường liên hệ với mode nào?	["C Ionian", "C Dorian", "C Mixolydian", "C Locrian"]	exact	5	t	\N
L07-Q06	L07	chord_scale.context	context	Vì sao không nên coi chord-scale table là một đáp án duy nhất cho mọi chord symbol?	null	rubric	6	t	\N
L07-Q07	L07	tension.naming	mcq	Trong hợp âm C9 (C–E–G–Bb–D), nốt nào là tension 9?	["D", "F", "A", "B"]	exact	7	t	\N
L07-Q08	L07	chord_scale.context	mcq	Chord-scale table cho biết điều gì về một hợp âm?	["C\\u00e1c \\u00e2m giai th\\u01b0\\u1eddng d\\u00f9ng l\\u00e0m g\\u1ee3i \\u00fd ch\\u1ecdn n\\u1ed1t v\\u00e0 tension, t\\u00f9y ng\\u1eef c\\u1ea3nh", "Duy nh\\u1ea5t m\\u1ed9t \\u00e2m giai \\u0111\\u00fang cho h\\u1ee3p \\u00e2m \\u0111\\u00f3", "C\\u00e1ch \\u0111\\u1ecdc t\\u00ean n\\u1ed1t theo \\u0110\\u00f4\\u2013R\\u00ea\\u2013Mi", "Nh\\u1ecbp \\u0111\\u1ed9 n\\u00ean ch\\u01a1i h\\u1ee3p \\u00e2m \\u0111\\u00f3"]	exact	8	t	\N
L07-Q09	L07	chord_scale.context	mcq	Khi chọn tension cho G7, ngoài bảng chord-scale nên cân nhắc điều gì?	["Giai \\u0111i\\u1ec7u \\u0111ang ch\\u01a1i v\\u00e0 h\\u1ee3p \\u00e2m \\u0111i sau (ch\\u1ee9c n\\u0103ng, voice leading)", "Ch\\u1ec9 c\\u1ea7n ch\\u1ecdn n\\u1ed1t c\\u00f3 t\\u00ean ch\\u1eef c\\u00e1i \\u0111\\u1eb9p nh\\u1ea5t", "Kh\\u00f4ng c\\u1ea7n c\\u00e2n nh\\u1eafc g\\u00ec th\\u00eam", "Lu\\u00f4n d\\u00f9ng c\\u00f9ng m\\u1ed9t tension cho m\\u1ecdi h\\u1ee3p \\u00e2m"]	exact	9	t	\N
L08-Q01	L08	voicing.shell	mcq	Trong basic shell/3-note frame của lesson, ba thành phần ưu tiên là gì?	["Root-3rd-7th", "Root-5th-9th", "3rd-5th-9th", "Root-2nd-5th"]	exact	1	t	\N
L08-Q02	L08	voicing.shell	mcq	Theo OMT Jazz Voicings, chord tone nào thường có thể lược bỏ an toàn nhất trong nhiều voicing?	["Root", "Third", "Fifth", "Seventh"]	exact	2	t	\N
L08-Q03	L08	voicing.shell	build	Nêu shell root–3rd–7th cho G7 bằng ba tên nốt.	null	rubric	3	t	\N
L08-Q04	L08	voicing.voice_leading	mcq	Nối hợp âm mượt (smooth voice leading) ưu tiên điều gì?	["M\\u1ed7i n\\u1ed1t di chuy\\u1ec3n c\\u00e0ng \\u00edt c\\u00e0ng t\\u1ed1t", "Lu\\u00f4n nh\\u1ea3y qu\\u00e3ng 5", "Lu\\u00f4n \\u0111\\u1ec3 n\\u1ed1t g\\u1ed1c \\u1edf tr\\u00ean c\\u00f9ng", "Lu\\u00f4n nh\\u00e2n \\u0111\\u00f4i qu\\u00e3ng 3"]	exact	4	t	\N
L08-Q05	L08	voicing.voice_leading	context	Trong G7 → Cmaj7, cách nối hai guide tone nào mượt nhất?	["B \\u0111\\u1ee9ng y\\u00ean; F h\\u1ea1 n\\u1eeda cung xu\\u1ed1ng E", "B nh\\u1ea3y l\\u00ean F; F \\u0111\\u1ee9ng y\\u00ean", "C\\u1ea3 hai n\\u1ed1t c\\u00f9ng nh\\u1ea3y l\\u00ean m\\u1ed9t qu\\u00e3ng t\\u00e1m", "B l\\u00ean C; F l\\u00ean G"]	exact	5	t	\N
L08-Q06	L08	voicing.shell	applied	Vì sao bài 'dựng đầy đủ G7' và bài 'tạo shell voicing G7' không dùng cùng rubric?	null	rubric	6	t	\N
L11-Q01	L11	function.progression	mcq	Vòng I–V–vi–IV trong C major gồm những hợp âm nào, theo đúng thứ tự?	["C-G-Am-F", "C-F-G-Am", "Am-F-C-G", "C-Am-F-G"]	exact	1	t	\N
L11-Q02	L11	function.progression	mcq	Vòng vi–IV–I–V trong C major gồm những hợp âm nào, theo đúng thứ tự?	["C-G-Am-F", "Am-F-C-G", "C-Am-F-G", "F-C-G-Am"]	exact	2	t	\N
L11-Q03	L11	function.progression	applied	Chuyển vòng I–V–vi–IV sang G major. Chọn vòng đúng.	["G-D-Em-C", "G-C-Em-D", "Em-C-G-D", "G-D-Bm-C"]	exact	3	t	\N
L11-Q04	L11	function.progression	active_recall	Viết vòng I–vi–IV–V trong C major bằng tên hợp âm, ngăn cách bằng dấu -.	null	exact	4	t	\N
L11-Q05	L11	chord.triad_build	build	Dựng hợp âm Em (bậc vi của G major) bằng tên nốt.	null	music_engine	5	t	\N
L11-Q06	L11	function.progression	mcq	Vì sao cùng một vòng I–V–vi–IV nghe 'giống nhau' dù chơi ở C major hay G major?	["V\\u00ec m\\u1ed7i h\\u1ee3p \\u00e2m v\\u1eabn \\u1edf c\\u00f9ng b\\u1eadc so v\\u1edbi n\\u1ed1t ch\\u1ee7, ch\\u1ec9 d\\u1eddi c\\u1ea3 v\\u00f2ng l\\u00ean ho\\u1eb7c xu\\u1ed1ng", "V\\u00ec t\\u00ean c\\u00e1c h\\u1ee3p \\u00e2m kh\\u00f4ng \\u0111\\u1ed5i khi \\u0111\\u1ed5i gi\\u1ecdng", "V\\u00ec hai gi\\u1ecdng c\\u00f3 c\\u00f9ng s\\u1ed1 d\\u1ea5u th\\u0103ng", "V\\u00ec ch\\u1ec9 c\\u00f3 b\\u1ed1n h\\u1ee3p \\u00e2m trong m\\u1ecdi gi\\u1ecdng"]	exact	6	t	\N
\.


--
-- Data for Name: lesson_blocks; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.lesson_blocks (id, lesson_id, "position", block_type, payload) FROM stdin;
L01-B01	L01	1	callout	{"title": "B\\u00e0i n\\u00e0y b\\u1eaft \\u0111\\u1ea7u t\\u1eeb con s\\u1ed1 0", "prompt": "B\\u1ea1n ch\\u01b0a c\\u1ea7n bi\\u1ebft \\u0111\\u1ecdc khu\\u00f4ng nh\\u1ea1c hay \\u00e2m giai. H\\u00e3y \\u0111i theo th\\u1ee9 t\\u1ef1: nh\\u00ecn b\\u00e0n ph\\u00edm \\u2192 \\u0111\\u1ebfm b\\u01b0\\u1edbc n\\u1eeda cung \\u2192 \\u0111\\u1ebfm t\\u00ean ch\\u1eef c\\u00e1i c\\u1ee7a qu\\u00e3ng \\u2192 d\\u1ef1ng h\\u1ee3p \\u00e2m ba n\\u1ed1t \\u2192 \\u0111\\u1ed5i n\\u1ed1t g\\u1ed1c \\u0111\\u1ec3 ki\\u1ec3m tra xem m\\u00ecnh \\u0111\\u00e3 hi\\u1ec3u nguy\\u00ean l\\u00fd hay ch\\u01b0a."}
L01-B01A	L01	2	piano	{"title": "\\u0110\\u00f4 \\u2013 R\\u00ea \\u2013 Mi ch\\u00ednh l\\u00e0 C \\u2013 D \\u2013 E", "prompt": "B\\u1ea3y ph\\u00edm tr\\u1eafng li\\u00ean ti\\u1ebfp b\\u1ea1n th\\u01b0\\u1eddng h\\u00e1t l\\u00e0 \\u0110\\u00f4 \\u2013 R\\u00ea \\u2013 Mi \\u2013 Fa \\u2013 Sol \\u2013 La \\u2013 Si. Nh\\u1ea1c qu\\u1ed1c t\\u1ebf vi\\u1ebft \\u0111\\u00fang b\\u1ea3y n\\u1ed1t \\u0111\\u00f3 b\\u1eb1ng ch\\u1eef c\\u00e1i: \\u0110\\u00f4 = C \\u00b7 R\\u00ea = D \\u00b7 Mi = E \\u00b7 Fa = F \\u00b7 Sol = G \\u00b7 La = A \\u00b7 Si = B. H\\u00e1t \\u201c\\u0110\\u00f4 R\\u00ea Mi\\u201d c\\u0169ng l\\u00e0 C D E. D\\u1ea5u th\\u0103ng (#) n\\u00e2ng n\\u1ed1t n\\u1eeda cung, d\\u1ea5u gi\\u00e1ng (b) h\\u1ea1 n\\u1ed1t n\\u1eeda cung: \\u0110\\u00f4 th\\u0103ng vi\\u1ebft l\\u00e0 C#, R\\u00ea gi\\u00e1ng vi\\u1ebft l\\u00e0 Db. \\u201cH\\u1ee3p \\u00e2m C\\u201d l\\u00e0 h\\u1ee3p \\u00e2m b\\u1eaft \\u0111\\u1ea7u t\\u1eeb n\\u1ed1t \\u0110\\u00f4; \\u201cDm\\u201d l\\u00e0 h\\u1ee3p \\u00e2m R\\u00ea th\\u1ee9. \\u1ede c\\u00e1c c\\u00e2u g\\u00f5 t\\u00ean n\\u1ed1t, b\\u1ea1n g\\u00f5 C D E hay \\u0110\\u00f4 R\\u00ea Mi \\u0111\\u1ec1u \\u0111\\u01b0\\u1ee3c ch\\u1ea5m.", "highlight": ["C", "D", "E", "F", "G", "A", "B"], "selection_mode": false, "show_octave_numbers": false}
L01-B02	L01	3	theory	{"title": "1. T\\u00ean n\\u1ed1t v\\u00e0 b\\u00e0n ph\\u00edm piano", "paragraphs": ["B\\u1ea3y t\\u00ean n\\u1ed1t c\\u01a1 b\\u1ea3n l\\u00e0 C, D, E, F, G, A, B. Sau B, chu\\u1ed7i l\\u1ea1i b\\u1eaft \\u0111\\u1ea7u t\\u1eeb C \\u1edf v\\u00f9ng cao h\\u01a1n.", "Tr\\u00ean piano, c\\u00e1c ph\\u00edm tr\\u1eafng mang c\\u00e1c t\\u00ean C\\u2013D\\u2013E\\u2013F\\u2013G\\u2013A\\u2013B. Ph\\u00edm \\u0111en n\\u1eb1m xen gi\\u1eefa ph\\u1ea7n l\\u1edbn c\\u00e1c c\\u1eb7p ph\\u00edm tr\\u1eafng.", "M\\u1ed9t n\\u1eeda cung l\\u00e0 m\\u1ed9t b\\u01b0\\u1edbc sang ph\\u00edm s\\u00e1t b\\u00ean c\\u1ea1nh. Khi \\u0111\\u1ebfm n\\u1eeda cung, ph\\u00edm xu\\u1ea5t ph\\u00e1t \\u0111\\u01b0\\u1ee3c t\\u00ednh l\\u00e0 0 v\\u00ec ta \\u0111ang \\u0111\\u1ebfm s\\u1ed1 b\\u01b0\\u1edbc nh\\u1ea3y: C = 0, C# = 1, D = 2. V\\u00ec v\\u1eady C\\u2192E \\u0111i b\\u1ed1n b\\u01b0\\u1edbc: C(0) \\u2192 C#(1) \\u2192 D(2) \\u2192 D#(3) \\u2192 E(4).", "Gi\\u1eefa E\\u2013F v\\u00e0 B\\u2013C kh\\u00f4ng c\\u00f3 ph\\u00edm \\u0111en. V\\u00ec v\\u1eady E\\u2192F v\\u00e0 B\\u2192C ch\\u1ec9 c\\u00e1ch nhau 1 n\\u1eeda cung. C\\u00e1c c\\u1eb7p ph\\u00edm tr\\u1eafng k\\u1ec1 nhau c\\u00f2n l\\u1ea1i C\\u2013D, D\\u2013E, F\\u2013G, G\\u2013A, A\\u2013B \\u0111\\u1ec1u c\\u00f3 m\\u1ed9t ph\\u00edm \\u0111en \\u1edf gi\\u1eefa n\\u00ean c\\u00e1ch nhau 2 n\\u1eeda cung, t\\u1ee9c 1 cung nguy\\u00ean.", "D\\u1ea5u # (th\\u0103ng) n\\u00e2ng n\\u1ed1t l\\u00ean 1 n\\u1eeda cung. D\\u1ea5u b ho\\u1eb7c \\u266d (gi\\u00e1ng) h\\u1ea1 n\\u1ed1t xu\\u1ed1ng 1 n\\u1eeda cung."]}
L01-B03	L01	4	piano	{"title": "Th\\u1eed ngay: \\u0111\\u1ebfm s\\u1ed1 b\\u01b0\\u1edbc ch\\u1ee9 kh\\u00f4ng \\u0111\\u1ebfm s\\u1ed1 ph\\u00edm", "prompt": "B\\u1ea5m t\\u1eebng c\\u1eb7p v\\u00e0 \\u0111\\u1ebfm b\\u01b0\\u1edbc nh\\u1ea3y: C\\u2192C# = 1; C\\u2192D = 2; E\\u2192F = 1; B\\u2192C = 1. H\\u00e3y nh\\u1edb: n\\u1ed1t \\u0111\\u1ea7u l\\u00e0 0 khi \\u0111\\u1ebfm n\\u1eeda cung.", "highlight": ["B", "C", "C#", "D", "E", "F"], "selection_mode": false, "show_octave_numbers": false}
L01-B04	L01	5	theory	{"title": "2. \\u0110\\u1ebfm s\\u1ed1 qu\\u00e3ng v\\u00e0 vi\\u1ebft \\u0111\\u00fang t\\u00ean n\\u1ed1t", "paragraphs": ["S\\u1ed1 qu\\u00e3ng \\u0111\\u01b0\\u1ee3c \\u0111\\u1ebfm b\\u1eb1ng s\\u1ed1 l\\u01b0\\u1ee3ng t\\u00ean ch\\u1eef c\\u00e1i v\\u00e0 n\\u1ed1t \\u0111\\u1ea7u \\u0111\\u01b0\\u1ee3c t\\u00ednh l\\u00e0 1. C\\u2192D l\\u00e0 qu\\u00e3ng 2 v\\u00ec c\\u00f3 C(1)\\u2013D(2). C\\u2192E l\\u00e0 qu\\u00e3ng 3 v\\u00ec c\\u00f3 C(1)\\u2013D(2)\\u2013E(3). C\\u2192G l\\u00e0 qu\\u00e3ng 5 v\\u00ec c\\u00f3 C(1)\\u2013D(2)\\u2013E(3)\\u2013F(4)\\u2013G(5).", "\\u0110\\u00e2y l\\u00e0 hai ki\\u1ec3u \\u0111\\u1ebfm kh\\u00e1c nhau: khi \\u0111\\u1ebfm t\\u00ean ch\\u1eef c\\u00e1i \\u0111\\u1ec3 bi\\u1ebft qu\\u00e3ng m\\u1ea5y, n\\u1ed1t \\u0111\\u1ea7u = 1; khi \\u0111\\u1ebfm n\\u1eeda cung tr\\u00ean piano \\u0111\\u1ec3 bi\\u1ebft kho\\u1ea3ng c\\u00e1ch \\u00e2m thanh, ph\\u00edm xu\\u1ea5t ph\\u00e1t = 0.", "M\\u1ed9t ph\\u00edm \\u0111en c\\u00f3 th\\u1ec3 c\\u00f3 hai t\\u00ean. Ph\\u00edm gi\\u1eefa C v\\u00e0 D c\\u00f3 th\\u1ec3 g\\u1ecdi l\\u00e0 C# ho\\u1eb7c Db. Hai t\\u00ean kh\\u00e1c nhau nh\\u01b0ng c\\u00f9ng cao \\u0111\\u1ed9 tr\\u00ean piano \\u0111\\u01b0\\u1ee3c g\\u1ecdi l\\u00e0 \\u0111\\u1ed3ng \\u00e2m (enharmonic).", "Khi vi\\u1ebft nh\\u1ea1c, ta kh\\u00f4ng ch\\u1ecdn t\\u00ean t\\u00f9y \\u00fd. C\\u00e1ch ch\\u1ecdn \\u0111\\u00fang t\\u00ean ch\\u1eef c\\u00e1i v\\u00e0 d\\u1ea5u h\\u00f3a \\u0111\\u01b0\\u1ee3c g\\u1ecdi l\\u00e0 spelling \\u2014 hi\\u1ec3u \\u0111\\u01a1n gi\\u1ea3n l\\u00e0 'vi\\u1ebft \\u0111\\u00fang t\\u00ean n\\u1ed1t'. Mu\\u1ed1n t\\u1ea1o qu\\u00e3ng 3 t\\u1eeb C, n\\u1ed1t tr\\u00ean ph\\u1ea3i thu\\u1ed9c h\\u1ecd E: E, Eb ho\\u1eb7c E#. D# c\\u00f3 th\\u1ec3 c\\u00f9ng cao \\u0111\\u1ed9 v\\u1edbi Eb nh\\u01b0ng thu\\u1ed9c h\\u1ecd D n\\u00ean C\\u2192D# kh\\u00f4ng \\u0111\\u01b0\\u1ee3c vi\\u1ebft nh\\u01b0 m\\u1ed9t qu\\u00e3ng 3.", "Quy t\\u1eafc ch\\u1eef c\\u00e1i n\\u00e0y c\\u0169ng chu\\u1ea9n b\\u1ecb cho h\\u1ee3p \\u00e2m ba n\\u1ed1t: g\\u1ed1c C d\\u00f9ng khung C\\u2013E\\u2013G; g\\u1ed1c D d\\u00f9ng D\\u2013F\\u2013A; g\\u1ed1c B d\\u00f9ng B\\u2013D\\u2013F. D\\u1ea5u h\\u00f3a s\\u1ebd \\u0111\\u01b0\\u1ee3c x\\u00e1c \\u0111\\u1ecbnh sau b\\u1eb1ng s\\u1ed1 n\\u1eeda cung."]}
L01-B05	L01	6	glossary	{"title": "3. N\\u0103m ch\\u1eef c\\u00e1i m\\u00f4 t\\u1ea3 ch\\u1ea5t l\\u01b0\\u1ee3ng qu\\u00e3ng", "kicker": "K\\u00fd hi\\u1ec7u qu\\u00e3ng", "intro": "Sau khi bi\\u1ebft con s\\u1ed1 c\\u1ee7a qu\\u00e3ng, ta c\\u1ea7n m\\u00f4 t\\u1ea3 k\\u00edch th\\u01b0\\u1edbc ch\\u00ednh x\\u00e1c c\\u1ee7a n\\u00f3. \\u00c2m nh\\u1ea1c chia c\\u00e1c s\\u1ed1 qu\\u00e3ng th\\u00e0nh hai h\\u1ecd. H\\u1ecd 1\\u20134\\u20135\\u20138 d\\u00f9ng m\\u1ed9t k\\u00edch th\\u01b0\\u1edbc chu\\u1ea9n g\\u1ecdi l\\u00e0 Perfect (P). H\\u1ecd 2\\u20133\\u20136\\u20137 c\\u00f3 hai k\\u00edch th\\u01b0\\u1edbc chu\\u1ea9n li\\u1ec1n nhau: Minor (m) nh\\u1ecf h\\u01a1n v\\u00e0 Major (M) l\\u1edbn h\\u01a1n \\u0111\\u00fang 1 n\\u1eeda cung. T\\u00ean Major/Minor tr\\u01b0\\u1edbc h\\u1ebft n\\u00f3i v\\u1ec1 k\\u00edch th\\u01b0\\u1edbc; c\\u1ea3m gi\\u00e1c s\\u00e1ng/t\\u1ed1i ch\\u1ec9 l\\u00e0 g\\u1ee3i \\u00fd khi nghe, \\u0111\\u1eb7c bi\\u1ec7t r\\u00f5 v\\u1edbi qu\\u00e3ng 3, ch\\u1ee9 kh\\u00f4ng ph\\u1ea3i \\u0111\\u1ecbnh ngh\\u0129a tuy\\u1ec7t \\u0111\\u1ed1i.", "spectrums": [{"label": "Nh\\u00f3m qu\\u00e3ng 1, 4, 5, 8", "text": "d (Gi\\u1ea3m: \\u22121 n\\u1eeda cung) \\u2190 P (\\u0110\\u00fang \\u00b7 chu\\u1ea9n) \\u2192 A (T\\u0103ng: +1 n\\u1eeda cung)"}, {"label": "Nh\\u00f3m qu\\u00e3ng 2, 3, 6, 7", "text": "d (Gi\\u1ea3m: th\\u1ea5p h\\u01a1n m 1 n\\u1eeda cung) \\u2190 m (Th\\u1ee9) \\u2194 M (Tr\\u01b0\\u1edfng) \\u2192 A (T\\u0103ng: cao h\\u01a1n M 1 n\\u1eeda cung)"}], "terms": [{"symbol": "P", "term": "Perfect \\u00b7 \\u0111\\u00fang", "definition": "D\\u00f9ng cho qu\\u00e3ng 1, 4, 5 v\\u00e0 8 \\u1edf k\\u00edch th\\u01b0\\u1edbc chu\\u1ea9n c\\u1ee7a ch\\u00fang. Nh\\u00f3m n\\u00e0y kh\\u00f4ng c\\u00f3 Major hay Minor. N\\u1ebfu gi\\u1eef nguy\\u00ean s\\u1ed1 qu\\u00e3ng nh\\u01b0ng r\\u1ed9ng h\\u01a1n P 1 n\\u1eeda cung th\\u00ec th\\u00e0nh A; h\\u1eb9p h\\u01a1n P 1 n\\u1eeda cung th\\u00ec th\\u00e0nh d.", "example": "C\\u2192G = P5 = 7 n\\u1eeda cung"}, {"symbol": "M", "term": "Major \\u00b7 tr\\u01b0\\u1edfng \\u00b7 c\\u1ee1 l\\u1edbn", "definition": "D\\u00f9ng cho qu\\u00e3ng 2, 3, 6 v\\u00e0 7 \\u1edf k\\u00edch th\\u01b0\\u1edbc l\\u1edbn h\\u01a1n trong c\\u1eb7p chu\\u1ea9n M/m. V\\u1edbi c\\u00f9ng s\\u1ed1 qu\\u00e3ng, M r\\u1ed9ng h\\u01a1n m \\u0111\\u00fang 1 n\\u1eeda cung.", "example": "C\\u2192E = M3 = 4 n\\u1eeda cung"}, {"symbol": "m", "term": "Minor \\u00b7 th\\u1ee9 \\u00b7 c\\u1ee1 nh\\u1ecf", "definition": "D\\u00f9ng cho qu\\u00e3ng 2, 3, 6 v\\u00e0 7 \\u1edf k\\u00edch th\\u01b0\\u1edbc nh\\u1ecf h\\u01a1n trong c\\u1eb7p chu\\u1ea9n M/m. V\\u1edbi c\\u00f9ng s\\u1ed1 qu\\u00e3ng, m h\\u1eb9p h\\u01a1n M \\u0111\\u00fang 1 n\\u1eeda cung.", "example": "C\\u2192Eb = m3 = 3 n\\u1eeda cung"}, {"symbol": "A", "term": "Augmented \\u00b7 t\\u0103ng", "definition": "Gi\\u1eef nguy\\u00ean t\\u00ean ch\\u1eef c\\u00e1i v\\u00e0 s\\u1ed1 qu\\u00e3ng, r\\u1ed3i k\\u00e9o r\\u1ed9ng th\\u00eam 1 n\\u1eeda cung v\\u01b0\\u1ee3t kh\\u1ecfi k\\u00edch th\\u01b0\\u1edbc chu\\u1ea9n l\\u1edbn nh\\u1ea5t: P \\u0111\\u1ed1i v\\u1edbi nh\\u00f3m 1\\u20134\\u20135\\u20138 ho\\u1eb7c M \\u0111\\u1ed1i v\\u1edbi nh\\u00f3m 2\\u20133\\u20136\\u20137.", "example": "C\\u2192G l\\u00e0 P5 (7); gi\\u1eef ch\\u1eef G v\\u00e0 n\\u00e2ng th\\u00e0nh G# th\\u00ec C\\u2192G# = A5 (8). Kh\\u00f4ng vi\\u1ebft Ab v\\u00ec \\u0111\\u1ed5i sang ch\\u1eef A s\\u1ebd th\\u00e0nh qu\\u00e3ng 6."}, {"symbol": "d", "term": "Diminished \\u00b7 gi\\u1ea3m", "definition": "Gi\\u1eef nguy\\u00ean t\\u00ean ch\\u1eef c\\u00e1i v\\u00e0 s\\u1ed1 qu\\u00e3ng, r\\u1ed3i \\u00e9p h\\u1eb9p xu\\u1ed1ng 1 n\\u1eeda cung d\\u01b0\\u1edbi k\\u00edch th\\u01b0\\u1edbc chu\\u1ea9n nh\\u1ecf nh\\u1ea5t: P \\u0111\\u1ed1i v\\u1edbi nh\\u00f3m 1\\u20134\\u20135\\u20138 ho\\u1eb7c m \\u0111\\u1ed1i v\\u1edbi nh\\u00f3m 2\\u20133\\u20136\\u20137.", "example": "C\\u2192G l\\u00e0 P5 (7); gi\\u1eef ch\\u1eef G v\\u00e0 h\\u1ea1 th\\u00e0nh Gb th\\u00ec C\\u2192Gb = d5 (6)."}]}
L01-B06	L01	7	interval_explorer	{"title": "4. Kh\\u00e1m ph\\u00e1 M3, m3, P5 v\\u00e0 d5 tr\\u00ean 12 n\\u1ed1t g\\u1ed1c", "prompt": "M\\u1eb7c \\u0111\\u1ecbnh b\\u1eaft \\u0111\\u1ea7u t\\u1eeb C. H\\u00e3y \\u0111\\u1ed5i n\\u1ed1t g\\u1ed1c v\\u00e0 ch\\u1ecdn m\\u1ed9t lo\\u1ea1i qu\\u00e3ng; t\\u00ean n\\u1ed1t, b\\u00e0n ph\\u00edm, khu\\u00f4ng nh\\u1ea1c v\\u00e0 \\u00e2m thanh s\\u1ebd \\u0111\\u1ed5i c\\u00f9ng nhau.", "intervals": ["M3", "m3", "P5", "d5"], "default_root": "C"}
L01-BCP1	L01	8	checkpoint	{"title": "\\u0110\\u1ecdc m\\u1ed9t qu\\u00e3ng m\\u1edbi", "exercise_id": "L01-Q01", "note": "\\u0110\\u1eebng d\\u1ef1a v\\u00e0o v\\u00ed d\\u1ee5 C \\u1edf ph\\u1ea7n tr\\u00ean. H\\u00e3y \\u0111\\u1ebfm ch\\u1eef c\\u00e1i tr\\u01b0\\u1edbc r\\u1ed3i \\u0111\\u1ebfm s\\u1ed1 b\\u01b0\\u1edbc n\\u1eeda cung.", "random_practice": "interval"}
L04-B03	L04	3	theory	{"title": "2. X\\u00e2y ii\\u2013V\\u2013I trong C major", "paragraphs": ["C major c\\u00f3 c\\u00e1c b\\u1eadc C(1), D(2), E(3), F(4), G(5), A(6), B(7). Seventh chord tr\\u00ean b\\u1eadc 2 l\\u00e0 Dm7, tr\\u00ean b\\u1eadc 5 l\\u00e0 G7, v\\u00e0 tr\\u00ean b\\u1eadc 1 l\\u00e0 Cmaj7.", "V\\u00ec v\\u1eady ii7\\u2013V7\\u2013Imaj7 trong C major \\u0111\\u01b0\\u1ee3c vi\\u1ebft Dm7 \\u2192 G7 \\u2192 Cmaj7."]}
L04-B04	L04	4	progression	{"title": "3. ii\\u2013V\\u2013I in C", "prompt": "Dm7 \\u2192 G7 \\u2192 Cmaj7", "key": "C", "numerals": ["ii7", "V7", "Imaj7"]}
L04-BCP1	L04	5	checkpoint	{"title": "Nh\\u1eadn di\\u1ec7n ii\\u2013V\\u2013I", "exercise_id": "L04-Q01", "note": "H\\u00e3y \\u0111\\u1ecdc ii = b\\u1eadc 2, V = b\\u1eadc 5, I = b\\u1eadc 1 tr\\u01b0\\u1edbc khi ch\\u1ecdn."}
L01-B08	L01	9	theory	{"title": "5. H\\u1ee3p \\u00e2m ba n\\u1ed1t: d\\u1ef1ng b\\u1eb1ng hai b\\u01b0\\u1edbc", "paragraphs": ["M\\u1ed9t triad (h\\u1ee3p \\u00e2m ba n\\u1ed1t) g\\u1ed3m n\\u1ed1t g\\u1ed1c, m\\u1ed9t n\\u1ed1t thu\\u1ed9c h\\u1ecd ch\\u1eef c\\u00e1i th\\u1ee9 ba v\\u00e0 m\\u1ed9t n\\u1ed1t thu\\u1ed9c h\\u1ecd ch\\u1eef c\\u00e1i th\\u1ee9 n\\u0103m.", "B\\u01b0\\u1edbc 1 \\u2014 Ch\\u1ecdn \\u0111\\u00fang khung ch\\u1eef c\\u00e1i 1\\u20133\\u20135: b\\u1eaft \\u0111\\u1ea7u t\\u1eeb n\\u1ed1t g\\u1ed1c r\\u1ed3i b\\u1ecf qua m\\u1ed9t ch\\u1eef c\\u00e1i m\\u1ed7i l\\u1ea7n. C cho C\\u2013E\\u2013G; D cho D\\u2013F\\u2013A; E cho E\\u2013G\\u2013B. \\u0110\\u00e2y m\\u1edbi l\\u00e0 khung spelling, ch\\u01b0a quy\\u1ebft \\u0111\\u1ecbnh d\\u1ea5u # hay b; \\u1edf b\\u01b0\\u1edbc n\\u00e0y b\\u1ea1n ch\\u01b0a c\\u1ea7n bi\\u1ebft \\u00e2m giai.", "B\\u01b0\\u1edbc 2 \\u2014 \\u0110\\u1ebfm n\\u1eeda cung t\\u1eeb root \\u0111\\u1ec3 \\u0111\\u1eb7t d\\u1ea5u h\\u00f3a: Major = M3 + P5; Minor = m3 + P5; Diminished = m3 + d5. Nh\\u1edd v\\u1eady ng\\u01b0\\u1eddi h\\u1ecdc c\\u00f3 th\\u1ec3 d\\u1ef1ng h\\u1ee3p \\u00e2m \\u1edf b\\u1ea5t k\\u1ef3 n\\u1ed1t g\\u1ed1c n\\u00e0o thay v\\u00ec h\\u1ecdc thu\\u1ed9c ri\\u00eang C.", "V\\u00ed d\\u1ee5 g\\u1ed1c D: khung ch\\u1eef c\\u00e1i l\\u00e0 D\\u2013F\\u2013A. D major c\\u1ea7n M3 n\\u00ean F ph\\u1ea3i n\\u00e2ng th\\u00e0nh F#: D\\u2013F#\\u2013A. D minor c\\u1ea7n m3 n\\u00ean gi\\u1eef F t\\u1ef1 nhi\\u00ean: D\\u2013F\\u2013A."]}
L01-B09	L01	10	triad_explorer	{"title": "6. D\\u1ef1ng triad tr\\u00ean b\\u1ea5t k\\u1ef3 n\\u1ed1t g\\u1ed1c n\\u00e0o", "prompt": "\\u0110\\u1ed5i n\\u1ed1t g\\u1ed1c \\u0111\\u1ec3 xem hai b\\u01b0\\u1edbc d\\u1ef1ng h\\u1ee3p \\u00e2m t\\u1ef1 c\\u1eadp nh\\u1eadt. Major v\\u00e0 Minor l\\u00e0 tr\\u1ecdng t\\u00e2m c\\u1ee7a 24 gi\\u1ecdng; Diminished v\\u00e0 Augmented gi\\u00fap b\\u1ea1n hi\\u1ec3u d5/A5.", "default_root": "C", "qualities": ["major", "minor", "diminished", "augmented"], "show_two_step": true, "note": "d5 t\\u1ea1o Diminished triad: m3 + d5 = 1\\u2013\\u266d3\\u2013\\u266d5. N\\u1ebfu d\\u00f9ng A5 c\\u00f9ng M3, ta c\\u00f3 Augmented triad: M3 + A5 = 1\\u20133\\u2013#5."}
L01-BCP2	L01	11	checkpoint	{"title": "D\\u1ef1ng h\\u1ee3p \\u00e2m \\u1edf n\\u1ed1t g\\u1ed1c kh\\u00e1c C", "exercise_id": "L01-Q02", "note": "Nh\\u1eadp ba t\\u00ean n\\u1ed1t, ng\\u0103n c\\u00e1ch b\\u1eb1ng d\\u1ea5u -, kho\\u1ea3ng tr\\u1eafng ho\\u1eb7c d\\u1ea5u ph\\u1ea9y. Ph\\u1ea7n g\\u1ee3i \\u00fd ch\\u1ec9 m\\u00f4 t\\u1ea3 \\u0111\\u1ecbnh d\\u1ea1ng, kh\\u00f4ng ch\\u1ee9a \\u0111\\u00e1p \\u00e1n.", "random_practice": "triad"}
L01-B10	L01	12	triad_notation_explorer	{"title": "7. So s\\u00e1nh ch\\u1ea5t l\\u01b0\\u1ee3ng h\\u1ee3p \\u00e2m b\\u1eb1ng c\\u00f9ng m\\u1ed9t n\\u1ed1t g\\u1ed1c", "prompt": "\\u0110\\u1ed5i n\\u1ed1t g\\u1ed1c r\\u1ed3i so s\\u00e1nh Major, Minor, Diminished v\\u00e0 Augmented. Piano v\\u00e0 k\\u00fd \\u00e2m d\\u00f9ng c\\u00f9ng n\\u1ed1t g\\u1ed1c \\u0111ang ch\\u1ecdn.", "default_root": "C"}
L01-B11	L01	13	triad_audio_explorer	{"title": "8. Nghe s\\u1ef1 thay \\u0111\\u1ed5i khi gi\\u1eef nguy\\u00ean n\\u1ed1t g\\u1ed1c", "prompt": "Nghe Major \\u2192 Minor \\u2192 Diminished \\u2192 Augmented tr\\u00ean c\\u00f9ng root. M\\u1ee5c ti\\u00eau l\\u00e0 n\\u1ed1i c\\u00f4ng th\\u1ee9c qu\\u00e3ng v\\u1edbi \\u00e2m thanh, kh\\u00f4ng b\\u1eaft bu\\u1ed9c m\\u00f4 t\\u1ea3 c\\u1ea3m x\\u00fac.", "default_root": "C"}
L01-B12	L01	14	key_overview	{"title": "9. T\\u1ed5ng quan 24 gi\\u1ecdng \\u00b7 12 tr\\u01b0\\u1edfng & 12 th\\u1ee9", "prompt": "Trong B\\u00e0i 1, ta ch\\u1ec9 nh\\u00ecn tonic triad (h\\u1ee3p \\u00e2m ch\\u1ee7) \\u0111\\u1ea1i di\\u1ec7n cho m\\u1ed7i key. Kh\\u00e1i ni\\u1ec7m gi\\u1ecdng/\\u00e2m giai \\u0111\\u1ea7y \\u0111\\u1ee7 s\\u1ebd \\u0111\\u01b0\\u1ee3c h\\u1ecdc \\u1edf B\\u00e0i 2. H\\u1ecdc theo 3 c\\u1ea5p \\u0111\\u1ed9 \\u0111\\u1ec3 kh\\u00f4ng b\\u1ecb ng\\u1ee3p.", "tiers": ["tier-1", "tier-2", "tier-3"]}
L01-BSTAC	L01	15	compose_link	{"status": "draft", "title": "D\\u00f9ng v\\u00e0o s\\u00e1ng t\\u00e1c", "goals": ["A"], "items": ["H\\u1ee3p \\u00e2m tr\\u01b0\\u1edfng v\\u00e0 th\\u1ee9 l\\u00e0 'g\\u1ea1ch' \\u0111\\u1ea7u ti\\u00ean c\\u1ee7a m\\u1ecdi v\\u00f2ng h\\u1ee3p \\u00e2m. Th\\u1eed gh\\u00e9p 4 h\\u1ee3p \\u00e2m tr\\u00ean ph\\u00edm tr\\u1eafng, m\\u1ed7i h\\u1ee3p \\u00e2m 1 \\u00f4: C \\u2013 Am \\u2013 F \\u2013 G.", "H\\u1ee3p \\u00e2m gi\\u1ea3m (v\\u00ed d\\u1ee5 Bdim) nghe c\\u0103ng; \\u0111\\u1eb7t n\\u00f3 ngay tr\\u01b0\\u1edbc C \\u0111\\u1ec3 nghe n\\u00f3 'mu\\u1ed1n' \\u0111i v\\u1ec1 \\u0111\\u00e2u.", "M\\u1ee9c \\u0111\\u1ed9 l\\u1ea1 0: m\\u1ecdi h\\u1ee3p \\u00e2m trong b\\u00e0i n\\u00e0y \\u0111\\u1ec1u n\\u1eb1m trong gi\\u1ecdng C tr\\u01b0\\u1edfng."]}
L01-BTHE	L01	16	theory	{"status": "draft", "title": "Th\\u1ebb \\u00f4n t\\u1ef1 di\\u1ec5n \\u0111\\u1ea1t (nh\\u00e1p, ch\\u1edd \\u0110\\u1ea1t duy\\u1ec7t)", "items": ["M\\u1eb7t tr\\u01b0\\u1edbc: F# v\\u00e0 Gb c\\u00f3 th\\u1ec3 l\\u00e0 c\\u00f9ng m\\u1ed9t ph\\u00edm \\u0111\\u00e0n. V\\u00ec sao v\\u1eabn ph\\u1ea3i ch\\u1ecdn \\u0111\\u00fang m\\u1ed9t t\\u00ean? T\\u1ef1 gi\\u1ea3i th\\u00edch b\\u1eb1ng l\\u1eddi c\\u1ee7a b\\u1ea1n, c\\u00f3 v\\u00ed d\\u1ee5. \\u00b7 \\u0110\\u00e1p \\u00e1n: C\\u00f9ng cao \\u0111\\u1ed9 nh\\u01b0ng t\\u00ean n\\u1ed1t do qu\\u00e3ng v\\u00e0 khung ch\\u1eef c\\u00e1i quy\\u1ebft \\u0111\\u1ecbnh. V\\u00ed d\\u1ee5 qu\\u00e3ng 3 tr\\u01b0\\u1edfng tr\\u00ean D ph\\u1ea3i l\\u00e0 F# (D\\u2013E\\u2013F l\\u00e0 ba t\\u00ean ch\\u1eef c\\u00e1i); vi\\u1ebft Gb th\\u00ec th\\u00e0nh qu\\u00e3ng 4 gi\\u1ea3m."]}
L01-B13	L01	17	summary	{"title": "10. T\\u00f3m t\\u1eaft tr\\u01b0\\u1edbc khi l\\u00e0m quiz", "items": ["\\u0110\\u1ebfm s\\u1ed1 qu\\u00e3ng: n\\u1ed1t \\u0111\\u1ea7u = 1. \\u0110\\u1ebfm n\\u1eeda cung tr\\u00ean piano: ph\\u00edm xu\\u1ea5t ph\\u00e1t = 0.", "E\\u2013F v\\u00e0 B\\u2013C kh\\u00f4ng c\\u00f3 ph\\u00edm \\u0111en \\u1edf gi\\u1eefa n\\u00ean c\\u00e1ch nhau 1 n\\u1eeda cung; c\\u00e1c c\\u1eb7p ph\\u00edm tr\\u1eafng k\\u1ec1 nhau c\\u00f2n l\\u1ea1i c\\u00e1ch nhau 2 n\\u1eeda cung.", "Nh\\u00f3m 1\\u20134\\u20135\\u20138 d\\u00f9ng P l\\u00e0m k\\u00edch th\\u01b0\\u1edbc chu\\u1ea9n; nh\\u00f3m 2\\u20133\\u20136\\u20137 d\\u00f9ng c\\u1eb7p m/M. A r\\u1ed9ng h\\u01a1n chu\\u1ea9n 1 n\\u1eeda cung; d h\\u1eb9p h\\u01a1n chu\\u1ea9n nh\\u1ecf nh\\u1ea5t 1 n\\u1eeda cung.", "B\\u1ed1n qu\\u00e3ng tr\\u1ecdng t\\u00e2m: M3 = 4, m3 = 3, P5 = 7, d5 = 6 n\\u1eeda cung. A5 = 8 n\\u1eeda cung d\\u00f9ng \\u0111\\u1ec3 hi\\u1ec3u augmented triad.", "Triad d\\u1ef1ng theo hai b\\u01b0\\u1edbc: ch\\u1ecdn \\u0111\\u00fang khung ch\\u1eef c\\u00e1i 1\\u20133\\u20135 r\\u1ed3i d\\u00f9ng M3/m3/P5/d5/A5 \\u0111\\u1ec3 \\u0111\\u1eb7t d\\u1ea5u h\\u00f3a.", "Major = M3 + P5; Minor = m3 + P5; Diminished = m3 + d5; Augmented = M3 + A5.", "Sau khi hi\\u1ec3u b\\u1eb1ng C, h\\u00e3y \\u0111\\u1ed5i root v\\u00e0 luy\\u1ec7n h\\u1ee3p \\u00e2m ch\\u1ee7 c\\u1ee7a 12 gi\\u1ecdng tr\\u01b0\\u1edfng + 12 gi\\u1ecdng th\\u1ee9 theo ba c\\u1ea5p \\u0111\\u1ed9."]}
L02-B01	L02	1	callout	{"title": "Tr\\u01b0\\u1edbc khi h\\u1ecdc seventh chord", "prompt": "B\\u00e0i n\\u00e0y d\\u00f9ng c\\u00e1c kh\\u00e1i ni\\u1ec7m \\u0111\\u00e3 h\\u1ecdc \\u1edf b\\u00e0i \\u0111\\u1ea7u ti\\u00ean: n\\u1eeda cung, c\\u00f4ng th\\u1ee9c b\\u1eadc v\\u00e0 triad. N\\u1ebfu k\\u00fd hi\\u1ec7u 1\\u20133\\u20135 c\\u00f2n l\\u1ea1, h\\u00e3y \\u00f4n l\\u1ea1i b\\u00e0i \\u0111\\u1ea7u ti\\u00ean tr\\u01b0\\u1edbc."}
L04-B05	L04	6	notation	{"title": "4. Guide tones c\\u1ee7a G7 gi\\u1ea3i v\\u1ec1 Cmaj7", "groups": [{"label": "G7 guide tones \\u00b7 B\\u2013F", "notes": ["B3", "F4"]}, {"label": "Cmaj7 target \\u00b7 B\\u2013E", "notes": ["B3", "E4"]}], "caption": "M\\u1ed9t \\u0111\\u01b0\\u1eddng gi\\u1eef B l\\u00e0m common tone; \\u0111\\u01b0\\u1eddng c\\u00f2n l\\u1ea1i \\u0111i F xu\\u1ed1ng E m\\u1ed9t n\\u1eeda cung."}
L02-B02	L02	2	theory	{"title": "1. \\u00c2m giai tr\\u01b0\\u1edfng l\\u00e0 m\\u1ed9t chu\\u1ed7i 7 b\\u1eadc", "paragraphs": ["Major scale c\\u00f3 b\\u1ea3y t\\u00ean n\\u1ed1t kh\\u00e1c nhau tr\\u01b0\\u1edbc khi l\\u1eb7p l\\u1ea1i tonic \\u1edf qu\\u00e3ng t\\u00e1m. Ta g\\u1ecdi ch\\u00fang l\\u00e0 b\\u1eadc 1 \\u0111\\u1ebfn b\\u1eadc 7. Tonic l\\u00e0 b\\u1eadc 1 v\\u00e0 l\\u00e0 n\\u1ed1t l\\u00e0m \\u0111i\\u1ec3m quy chi\\u1ebfu c\\u1ee7a scale/key.", "Whole step (cung nguy\\u00ean) = 2 n\\u1eeda cung; half step (n\\u1eeda cung) = 1 n\\u1eeda cung. M\\u1eabu kho\\u1ea3ng c\\u00e1ch \\u0111i l\\u00ean c\\u1ee7a major scale l\\u00e0: whole\\u2013whole\\u2013half\\u2013whole\\u2013whole\\u2013whole\\u2013half, hay 2\\u20132\\u20131\\u20132\\u20132\\u20132\\u20131 n\\u1eeda cung. Vi\\u1ebft \\u0111\\u00fang scale c\\u00f2n ph\\u1ea3i gi\\u1eef \\u0111\\u00fang th\\u1ee9 t\\u1ef1 ch\\u1eef c\\u00e1i.", "V\\u00ed d\\u1ee5 G major: G\\u2013A\\u2013B\\u2013C\\u2013D\\u2013E\\u2013F#. F ph\\u1ea3i \\u0111\\u01b0\\u1ee3c n\\u00e2ng th\\u00e0nh F# \\u0111\\u1ec3 gi\\u1eef m\\u1eabu kho\\u1ea3ng c\\u00e1ch major scale."]}
L02-B03	L02	3	notation	{"title": "2. G major tr\\u00ean khu\\u00f4ng", "groups": [{"label": "1 \\u00b7 G", "notes": ["G4"]}, {"label": "2 \\u00b7 A", "notes": ["A4"]}, {"label": "3 \\u00b7 B", "notes": ["B4"]}, {"label": "4 \\u00b7 C", "notes": ["C5"]}, {"label": "5 \\u00b7 D", "notes": ["D5"]}, {"label": "6 \\u00b7 E", "notes": ["E5"]}, {"label": "7 \\u00b7 F#", "notes": ["F#5"]}], "caption": "M\\u1ed7i b\\u1eadc d\\u00f9ng m\\u1ed9t ch\\u1eef c\\u00e1i kh\\u00e1c nhau; v\\u00ec v\\u1eady G major d\\u00f9ng F#, kh\\u00f4ng vi\\u1ebft Gb."}
L02-BCP1	L02	4	checkpoint	{"title": "D\\u1ef1ng \\u00e2m giai tr\\u01b0\\u1edfng (major scale)", "exercise_id": "L02-Q01", "note": "G\\u00f5 7 n\\u1ed1t \\u0111i l\\u00ean, kh\\u00f4ng l\\u1eb7p G \\u1edf cu\\u1ed1i."}
L02-B04	L02	5	theory	{"title": "3. T\\u1eeb triad \\u0111\\u1ebfn seventh chord", "paragraphs": ["Seventh chord th\\u00eam m\\u1ed9t n\\u1ed1t qu\\u00e3ng b\\u1ea3y v\\u00e0o c\\u1ea5u tr\\u00fac 1\\u20133\\u20135, t\\u1ea1o frame 1\\u20133\\u20135\\u20137.", "N\\u1ebfu ta ch\\u1ed3ng c\\u00e1c qu\\u00e3ng ba tr\\u00ean t\\u1eebng b\\u1eadc c\\u1ee7a major scale, c\\u00e1c ch\\u1ea5t l\\u01b0\\u1ee3ng seventh chord t\\u1ea1o th\\u00e0nh m\\u1eabu Imaj7, ii7, iii7, IVmaj7, V7, vi7, vii\\u00f87."]}
L02-B05	L02	6	glossary	{"title": "4. Gi\\u1ea3i m\\u00e3 maj7, m7, 7, \\u00f87 v\\u00e0 s\\u1ed1 La M\\u00e3", "terms": [{"symbol": "maj7", "term": "Major seventh chord", "definition": "Major triad + major seventh t\\u00ednh t\\u1eeb root.", "example": "Cmaj7 = C\\u2013E\\u2013G\\u2013B"}, {"symbol": "m7", "term": "Minor seventh chord", "definition": "Minor triad + minor seventh.", "example": "Dm7 = D\\u2013F\\u2013A\\u2013C"}, {"symbol": "7", "term": "Dominant seventh quality", "definition": "Major triad + minor seventh. Khi vi\\u1ebft G7, s\\u1ed1 7 kh\\u00f4ng c\\u00f3 'maj' n\\u00ean seventh m\\u1eb7c \\u0111\\u1ecbnh l\\u00e0 minor trong k\\u00fd hi\\u1ec7u n\\u00e0y.", "example": "G7 = G\\u2013B\\u2013D\\u2013F"}, {"symbol": "\\u00f87 / m7\\u266d5", "term": "Half-diminished seventh", "definition": "Diminished triad + minor seventh; hai c\\u00e1ch k\\u00fd hi\\u1ec7u th\\u01b0\\u1eddng g\\u1eb7p l\\u00e0 \\u00f87 ho\\u1eb7c m7\\u266d5.", "example": "Bm7\\u266d5 = B\\u2013D\\u2013F\\u2013A"}, {"symbol": "I, ii, V", "term": "Roman numeral", "definition": "S\\u1ed1 La M\\u00e3 cho bi\\u1ebft b\\u1eadc c\\u1ee7a h\\u1ee3p \\u00e2m trong key. Ch\\u1eef hoa th\\u01b0\\u1eddng bi\\u1ec3u th\\u1ecb ch\\u1ea5t l\\u01b0\\u1ee3ng major; ch\\u1eef th\\u01b0\\u1eddng bi\\u1ec3u th\\u1ecb minor/diminished theo quy \\u01b0\\u1edbc c\\u1ee7a b\\u00e0i.", "example": "Trong C major: ii7 = Dm7, V7 = G7"}, {"symbol": "Key", "term": "Gi\\u1ecdng / trung t\\u00e2m \\u0111i\\u1ec7u t\\u00ednh", "definition": "Ng\\u1eef c\\u1ea3nh trong \\u0111\\u00f3 m\\u1ed9t n\\u1ed1t/h\\u1ee3p \\u00e2m tonic l\\u00e0m \\u0111i\\u1ec3m quy chi\\u1ebfu. Khi n\\u00f3i \\u2018trong C major\\u2019, C l\\u00e0 tonic v\\u00e0 c\\u00e1c b\\u1eadc/ch\\u1ee9c n\\u0103ng \\u0111\\u01b0\\u1ee3c t\\u00ednh theo ng\\u1eef c\\u1ea3nh \\u0111\\u00f3.", "example": "Key C major: C l\\u00e0 b\\u1eadc I"}]}
L02-B06	L02	7	piano	{"title": "5. Nghe b\\u1ed1n m\\u00e0u seventh chord", "prompt": "B\\u1ea5m c\\u00e1c n\\u1ed1t c\\u1ee7a Cmaj7, Dm7, G7 v\\u00e0 Bm7b5. Ch\\u01b0a c\\u1ea7n ph\\u00e2n bi\\u1ec7t ho\\u00e0n to\\u00e0n b\\u1eb1ng tai; m\\u1ee5c ti\\u00eau l\\u00e0 n\\u1ed1i chord symbol v\\u1edbi t\\u1eadp n\\u1ed1t.", "highlight": ["C", "D", "E", "F", "G", "A", "B"], "selection_mode": true}
L02-BCP2	L02	8	checkpoint	{"title": "G\\u1ecdi t\\u00ean b\\u1eadc b\\u1eb1ng s\\u1ed1 La M\\u00e3", "exercise_id": "L02-Q03", "note": "Trong C major, h\\u00e3y t\\u00ecm b\\u1eadc c\\u1ee7a Dm7 tr\\u01b0\\u1edbc r\\u1ed3i m\\u1edbi ch\\u1ecdn k\\u00fd hi\\u1ec7u."}
L02-B07	L02	9	audio	{"title": "6. Nghe Cmaj7 v\\u00e0 G7", "prompt": "Nghe t\\u1eebng chord r\\u1ed3i ch\\u00fa \\u00fd: Cmaj7 \\u1ed5n \\u0111\\u1ecbnh h\\u01a1n trong C major, c\\u00f2n G7 c\\u00f3 xu h\\u01b0\\u1edbng mu\\u1ed1n \\u0111i v\\u1ec1 C.", "chords": ["Cmaj7", "G7"], "key": "C", "numerals": ["Imaj7", "V7"]}
L02-BSTAC	L02	10	compose_link	{"status": "draft", "title": "D\\u00f9ng v\\u00e0o s\\u00e1ng t\\u00e1c", "goals": ["A"], "items": ["Thay h\\u1ee3p \\u00e2m ba b\\u1eb1ng h\\u1ee3p \\u00e2m b\\u1ea3y c\\u00f9ng b\\u1eadc cho m\\u00e0u m\\u1ec1m h\\u01a1n: Cmaj7 \\u2013 Am7 \\u2013 Dm7 \\u2013 G7.", "G7 l\\u00e0 h\\u1ee3p \\u00e2m b\\u1ea3y \\u00e1t duy nh\\u1ea5t trong gi\\u1ecdng C tr\\u01b0\\u1edfng, n\\u00ean n\\u00f3 k\\u00e9o v\\u1ec1 C r\\u00f5 nh\\u1ea5t."]}
L02-BVD	L02	11	audio	{"status": "draft", "title": "Nghe v\\u00f2ng I\\u2013vi\\u2013ii\\u2013V to\\u00e0n h\\u1ee3p \\u00e2m b\\u1ea3y", "prompt": "Nghe Cmaj7 \\u2013 Am7 \\u2013 Dm7 \\u2013 G7. V\\u00f2ng I\\u2013vi\\u2013ii\\u2013V n\\u00e0y quen thu\\u1ed9c trong nh\\u1ea1c jazz v\\u00e0 pop ki\\u1ec3u c\\u0169. Ch\\u00fa \\u00fd G7 k\\u00e9o v\\u1ec1 Cmaj7 khi v\\u00f2ng l\\u1eb7p l\\u1ea1i.", "progression": ["Cmaj7", "Am7", "Dm7", "G7"], "key": "C", "bpm": 72, "numerals": ["Imaj7", "vi7", "ii7", "V7"]}
L02-B08	L02	12	summary	{"title": "Ghi nh\\u1edb", "items": ["Major scale d\\u00f9ng 7 b\\u1eadc v\\u00e0 gi\\u1eef \\u0111\\u00fang th\\u1ee9 t\\u1ef1 ch\\u1eef c\\u00e1i.", "Seventh chord m\\u1edf r\\u1ed9ng triad th\\u00e0nh 1\\u20133\\u20135\\u20137.", "Trong major key: Imaj7, ii7, iii7, IVmaj7, V7, vi7, vii\\u00f87.", "Trong C major: Dm7 = ii7, G7 = V7, Bm7\\u266d5 = vii\\u00f87.", "\\u0110\\u1ed5i gi\\u1ecdng th\\u00ec \\u0111\\u1ed5i h\\u1ee3p \\u00e2m: trong G major, b\\u1eadc V l\\u00e0 D n\\u00ean V7 = D7 (D\\u2013F#\\u2013A\\u2013C)."]}
L03-B01	L03	1	callout	{"title": "Ch\\u1ee9c n\\u0103ng h\\u00f2a \\u00e2m kh\\u00f4ng ph\\u1ea3i t\\u00ean lo\\u1ea1i h\\u1ee3p \\u00e2m", "prompt": "M\\u1ed9t chord symbol cho bi\\u1ebft c\\u1ea5u t\\u1ea1o h\\u1ee3p \\u00e2m; harmonic function m\\u00f4 t\\u1ea3 c\\u00e1ch h\\u1ee3p \\u00e2m \\u0111\\u00f3 h\\u00e0nh x\\u1eed trong m\\u1ed9t key/progression c\\u1ee5 th\\u1ec3. Hai kh\\u00e1i ni\\u1ec7m n\\u00e0y li\\u00ean quan nh\\u01b0ng kh\\u00f4ng \\u0111\\u1ed3ng nh\\u1ea5t."}
L04-B06	L04	7	theory	{"title": "5. V\\u00ec sao 3rd v\\u00e0 7th quan tr\\u1ecdng?", "paragraphs": ["Trong G7, B l\\u00e0 3rd v\\u00e0 F l\\u00e0 \\u266d7. Hai n\\u1ed1t n\\u00e0y gi\\u00fap tai nh\\u1eadn ra m\\u00e0u dominant seventh r\\u1ea5t r\\u00f5.", "Khi sang Cmaj7, B c\\u00f3 th\\u1ec3 gi\\u1eef nguy\\u00ean v\\u00ec Cmaj7 c\\u0169ng ch\\u1ee9a B; F \\u0111i xu\\u1ed1ng E b\\u1eb1ng m\\u1ed9t n\\u1eeda cung. \\u0110\\u00e2y l\\u00e0 v\\u00ed d\\u1ee5 c\\u1ee5 th\\u1ec3 c\\u1ee7a common tone + stepwise motion.", "\\u0110\\u00e2y l\\u00e0 m\\u1ed9t voicing/voice-leading choice ph\\u1ee5c v\\u1ee5 lesson, kh\\u00f4ng ph\\u1ea3i c\\u00e1ch duy nh\\u1ea5t ph\\u1ea3i d\\u00f9ng trong m\\u1ecdi phong c\\u00e1ch."]}
L03-B02	L03	2	glossary	{"title": "1. Ba ch\\u1ee9c n\\u0103ng n\\u1ec1n t\\u1ea3ng", "intro": "Trong lesson n\\u00e0y, h\\u00e3y h\\u00ecnh dung m\\u1ed9t c\\u00e2u h\\u00f2a \\u00e2m theo h\\u01b0\\u1edbng: \\u1ed5n \\u0111\\u1ecbnh \\u2192 r\\u1eddi \\u0111i\\u1ec3m \\u1ed5n \\u0111\\u1ecbnh \\u2192 c\\u0103ng h\\u01a1n \\u2192 tr\\u1edf v\\u1ec1.", "terms": [{"symbol": "T", "term": "Tonic \\u00b7 ch\\u1ee7", "definition": "V\\u00f9ng \\u1ed5n \\u0111\\u1ecbnh v\\u00e0 \\u0111i\\u1ec3m quy chi\\u1ebfu c\\u1ee7a key; th\\u01b0\\u1eddng t\\u1ea1o c\\u1ea3m gi\\u00e1c \\u0111\\u1ebfn n\\u01a1i ho\\u1eb7c ngh\\u1ec9.", "example": "Cmaj7 trong C major"}, {"symbol": "PD / SD", "term": "Predominant / Subdominant", "definition": "Nh\\u00f3m h\\u1ee3p \\u00e2m th\\u01b0\\u1eddng r\\u1eddi tonic v\\u00e0 chu\\u1ea9n b\\u1ecb cho dominant. HarmonyMentor d\\u00f9ng PD khi nh\\u1ea5n m\\u1ea1nh vai tr\\u00f2 'chu\\u1ea9n b\\u1ecb dominant'; SD v\\u1eabn xu\\u1ea5t hi\\u1ec7n trong t\\u00e0i li\\u1ec7u ngu\\u1ed3n.", "example": "Dm7 (ii7) trong C major"}, {"symbol": "D", "term": "Dominant \\u00b7 \\u00e1t", "definition": "T\\u1ea1o l\\u1ef1c h\\u01b0\\u1edbng m\\u1ea1nh v\\u1ec1 tonic. V\\u00ed d\\u1ee5 trong C major, G7 ch\\u1ee9a B v\\u00e0 F; khi v\\u1ec1 Cmaj7, B c\\u00f3 th\\u1ec3 ti\\u1ebfn l\\u00ean C ho\\u1eb7c \\u0111\\u01b0\\u1ee3c gi\\u1eef l\\u00e0m major 7 t\\u00f9y voicing, c\\u00f2n F th\\u01b0\\u1eddng c\\u00f3 xu h\\u01b0\\u1edbng \\u0111i xu\\u1ed1ng E.", "example": "G7 (V7) trong C major"}, {"symbol": "Progression", "term": "Ti\\u1ebfn tr\\u00ecnh h\\u1ee3p \\u00e2m", "definition": "Chu\\u1ed7i h\\u1ee3p \\u00e2m theo th\\u1eddi gian. Function ph\\u1ea3i \\u0111\\u01b0\\u1ee3c \\u0111\\u1ecdc trong chu\\u1ed7i n\\u00e0y, kh\\u00f4ng ch\\u1ec9 nh\\u00ecn t\\u1eebng chord r\\u1eddi.", "example": "Cmaj7 \\u2192 Dm7 \\u2192 G7 \\u2192 Cmaj7"}]}
L03-B03	L03	3	theory	{"title": "2. Lu\\u1ed3ng T \\u2192 PD \\u2192 D \\u2192 T", "paragraphs": ["M\\u1ed9t m\\u00f4 h\\u00ecnh r\\u1ea5t c\\u01a1 b\\u1ea3n l\\u00e0 tonic t\\u1ea1o \\u0111i\\u1ec3m b\\u1eaft \\u0111\\u1ea7u, predominant \\u0111\\u01b0a c\\u00e2u nh\\u1ea1c ra kh\\u1ecfi tonic, dominant t\\u0103ng l\\u1ef1c h\\u01b0\\u1edbng v\\u1ec1 tonic, r\\u1ed3i tonic tr\\u1edf l\\u1ea1i.", "\\u0110\\u00e2y l\\u00e0 m\\u1ed9t m\\u00f4 h\\u00ecnh \\u0111\\u1ec3 h\\u1ecdc v\\u00e0 ph\\u00e2n t\\u00edch, kh\\u00f4ng ph\\u1ea3i lu\\u1eadt c\\u1ea5m m\\u1ecdi progression kh\\u00e1c. Trong Pop v\\u00e0 Jazz c\\u00f3 nhi\\u1ec1u c\\u00e1ch t\\u1ed5 ch\\u1ee9c h\\u00f2a \\u00e2m kh\\u00f4ng \\u0111i theo m\\u1ed9t \\u0111\\u01b0\\u1eddng duy nh\\u1ea5t."]}
L03-BCP1	L03	4	checkpoint	{"title": "Nh\\u1eadn ra ch\\u1ee9c n\\u0103ng Tonic", "exercise_id": "L03-Q01", "note": "H\\u00e3y tr\\u1ea3 l\\u1eddi theo ng\\u1eef c\\u1ea3nh C major, kh\\u00f4ng ch\\u1ec9 nh\\u00ecn ch\\u1eef 'maj7'."}
L03-B04	L03	5	progression	{"title": "3. V\\u00ed d\\u1ee5 ch\\u1ee9c n\\u0103ng", "prompt": "Cmaj7 \\u2192 Dm7 \\u2192 G7 \\u2192 Cmaj7  =  T \\u2192 PD \\u2192 D \\u2192 T", "key": "C", "numerals": ["Imaj7", "ii7", "V7", "Imaj7"]}
L03-B05	L03	6	audio	{"title": "4. Nghe l\\u1ef1c \\u0111i\\u2013v\\u1ec1", "prompt": "Ph\\u00e1t progression \\u1edf tempo ch\\u1eadm. Ch\\u00fa \\u00fd G7 t\\u1ea1o c\\u1ea3m gi\\u00e1c ch\\u01b0a k\\u1ebft th\\u00fac cho t\\u1edbi khi Cmaj7 tr\\u1edf l\\u1ea1i.", "progression": ["Cmaj7", "Dm7", "G7", "Cmaj7"], "key": "C", "numerals": ["Imaj7", "ii7", "V7", "Imaj7"], "bpm": 72}
L03-BCP2	L03	7	checkpoint	{"title": "Dominant trong ng\\u1eef c\\u1ea3nh", "exercise_id": "L03-Q03", "note": "D\\u00f9ng progression v\\u1eeba nh\\u00ecn v\\u00e0 v\\u1eeba nghe \\u0111\\u1ec3 tr\\u1ea3 l\\u1eddi."}
L03-B06	L03	8	interactive	{"title": "5. T\\u1ef1 ph\\u00e2n t\\u00edch tr\\u01b0\\u1edbc khi xem \\u0111\\u00e1p \\u00e1n", "prompt": "\\u0110\\u1ecdc Cmaj7 \\u2192 Dm7 \\u2192 G7 \\u2192 Cmaj7 v\\u00e0 n\\u00f3i th\\u00e0nh l\\u1eddi: '\\u1ed5n \\u0111\\u1ecbnh \\u2192 chu\\u1ea9n b\\u1ecb \\u2192 c\\u0103ng h\\u01b0\\u1edbng v\\u1ec1 \\u2192 tr\\u1edf v\\u1ec1'. Sau \\u0111\\u00f3 \\u0111\\u1ed1i chi\\u1ebfu T \\u2192 PD \\u2192 D \\u2192 T."}
L03-BSTAC	L03	9	compose_link	{"status": "draft", "title": "D\\u00f9ng v\\u00e0o s\\u00e1ng t\\u00e1c", "goals": ["A", "B"], "items": ["Khung c\\u00e2u nh\\u1ea1c ng\\u1eafn: T \\u2192 PD \\u2192 D \\u2192 T, v\\u00ed d\\u1ee5 C \\u2013 F \\u2013 G \\u2013 C (I\\u2013IV\\u2013V\\u2013I).", "\\u0110\\u1ed5i F th\\u00e0nh Dm (c\\u00f9ng nh\\u00f3m PD) \\u0111\\u1ec3 c\\u00f3 m\\u00e0u kh\\u00e1c m\\u00e0 ch\\u1ee9c n\\u0103ng gi\\u1eef nguy\\u00ean. \\u0110\\u00e2y l\\u00e0 c\\u00e1ch '\\u0111\\u1ed5i h\\u1ee3p \\u00e2m an to\\u00e0n'."]}
L03-BTHE	L03	10	theory	{"status": "draft", "title": "Th\\u1ebb \\u00f4n t\\u1ef1 di\\u1ec5n \\u0111\\u1ea1t (nh\\u00e1p, ch\\u1edd \\u0110\\u1ea1t duy\\u1ec7t)", "items": ["M\\u1eb7t tr\\u01b0\\u1edbc: V\\u00ec sao kh\\u00f4ng g\\u00e1n ch\\u1ee9c n\\u0103ng (T, PD, D) ch\\u1ec9 b\\u1eb1ng t\\u00ean h\\u1ee3p \\u00e2m? Gi\\u1ea3i th\\u00edch b\\u1eb1ng l\\u1eddi c\\u1ee7a b\\u1ea1n, c\\u00f3 v\\u00ed d\\u1ee5. \\u00b7 \\u0110\\u00e1p \\u00e1n: Ch\\u1ee9c n\\u0103ng ph\\u1ee5 thu\\u1ed9c gi\\u1ecdng v\\u00e0 c\\u00e1c h\\u1ee3p \\u00e2m \\u0111\\u1ee9ng tr\\u01b0\\u1edbc, \\u0111\\u1ee9ng sau. V\\u00ed d\\u1ee5 G l\\u00e0 D (\\u00e1t) trong gi\\u1ecdng C tr\\u01b0\\u1edfng nh\\u01b0ng l\\u00e0 T (ch\\u1ee7) trong gi\\u1ecdng G tr\\u01b0\\u1edfng."]}
L03-BVD	L03	11	audio	{"status": "draft", "title": "Nghe v\\u00f2ng I\\u2013V\\u2013vi\\u2013IV quen thu\\u1ed9c trong pop", "prompt": "Nghe C \\u2013 G \\u2013 Am \\u2013 F. V\\u00f2ng I\\u2013V\\u2013vi\\u2013IV r\\u1ea5t ph\\u1ed5 bi\\u1ebfn trong nh\\u1ea1c pop. Th\\u1eed g\\u1ecdi t\\u00ean ch\\u1ee9c n\\u0103ng t\\u1eebng h\\u1ee3p \\u00e2m: Tonic, Dominant, Tonic thay th\\u1ebf (vi), Subdominant.", "progression": ["C", "G", "Am", "F"], "key": "C", "bpm": 72, "numerals": ["I", "V", "vi", "IV"]}
L03-B07	L03	12	summary	{"title": "Ghi nh\\u1edb", "items": ["Chord structure v\\u00e0 harmonic function l\\u00e0 hai l\\u1edbp th\\u00f4ng tin kh\\u00e1c nhau.", "Tonic = \\u0111i\\u1ec3m quy chi\\u1ebfu; Predominant/Subdominant = chu\\u1ea9n b\\u1ecb; Dominant = l\\u1ef1c h\\u01b0\\u1edbng v\\u1ec1 tonic.", "Trong C major, Dm7 th\\u01b0\\u1eddng l\\u00e0m PD v\\u00e0 G7 th\\u01b0\\u1eddng l\\u00e0m D trong ii\\u2013V\\u2013I.", "Function ph\\u1ea3i \\u0111\\u1ecdc theo key, v\\u1ecb tr\\u00ed v\\u00e0 progression xung quanh."]}
L04-B01	L04	1	callout	{"title": "\\u0110\\u1ecdc ii\\u2013V\\u2013I nh\\u01b0 th\\u1ebf n\\u00e0o?", "prompt": "ii, V v\\u00e0 I l\\u00e0 s\\u1ed1 La M\\u00e3 ch\\u1ec9 b\\u1eadc h\\u1ee3p \\u00e2m trong key. Trong major key, ii7 th\\u01b0\\u1eddng l\\u00e0 minor seventh, V7 l\\u00e0 dominant seventh, Imaj7 l\\u00e0 major seventh."}
L04-B02	L04	2	glossary	{"title": "1. Guide tones v\\u00e0 voice leading", "terms": [{"symbol": "ii\\u2013V\\u2013I", "term": "Ti\\u1ebfn tr\\u00ecnh ii\\u2013V\\u2013I", "definition": "Chu\\u1ed7i h\\u1ee3p \\u00e2m \\u0111i t\\u1eeb b\\u1eadc 2 sang b\\u1eadc 5 r\\u1ed3i v\\u1ec1 b\\u1eadc 1. Trong C major: Dm7 \\u2192 G7 \\u2192 Cmaj7.", "example": "Dm7 \\u2192 G7 \\u2192 Cmaj7"}, {"symbol": "3rd", "term": "N\\u1ed1t qu\\u00e3ng ba c\\u1ee7a h\\u1ee3p \\u00e2m", "definition": "N\\u1ed1t gi\\u00fap x\\u00e1c \\u0111\\u1ecbnh m\\u00e0u major/minor c\\u1ee7a chord v\\u00e0 th\\u01b0\\u1eddng l\\u00e0 guide tone quan tr\\u1ecdng.", "example": "B l\\u00e0 3rd c\\u1ee7a G7"}, {"symbol": "7th", "term": "N\\u1ed1t qu\\u00e3ng b\\u1ea3y c\\u1ee7a h\\u1ee3p \\u00e2m", "definition": "Trong seventh chord, n\\u1ed1t n\\u00e0y c\\u00f9ng v\\u1edbi 3rd th\\u01b0\\u1eddng t\\u1ea1o h\\u01b0\\u1edbng d\\u1eabn chuy\\u1ec3n m\\u1ea1nh gi\\u1eefa c\\u00e1c h\\u1ee3p \\u00e2m.", "example": "F l\\u00e0 \\u266d7 c\\u1ee7a G7"}, {"symbol": "Guide tones", "term": "N\\u1ed1t d\\u1eabn h\\u01b0\\u1edbng", "definition": "Trong ph\\u1ea1m vi lesson, ta t\\u1eadp trung v\\u00e0o 3rd v\\u00e0 7th \\u0111\\u1ec3 nghe r\\u00f5 ch\\u1ea5t l\\u01b0\\u1ee3ng chord v\\u00e0 \\u0111\\u01b0\\u1eddng n\\u1ed1i sang chord k\\u1ebf ti\\u1ebfp.", "example": "G7: B v\\u00e0 F"}, {"symbol": "Voice leading", "term": "D\\u1eabn chuy\\u1ec3n b\\u00e8/n\\u1ed1t", "definition": "C\\u00e1ch t\\u1eebng n\\u1ed1t trong voicing di chuy\\u1ec3n sang n\\u1ed1t c\\u1ee7a chord ti\\u1ebfp theo. Smooth voice leading \\u01b0u ti\\u00ean common tone v\\u00e0 chuy\\u1ec3n \\u0111\\u1ed9ng ng\\u1eafn khi ph\\u00f9 h\\u1ee3p.", "example": "G7 \\u2192 Cmaj7: B gi\\u1eef nguy\\u00ean, F \\u2192 E"}, {"symbol": "Common tone", "term": "N\\u1ed1t chung", "definition": "M\\u1ed9t n\\u1ed1t xu\\u1ea5t hi\\u1ec7n \\u1edf c\\u1ea3 hai chord li\\u00ean ti\\u1ebfp v\\u00e0 c\\u00f3 th\\u1ec3 \\u0111\\u01b0\\u1ee3c gi\\u1eef nguy\\u00ean trong c\\u00f9ng voice.", "example": "B thu\\u1ed9c c\\u1ea3 G7 v\\u00e0 Cmaj7"}, {"symbol": "Voicing", "term": "C\\u00e1ch x\\u1ebfp n\\u1ed1t c\\u1ee7a h\\u1ee3p \\u00e2m", "definition": "M\\u1ed9t chord symbol c\\u00f3 th\\u1ec3 \\u0111\\u01b0\\u1ee3c ch\\u01a1i b\\u1eb1ng nhi\\u1ec1u c\\u00e1ch x\\u1ebfp n\\u1ed1t kh\\u00e1c nhau theo qu\\u00e3ng t\\u00e1m, bass v\\u00e0 th\\u1ee9 t\\u1ef1 b\\u00e8. Voicing kh\\u00f4ng \\u0111\\u1ed3ng ngh\\u0129a v\\u1edbi danh s\\u00e1ch chord tones \\u0111\\u1ea7y \\u0111\\u1ee7.", "example": "G7 c\\u00f3 chord tones G\\u2013B\\u2013D\\u2013F nh\\u01b0ng m\\u1ed9t shell voicing c\\u00f3 th\\u1ec3 ch\\u1ec9 nh\\u1ea5n m\\u1ea1nh G\\u2013B\\u2013F"}]}
L04-BCP2	L04	8	checkpoint	{"title": "Guide tones", "exercise_id": "L04-Q04", "note": "T\\u1ef1 g\\u1ecdi t\\u00ean 3rd v\\u00e0 \\u266d7 c\\u1ee7a G7."}
L04-B07	L04	9	piano	{"title": "6. Piano task \\u00b7 t\\u1eeb chord inventory t\\u1edbi guide tones", "prompt": "Tr\\u01b0\\u1edbc h\\u1ebft ch\\u1ecdn G\\u2013B\\u2013D\\u2013F tr\\u00ean piano v\\u00e0 g\\u1eedi ki\\u1ec3m tra \\u0111\\u1ec3 ch\\u1ee9ng minh b\\u1ea1n nh\\u1eadn ra \\u0111\\u1ea7y \\u0111\\u1ee7 chord tones c\\u1ee7a G7. Sau \\u0111\\u00f3 ph\\u00e1t Dm7 \\u2192 G7 \\u2192 Cmaj7, t\\u1ef1 b\\u1ea5m B v\\u00e0 F c\\u1ee7a G7, r\\u1ed3i gi\\u1eef B v\\u00e0 chuy\\u1ec3n F xu\\u1ed1ng E.", "highlight": [], "selection_mode": true, "progression": ["Dm7", "G7", "Cmaj7"], "key": "C", "bpm": 68, "exercise_id": "L04-Q03", "evidence_mode": "pitch_class", "submit_label": "Ki\\u1ec3m tra G7 b\\u1eb1ng piano"}
L04-B08	L04	10	audio	{"title": "7. Nghe ii\\u2013V\\u2013I tr\\u01b0\\u1edbc v\\u00e0 sau khi t\\u0103ng tempo", "prompt": "B\\u1eaft \\u0111\\u1ea7u ch\\u1eadm \\u0111\\u1ec3 nghe h\\u01b0\\u1edbng \\u0111i. Khi \\u0111\\u00e3 theo \\u0111\\u01b0\\u1ee3c guide tones, t\\u0103ng BPM t\\u1eebng b\\u01b0\\u1edbc thay v\\u00ec c\\u1ed1 ch\\u01a1i nhanh ngay.", "progression": ["Dm7", "G7", "Cmaj7"], "key": "C", "numerals": ["ii7", "V7", "Imaj7"], "bpm": 68}
L04-BSTAC	L04	11	compose_link	{"status": "draft", "title": "D\\u00f9ng v\\u00e0o s\\u00e1ng t\\u00e1c", "goals": ["A"], "items": ["Backing track jazz ng\\u1eafn: Dm7 \\u2013 G7 \\u2013 Cmaj7 \\u2013 Cmaj7, m\\u1ed7i h\\u1ee3p \\u00e2m 1 \\u00f4.", "Guide tone: F gi\\u1eef nguy\\u00ean (3 c\\u1ee7a Dm7 th\\u00e0nh 7 c\\u1ee7a G7) r\\u1ed3i xu\\u1ed1ng E; C xu\\u1ed1ng B r\\u1ed3i gi\\u1eef B. Hai \\u0111\\u01b0\\u1eddng n\\u00e0y l\\u00e0m v\\u00f2ng nghe li\\u1ec1n m\\u1ea1ch."]}
L04-BTHE	L04	12	theory	{"status": "draft", "title": "Th\\u1ebb \\u00f4n t\\u1ef1 di\\u1ec5n \\u0111\\u1ea1t (nh\\u00e1p, ch\\u1edd \\u0110\\u1ea1t duy\\u1ec7t)", "items": ["M\\u1eb7t tr\\u01b0\\u1edbc: N\\u1ed1i h\\u1ee3p \\u00e2m m\\u01b0\\u1ee3t (smooth voice leading) l\\u00e0 g\\u00ec? M\\u00f4 t\\u1ea3 b\\u1eb1ng l\\u1eddi c\\u1ee7a b\\u1ea1n v\\u1edbi G7 \\u2192 Cmaj7. \\u00b7 \\u0110\\u00e1p \\u00e1n: Gi\\u1eef n\\u1ed1t chung, c\\u00e1c n\\u1ed1t c\\u00f2n l\\u1ea1i \\u0111i b\\u01b0\\u1edbc g\\u1ea7n nh\\u1ea5t. G7 \\u2192 Cmaj7: B gi\\u1eef nguy\\u00ean (3 c\\u1ee7a G7 th\\u00e0nh 7 c\\u1ee7a Cmaj7), F xu\\u1ed1ng n\\u1eeda cung th\\u00e0nh E (3 c\\u1ee7a Cmaj7)."]}
L04-BVD	L04	13	audio	{"status": "draft", "title": "Nghe ii\\u2013V\\u2013I \\u1edf gi\\u1ecdng F", "prompt": "Nghe Gm7 \\u2013 C7 \\u2013 Fmaj7. \\u0110\\u00e2y v\\u1eabn l\\u00e0 ii\\u2013V\\u2013I nh\\u01b0 Dm7 \\u2013 G7 \\u2013 Cmaj7, ch\\u1ec9 d\\u1eddi sang gi\\u1ecdng F. Nghe xem G7 \\u2192 Cmaj7 v\\u00e0 C7 \\u2192 Fmaj7 c\\u00f3 c\\u00f9ng c\\u1ea3m gi\\u00e1c \\u201cv\\u1ec1 nh\\u00e0\\u201d kh\\u00f4ng.", "progression": ["Gm7", "C7", "Fmaj7"], "key": "F", "bpm": 72, "numerals": ["ii7", "V7", "Imaj7"]}
L04-B09	L04	14	summary	{"title": "Ghi nh\\u1edb", "items": ["ii\\u2013V\\u2013I major = ii7 \\u2192 V7 \\u2192 Imaj7.", "Guide tones trong lesson t\\u1eadp trung v\\u00e0o 3rd v\\u00e0 7th c\\u1ee7a seventh chord.", "G7 \\u2192 Cmaj7: B c\\u00f3 th\\u1ec3 gi\\u1eef; F \\u2192 E l\\u00e0 chuy\\u1ec3n \\u0111\\u1ed9ng n\\u1eeda cung.", "Smooth voice leading \\u01b0u ti\\u00ean common tone/chuy\\u1ec3n \\u0111\\u1ed9ng g\\u1ea7n nh\\u01b0ng v\\u1eabn ph\\u1ee5 thu\\u1ed9c context v\\u00e0 voicing.", "Sau khi n\\u1eafm m\\u1ed9t key, m\\u1edbi m\\u1edf r\\u1ed9ng d\\u1ea7n sang F, Bb, D\\u2026 thay v\\u00ec \\u00e9p 12 keys ngay l\\u1eadp t\\u1ee9c."]}
L05-B01	L05	1	callout	{"title": "Tr\\u01b0\\u1edbc khi h\\u1ecdc \\u00e1t ph\\u1ee5", "prompt": "B\\u00e0i n\\u00e0y d\\u00f9ng l\\u1ea1i hai th\\u1ee9 \\u0111\\u00e3 h\\u1ecdc: h\\u1ee3p \\u00e2m b\\u1ea3y \\u00e1t (V7) \\u1edf b\\u00e0i v\\u1ec1 \\u00e2m giai tr\\u01b0\\u1edfng v\\u00e0 h\\u1ee3p \\u00e2m b\\u1ea3y, v\\u00e0 ch\\u1ee9c n\\u0103ng Dominant \\u1edf b\\u00e0i v\\u1ec1 ch\\u1ee9c n\\u0103ng h\\u00f2a \\u00e2m. N\\u1ebfu ch\\u01b0a ch\\u1eafc G7 trong C major g\\u1ed3m G\\u2013B\\u2013D\\u2013F v\\u00e0 v\\u00ec sao n\\u00f3 mu\\u1ed1n v\\u1ec1 C, h\\u00e3y \\u00f4n l\\u1ea1i hai b\\u00e0i \\u0111\\u00f3 tr\\u01b0\\u1edbc. B\\u00e0i n\\u00e0y kh\\u00f4ng c\\u1ea7n bi\\u1ebft ii\\u2013V\\u2013I."}
L05-B02	L05	2	theory	{"title": "1. \\u00c1t ph\\u1ee5 l\\u00e0 g\\u00ec", "paragraphs": ["Trong m\\u1ed9t key, h\\u1ee3p \\u00e2m V7 c\\u00f3 l\\u1ef1c k\\u00e9o m\\u1ea1nh v\\u1ec1 tonic. V\\u00ed d\\u1ee5 trong C major, G7 k\\u00e9o v\\u1ec1 C.", "\\u00c1t ph\\u1ee5 (secondary dominant, c\\u00f2n g\\u1ecdi l\\u00e0 applied dominant) m\\u01b0\\u1ee3n \\u0111\\u00fang l\\u1ef1c k\\u00e9o \\u0111\\u00f3 nh\\u01b0ng h\\u01b0\\u1edbng n\\u00f3 v\\u00e0o m\\u1ed9t h\\u1ee3p \\u00e2m kh\\u00e1c trong key, kh\\u00f4ng ph\\u1ea3i tonic. H\\u1ee3p \\u00e2m \\u0111\\u01b0\\u1ee3c h\\u01b0\\u1edbng t\\u1edbi g\\u1ecdi l\\u00e0 chord \\u0111\\u00edch. Trong kho\\u1ea3nh kh\\u1eafc ng\\u1eafn \\u0111\\u00f3, chord \\u0111\\u00edch nghe nh\\u01b0 m\\u1ed9t tonic t\\u1ea1m th\\u1eddi.", "K\\u00fd hi\\u1ec7u \\u0111\\u1ecdc l\\u00e0 \\"V7 c\\u1ee7a chord \\u0111\\u00edch\\" v\\u00e0 vi\\u1ebft V7/x. V\\u00ed d\\u1ee5 V7/V \\u0111\\u1ecdc l\\u00e0 \\"V7 c\\u1ee7a V\\": trong C major, V l\\u00e0 G, n\\u00ean V7/V l\\u00e0 h\\u1ee3p \\u00e2m V7 c\\u1ee7a gi\\u1ecdng G, t\\u1ee9c D7."]}
L05-B03	L05	3	glossary	{"title": "2. Thu\\u1eadt ng\\u1eef", "intro": "B\\u1ed1n thu\\u1eadt ng\\u1eef d\\u00f9ng trong c\\u1ea3 b\\u00e0i.", "terms": [{"symbol": "V7/x", "term": "\\u00c1t ph\\u1ee5 \\u00b7 secondary dominant", "definition": "H\\u1ee3p \\u00e2m b\\u1ea3y \\u00e1t (dominant seventh) d\\u1ef1ng tr\\u00ean n\\u1ed1t c\\u00e1ch root c\\u1ee7a chord \\u0111\\u00edch m\\u1ed9t qu\\u00e3ng 5 \\u0111\\u00fang \\u0111i l\\u00ean. N\\u00f3 th\\u01b0\\u1eddng \\u0111i ngay v\\u00e0o chord \\u0111\\u00edch.", "example": "V7/ii trong C major = A7, \\u0111i v\\u00e0o Dm7"}, {"symbol": "x", "term": "Chord \\u0111\\u00edch \\u00b7 target chord", "definition": "H\\u1ee3p \\u00e2m trong key m\\u00e0 \\u00e1t ph\\u1ee5 h\\u01b0\\u1edbng t\\u1edbi. Chord \\u0111\\u00edch ph\\u1ea3i l\\u00e0 h\\u1ee3p \\u00e2m tr\\u01b0\\u1edfng ho\\u1eb7c th\\u1ee9; h\\u1ee3p \\u00e2m gi\\u1ea3m (nh\\u01b0 Bdim, b\\u1eadc vii\\u00b0 c\\u1ee7a C major) kh\\u00f4ng l\\u00e0m tonic t\\u1ea1m th\\u1eddi \\u0111\\u01b0\\u1ee3c.", "example": "Dm7 l\\u00e0 chord \\u0111\\u00edch c\\u1ee7a A7"}, {"symbol": "Tonicization", "term": "T\\u1ea1o ch\\u1ee7 t\\u1ea1m th\\u1eddi", "definition": "L\\u00e0m m\\u1ed9t h\\u1ee3p \\u00e2m kh\\u00f4ng ph\\u1ea3i tonic nghe nh\\u01b0 tonic trong th\\u1eddi gian ng\\u1eafn, th\\u01b0\\u1eddng ch\\u1ec9 m\\u1ed9t hai h\\u1ee3p \\u00e2m, r\\u1ed3i quay l\\u1ea1i key ch\\u00ednh.", "example": "C \\u2192 A7 \\u2192 Dm7 \\u2192 G7 \\u2192 C"}, {"symbol": "Modulation", "term": "Chuy\\u1ec3n gi\\u1ecdng", "definition": "\\u0110\\u1ed5i h\\u1eb3n sang key m\\u1edbi v\\u00e0 \\u1edf l\\u1ea1i \\u0111\\u00f3 \\u0111\\u1ee7 l\\u00e2u, th\\u01b0\\u1eddng c\\u00f3 m\\u1ed9t cadence trong key m\\u1edbi. M\\u1ed9t \\u00e1t ph\\u1ee5 \\u0111\\u01a1n l\\u1ebb ch\\u01b0a ph\\u1ea3i l\\u00e0 chuy\\u1ec3n gi\\u1ecdng.", "example": "M\\u1ed9t \\u0111o\\u1ea1n nh\\u1ea1c chuy\\u1ec3n t\\u1eeb C major sang G major v\\u00e0 k\\u1ebft \\u1edf G"}]}
L07-B05	L07	6	theory	{"title": "4. Chord-scale c\\u01a1 b\\u1ea3n c\\u1ee7a ii\\u2013V\\u2013I \\u1edf C major", "items": ["Dm7 \\u2192 D Dorian: D\\u2013E\\u2013F\\u2013G\\u2013A\\u2013B\\u2013C.", "G7 \\u2192 G Mixolydian: G\\u2013A\\u2013B\\u2013C\\u2013D\\u2013E\\u2013F.", "Cmaj7 \\u2192 C Ionian (ch\\u00ednh l\\u00e0 C major): C\\u2013D\\u2013E\\u2013F\\u2013G\\u2013A\\u2013B.", "C\\u1ea3 ba mode d\\u00f9ng \\u0111\\u00fang b\\u1ea3y n\\u1ed1t c\\u1ee7a C major, ch\\u1ec9 kh\\u00e1c n\\u1ed1t b\\u1eaft \\u0111\\u1ea7u."]}
L07-B06	L07	7	audio	{"title": "5. Nghe ii\\u2013V\\u2013I", "prompt": "Nghe Dm7 \\u2192 G7 \\u2192 Cmaj7. M\\u1ed7i h\\u1ee3p \\u00e2m c\\u00f3 th\\u1ec3 \\u0111i v\\u1edbi mode \\u1edf tr\\u00ean, nh\\u01b0ng tai v\\u00e0 ch\\u1ee9c n\\u0103ng h\\u1ee3p \\u00e2m v\\u1eabn quan tr\\u1ecdng h\\u01a1n b\\u1ea3ng.", "progression": ["Dm7", "G7", "Cmaj7"], "key": "C", "numerals": ["ii7", "V7", "Imaj7"], "bpm": 72}
L05-B04	L05	4	theory	{"title": "3. D\\u1ef1ng V7/x b\\u1eb1ng hai b\\u01b0\\u1edbc", "paragraphs": ["B\\u01b0\\u1edbc 1: t\\u00ecm root c\\u1ee7a \\u00e1t ph\\u1ee5. L\\u1ea5y root c\\u1ee7a chord \\u0111\\u00edch r\\u1ed3i \\u0111i l\\u00ean m\\u1ed9t qu\\u00e3ng 5 \\u0111\\u00fang. Chord \\u0111\\u00edch Dm7 c\\u00f3 root D; D l\\u00ean qu\\u00e3ng 5 \\u0111\\u00fang l\\u00e0 A.", "B\\u01b0\\u1edbc 2: d\\u1ef1ng h\\u1ee3p \\u00e2m b\\u1ea3y \\u00e1t tr\\u00ean root \\u0111\\u00f3, \\u0111\\u00fang c\\u00f4ng th\\u1ee9c dominant seventh \\u0111\\u00e3 h\\u1ecdc \\u1edf b\\u00e0i v\\u1ec1 h\\u1ee3p \\u00e2m b\\u1ea3y (major triad + minor seventh). Tr\\u00ean A ta \\u0111\\u01b0\\u1ee3c A7 = A\\u2013C#\\u2013E\\u2013G.", "D\\u1ea5u hi\\u1ec7u nh\\u1eadn ra \\u00e1t ph\\u1ee5: n\\u00f3 c\\u00f3 n\\u1ed1t kh\\u00f4ng thu\\u1ed9c key. A7 ch\\u1ee9a C#, m\\u00e0 C major kh\\u00f4ng c\\u00f3 C#. C# c\\u00e1ch D n\\u1eeda cung, n\\u00ean n\\u00f3 k\\u00e9o l\\u00ean D gi\\u1ed1ng nh\\u01b0 B trong G7 k\\u00e9o l\\u00ean C. N\\u1ed1t n\\u00e0y \\u0111\\u00f3ng vai c\\u1ea3m \\u00e2m (leading tone) c\\u1ee7a chord \\u0111\\u00edch."]}
L05-B05	L05	5	theory	{"title": "4. N\\u0103m \\u00e1t ph\\u1ee5 trong C major", "items": ["V7/ii = A7 (A\\u2013C#\\u2013E\\u2013G), \\u0111i v\\u00e0o Dm7. N\\u1ed1t ngo\\u00e0i key: C#.", "V7/iii = B7 (B\\u2013D#\\u2013F#\\u2013A), \\u0111i v\\u00e0o Em7. N\\u1ed1t ngo\\u00e0i key: D# v\\u00e0 F#.", "V7/IV = C7 (C\\u2013E\\u2013G\\u2013Bb), \\u0111i v\\u00e0o Fmaj7. N\\u1ed1t ngo\\u00e0i key: Bb, l\\u00e0 qu\\u00e3ng 7 c\\u1ee7a C7 v\\u00e0 \\u0111i xu\\u1ed1ng A.", "V7/V = D7 (D\\u2013F#\\u2013A\\u2013C), \\u0111i v\\u00e0o G7. N\\u1ed1t ngo\\u00e0i key: F#.", "V7/vi = E7 (E\\u2013G#\\u2013B\\u2013D), \\u0111i v\\u00e0o Am7. N\\u1ed1t ngo\\u00e0i key: G#.", "Kh\\u00f4ng c\\u00f3 V7/vii\\u00b0 v\\u00ec Bdim l\\u00e0 h\\u1ee3p \\u00e2m gi\\u1ea3m, kh\\u00f4ng l\\u00e0m tonic t\\u1ea1m th\\u1eddi \\u0111\\u01b0\\u1ee3c."]}
L05-BCP1	L05	6	checkpoint	{"title": "D\\u1ef1ng V7/V", "exercise_id": "L05-Q02", "note": "T\\u00ecm root c\\u1ee7a V trong C major, \\u0111i l\\u00ean qu\\u00e3ng 5 \\u0111\\u00fang, r\\u1ed3i d\\u1ef1ng h\\u1ee3p \\u00e2m b\\u1ea3y \\u00e1t."}
L05-B06	L05	7	progression	{"title": "5. V\\u00ed d\\u1ee5: ch\\u00e8n \\u00e1t ph\\u1ee5 v\\u00e0o I\\u2013ii\\u2013V\\u2013I", "prompt": "Cmaj7 \\u2192 A7 \\u2192 Dm7 \\u2192 G7 \\u2192 Cmaj7  =  I \\u2192 V7/ii \\u2192 ii7 \\u2192 V7 \\u2192 I", "key": "C", "numerals": ["Imaj7", "V7/ii", "ii7", "V7", "Imaj7"]}
L05-B07	L05	8	audio	{"title": "6. Nghe tr\\u01b0\\u1edbc v\\u00e0 sau khi th\\u00eam \\u00e1t ph\\u1ee5", "prompt": "Nghe Cmaj7 \\u2192 Dm7 \\u2192 G7 \\u2192 Cmaj7, r\\u1ed3i nghe b\\u1ea3n c\\u00f3 A7 chen tr\\u01b0\\u1edbc Dm7. Ch\\u00fa \\u00fd C# trong A7 l\\u00e0m Dm7 nghe nh\\u01b0 m\\u1ed9t \\u0111i\\u1ec3m \\u0111\\u1ebfn, r\\u1ed3i G7 v\\u1eabn k\\u00e9o v\\u1ec1 Cmaj7 nh\\u01b0 c\\u0169.", "progression": ["Cmaj7", "A7", "Dm7", "G7", "Cmaj7"], "key": "C", "numerals": ["Imaj7", "V7/ii", "ii7", "V7", "Imaj7"], "bpm": 72}
L05-B08	L05	9	theory	{"title": "7. T\\u1ea1o ch\\u1ee7 t\\u1ea1m th\\u1eddi hay chuy\\u1ec3n gi\\u1ecdng?", "paragraphs": ["\\u00c1t ph\\u1ee5 ch\\u1ec9 l\\u00e0m chord \\u0111\\u00edch nghe nh\\u01b0 tonic trong m\\u1ed9t kho\\u1ea3nh kh\\u1eafc. Ngay sau \\u0111\\u00f3 ti\\u1ebfn tr\\u00ecnh quay v\\u1ec1 key ch\\u00ednh, n\\u00ean C major v\\u1eabn l\\u00e0 key c\\u1ee7a c\\u1ea3 \\u0111o\\u1ea1n. \\u0110\\u00f3 l\\u00e0 tonicization.", "Chuy\\u1ec3n gi\\u1ecdng (modulation) kh\\u00e1c \\u1edf ch\\u1ed7 key m\\u1edbi \\u0111\\u01b0\\u1ee3c gi\\u1eef l\\u00e2u v\\u00e0 th\\u01b0\\u1eddng c\\u00f3 m\\u1ed9t cadence V\\u2013I trong key m\\u1edbi. \\u1ede m\\u1ee9c nh\\u1eadp m\\u00f4n, h\\u00e3y h\\u1ecfi: sau \\u00e1t ph\\u1ee5, nh\\u1ea1c c\\u00f3 quay v\\u1ec1 key c\\u0169 kh\\u00f4ng? C\\u00f3 th\\u00ec l\\u00e0 tonicization."]}
L05-BCP2	L05	10	checkpoint	{"title": "T\\u1ea1o ch\\u1ee7 t\\u1ea1m th\\u1eddi hay chuy\\u1ec3n gi\\u1ecdng", "exercise_id": "L05-Q06", "note": "H\\u1ecfi: sau \\u00e1t ph\\u1ee5, nh\\u1ea1c c\\u00f3 quay v\\u1ec1 key c\\u0169 kh\\u00f4ng?"}
L05-BVD	L05	11	audio	{"status": "draft", "title": "Nghe secondary dominant A7 k\\u00e9o v\\u1ec1 Dm", "prompt": "Nghe C \\u2013 A7 \\u2013 Dm \\u2013 G7 \\u2013 C. A7 l\\u00e0 V7/ii n\\u00ean k\\u00e9o m\\u1ea1nh v\\u1ec1 Dm, r\\u1ed3i G7 \\u0111\\u01b0a v\\u1ec1 C. Ch\\u00fa \\u00fd n\\u1ed1t C# trong A7 l\\u00e0m Dm nghe nh\\u01b0 m\\u1ed9t ch\\u1ee7 \\u00e2m t\\u1ea1m th\\u1eddi.", "progression": ["C", "A7", "Dm", "G7", "C"], "key": "C", "bpm": 72, "numerals": ["I", "V7/ii", "ii", "V7", "I"]}
L05-B09	L05	12	summary	{"title": "Ghi nh\\u1edb", "items": ["V7/x l\\u00e0 h\\u1ee3p \\u00e2m b\\u1ea3y \\u00e1t h\\u01b0\\u1edbng v\\u00e0o chord \\u0111\\u00edch x, kh\\u00f4ng ph\\u1ea3i v\\u00e0o tonic.", "Root c\\u1ee7a V7/x c\\u00e1ch root c\\u1ee7a chord \\u0111\\u00edch m\\u1ed9t qu\\u00e3ng 5 \\u0111\\u00fang \\u0111i l\\u00ean; h\\u1ee3p \\u00e2m lu\\u00f4n l\\u00e0 dominant seventh.", "Trong C major: V7/ii = A7, V7/iii = B7, V7/IV = C7, V7/V = D7, V7/vi = E7.", "N\\u1ed1t ngo\\u00e0i key c\\u1ee7a \\u00e1t ph\\u1ee5 (nh\\u01b0 C# trong A7) k\\u00e9o n\\u1eeda cung v\\u00e0o chord \\u0111\\u00edch.", "M\\u1ed9t \\u00e1t ph\\u1ee5 l\\u00e0 tonicization ng\\u1eafn, ch\\u01b0a ph\\u1ea3i chuy\\u1ec3n gi\\u1ecdng."]}
L06-B01	L06	1	callout	{"title": "Tr\\u01b0\\u1edbc khi h\\u1ecdc h\\u1ee3p \\u00e2m m\\u01b0\\u1ee3n", "prompt": "B\\u00e0i n\\u00e0y d\\u00f9ng l\\u1ea1i h\\u1ee3p \\u00e2m tr\\u01b0\\u1edfng, th\\u1ee9 v\\u00e0 ba ch\\u1ee9c n\\u0103ng Tonic, Subdominant, Dominant (b\\u00e0i v\\u1ec1 ch\\u1ee9c n\\u0103ng h\\u00f2a \\u00e2m). N\\u1ebfu ch\\u01b0a ch\\u1eafc F trong C major thu\\u1ed9c nh\\u00f3m Subdominant, h\\u00e3y \\u00f4n b\\u00e0i \\u0111\\u00f3 tr\\u01b0\\u1edbc."}
L06-B02	L06	2	theory	{"title": "1. H\\u1ee3p \\u00e2m m\\u01b0\\u1ee3n l\\u00e0 g\\u00ec", "paragraphs": ["M\\u1ed7i key tr\\u01b0\\u1edfng c\\u00f3 m\\u1ed9t key th\\u1ee9 \\"song song\\" (parallel minor) d\\u00f9ng c\\u00f9ng n\\u1ed1t ch\\u1ee7. V\\u1edbi C major, key song song l\\u00e0 C minor. Hai key n\\u00e0y c\\u00f9ng tonic l\\u00e0 C nh\\u01b0ng kh\\u00e1c \\u1edf m\\u1ed9t v\\u00e0i n\\u1ed1t.", "H\\u1ee3p \\u00e2m m\\u01b0\\u1ee3n (borrowed chord, hay modal mixture) l\\u00e0 h\\u1ee3p \\u00e2m l\\u1ea5y t\\u1eeb key song song \\u0111\\u1ec3 \\u0111\\u1eb7t v\\u00e0o \\u0111o\\u1ea1n nh\\u1ea1c \\u0111ang \\u1edf key ch\\u00ednh. Trong C major, nh\\u1ea1c s\\u0129 c\\u00f3 th\\u1ec3 \\"m\\u01b0\\u1ee3n\\" Fm t\\u1eeb C minor.", "M\\u01b0\\u1ee3n h\\u1ee3p \\u00e2m kh\\u00f4ng c\\u00f3 ngh\\u0129a l\\u00e0 chuy\\u1ec3n gi\\u1ecdng. Key ch\\u00ednh v\\u1eabn l\\u00e0 C major, v\\u00e0 ti\\u1ebfn tr\\u00ecnh th\\u01b0\\u1eddng quay v\\u1ec1 h\\u1ee3p \\u00e2m c\\u1ee7a key ch\\u00ednh ngay sau \\u0111\\u00f3."]}
L07-BCP2	L07	8	checkpoint	{"title": "Chord-scale kh\\u00f4ng ph\\u1ea3i \\u0111\\u00e1p \\u00e1n duy nh\\u1ea5t", "exercise_id": "L07-Q06", "note": "Ngh\\u0129 t\\u1edbi key center v\\u00e0 ch\\u1ee9c n\\u0103ng c\\u1ee7a h\\u1ee3p \\u00e2m."}
L07-B07	L07	9	summary	{"title": "Ghi nh\\u1edb", "items": ["Chord tone: 1, 3, 5, 7. Tension: 9, 11, 13 (b\\u1eadc 2, 4, 6 \\u1edf qu\\u00e3ng t\\u00e1m cao).", "Mode l\\u00e0 major scale b\\u1eaft \\u0111\\u1ea7u t\\u1eeb b\\u1eadc kh\\u00e1c.", "ii\\u2013V\\u2013I \\u1edf C major: Dm7 ~ D Dorian, G7 ~ G Mixolydian, Cmaj7 ~ C Ionian.", "Chord-scale l\\u00e0 c\\u00f4ng c\\u1ee5 theo ng\\u1eef c\\u1ea3nh, kh\\u00f4ng ph\\u1ea3i b\\u1ea3ng \\u0111\\u00e1p \\u00e1n tuy\\u1ec7t \\u0111\\u1ed1i."]}
L08-B01	L08	1	callout	{"title": "Tr\\u01b0\\u1edbc khi h\\u1ecdc shell voicing", "prompt": "B\\u00e0i n\\u00e0y d\\u00f9ng h\\u1ee3p \\u00e2m b\\u1ea3y v\\u00e0 guide tone c\\u1ee7a ii\\u2013V\\u2013I (b\\u00e0i v\\u1ec1 ii\\u2013V\\u2013I v\\u00e0 guide tone). N\\u1ebfu ch\\u01b0a ch\\u1eafc qu\\u00e3ng 3 v\\u00e0 qu\\u00e3ng 7 c\\u1ee7a G7 l\\u00e0 n\\u1ed1t n\\u00e0o, h\\u00e3y \\u00f4n l\\u1ea1i b\\u00e0i \\u0111\\u00f3 tr\\u01b0\\u1edbc."}
L06-B03	L06	3	glossary	{"title": "2. Thu\\u1eadt ng\\u1eef", "intro": "B\\u1ed1n thu\\u1eadt ng\\u1eef d\\u00f9ng trong c\\u1ea3 b\\u00e0i.", "terms": [{"symbol": "C minor", "term": "Key song song \\u00b7 parallel minor", "definition": "Key th\\u1ee9 c\\u00f3 c\\u00f9ng n\\u1ed1t ch\\u1ee7 v\\u1edbi key tr\\u01b0\\u1edfng. C minor t\\u1ef1 nhi\\u00ean g\\u1ed3m C\\u2013D\\u2013Eb\\u2013F\\u2013G\\u2013Ab\\u2013Bb.", "example": "Parallel minor c\\u1ee7a C major l\\u00e0 C minor"}, {"symbol": "iv", "term": "H\\u1ee3p \\u00e2m m\\u01b0\\u1ee3n \\u00b7 borrowed chord", "definition": "H\\u1ee3p \\u00e2m kh\\u00f4ng thu\\u1ed9c key ch\\u00ednh m\\u00e0 l\\u1ea5y t\\u1eeb key song song.", "example": "Fm trong C major"}, {"symbol": "Modal mixture", "term": "Pha tr\\u1ed9n \\u0111i\\u1ec7u th\\u1ee9c", "definition": "C\\u00e1ch g\\u1ecdi kh\\u00e1c c\\u1ee7a vi\\u1ec7c m\\u01b0\\u1ee3n h\\u1ee3p \\u00e2m t\\u1eeb key song song. M\\u00e0u \\u00e2m thanh \\u0111\\u1ed5i, ch\\u1ee9c n\\u0103ng kh\\u00f4ng nh\\u1ea5t thi\\u1ebft \\u0111\\u1ed5i.", "example": "C \\u2192 F \\u2192 Fm \\u2192 C"}, {"symbol": "\\u266dVI, \\u266dVII", "term": "B\\u1eadc h\\u1ea1", "definition": "D\\u1ea5u \\u266d tr\\u01b0\\u1edbc s\\u1ed1 La M\\u00e3 ngh\\u0129a l\\u00e0 root c\\u1ee7a h\\u1ee3p \\u00e2m th\\u1ea5p h\\u01a1n b\\u1eadc c\\u00f9ng s\\u1ed1 trong major m\\u1ed9t n\\u1eeda cung.", "example": "\\u266dVI trong C major l\\u00e0 Ab"}]}
L06-B04	L06	4	theory	{"title": "3. Ba h\\u1ee3p \\u00e2m m\\u01b0\\u1ee3n ph\\u1ed5 bi\\u1ebfn trong C major", "items": ["iv = Fm (F\\u2013Ab\\u2013C), m\\u01b0\\u1ee3n t\\u1eeb C minor, thay cho F (F\\u2013A\\u2013C). Kh\\u00e1c F \\u1edf n\\u1ed1t Ab so v\\u1edbi A.", "\\u266dVI = Ab (Ab\\u2013C\\u2013Eb), m\\u01b0\\u1ee3n t\\u1eeb C minor. Root Ab c\\u00e1ch C m\\u1ed9t qu\\u00e3ng 6 th\\u1ee9.", "\\u266dVII = Bb (Bb\\u2013D\\u2013F), m\\u01b0\\u1ee3n t\\u1eeb C minor. Root Bb c\\u00e1ch C m\\u1ed9t qu\\u00e3ng 7 th\\u1ee9.", "C\\u1ea3 ba h\\u1ee3p \\u00e2m c\\u00f3 n\\u1ed1t ngo\\u00e0i C major: Fm c\\u00f3 Ab, Ab c\\u00f3 Ab v\\u00e0 Eb, Bb c\\u00f3 Bb. \\u0110\\u00f3 l\\u00e0 d\\u1ea5u hi\\u1ec7u nh\\u1eadn ra h\\u1ee3p \\u00e2m m\\u01b0\\u1ee3n."]}
L06-BCP1	L06	5	checkpoint	{"title": "Nh\\u1eadn ra h\\u1ee3p \\u00e2m m\\u01b0\\u1ee3n", "exercise_id": "L06-Q01", "note": "H\\u1ee3p \\u00e2m n\\u00e0o trong C major c\\u00f3 n\\u1ed1t Ab? N\\u00f3 thay cho h\\u1ee3p \\u00e2m n\\u00e0o c\\u1ee7a key ch\\u00ednh?"}
L06-B05	L06	6	progression	{"title": "4. V\\u00ed d\\u1ee5: C \\u2013 F \\u2013 Fm \\u2013 C", "prompt": "C \\u2192 F \\u2192 Fm \\u2192 C  =  I \\u2192 IV \\u2192 iv \\u2192 I", "key": "C", "numerals": ["I", "IV", "iv", "I"]}
L06-B06	L06	7	audio	{"title": "5. Nghe tr\\u01b0\\u1edbc v\\u00e0 sau khi m\\u01b0\\u1ee3n Fm", "prompt": "Nghe C \\u2192 F \\u2192 C, r\\u1ed3i nghe C \\u2192 F \\u2192 Fm \\u2192 C. Ch\\u00fa \\u00fd Ab trong Fm l\\u00e0m m\\u00e0u \\u00e2m t\\u1ed1i \\u0111i, nh\\u01b0ng b\\u1ea1n v\\u1eabn nghe ti\\u1ebfn tr\\u00ecnh quay v\\u1ec1 C.", "progression": ["C", "F", "Fm", "C"], "key": "C", "numerals": ["I", "IV", "iv", "I"], "bpm": 72}
L06-B07	L06	8	theory	{"title": "6. M\\u01b0\\u1ee3n h\\u1ee3p \\u00e2m hay chuy\\u1ec3n gi\\u1ecdng?", "paragraphs": ["H\\u1ee3p \\u00e2m m\\u01b0\\u1ee3n \\u0111\\u1ed5i m\\u00e0u (quality) nhi\\u1ec1u h\\u01a1n \\u0111\\u1ed5i ch\\u1ee9c n\\u0103ng. Fm v\\u1eabn \\u0111\\u00f3ng vai Subdominant nh\\u01b0 F, ch\\u1ec9 nghe t\\u1ed1i h\\u01a1n.", "H\\u1ecfi \\u0111\\u1ec3 ph\\u00e2n bi\\u1ec7t: sau h\\u1ee3p \\u00e2m m\\u01b0\\u1ee3n, nh\\u1ea1c c\\u00f3 quay v\\u1ec1 key ch\\u00ednh kh\\u00f4ng? C\\u00f3 th\\u00ec key ch\\u00ednh kh\\u00f4ng \\u0111\\u1ed5i, \\u0111\\u00f3 l\\u00e0 h\\u1ee3p \\u00e2m m\\u01b0\\u1ee3n ch\\u1ee9 ch\\u01b0a ph\\u1ea3i chuy\\u1ec3n gi\\u1ecdng."]}
L06-BCP2	L06	9	checkpoint	{"title": "M\\u01b0\\u1ee3n h\\u1ee3p \\u00e2m c\\u00f3 \\u0111\\u1ed5i ch\\u1ee9c n\\u0103ng kh\\u00f4ng", "exercise_id": "L06-Q05", "note": "Ngh\\u0129 t\\u1edbi vi\\u1ec7c Fm v\\u1eabn \\u0111\\u00f3ng vai Subdominant nh\\u01b0 F."}
L06-BVD	L06	10	audio	{"status": "draft", "title": "Nghe F r\\u1ed3i Fm: \\u0111\\u1ed5i m\\u1ed9t n\\u1ed1t, \\u0111\\u1ed5i m\\u00e0u", "prompt": "Nghe C \\u2013 F \\u2013 Fm \\u2013 C. Fm m\\u01b0\\u1ee3n t\\u1eeb C minor: n\\u1ed1t A c\\u1ee7a F th\\u00e0nh Ab, m\\u00e0u s\\u00e1ng chuy\\u1ec3n sang t\\u1ed1i nh\\u01b0ng Fm v\\u1eabn \\u0111\\u1ee9ng \\u1edf v\\u1ecb tr\\u00ed b\\u1eadc IV.", "progression": ["C", "F", "Fm", "C"], "key": "C", "bpm": 72, "numerals": ["I", "IV", "iv", "I"]}
L06-B08	L06	11	summary	{"title": "Ghi nh\\u1edb", "items": ["Key song song c\\u1ee7a C major l\\u00e0 C minor; hai key c\\u00f9ng n\\u1ed1t ch\\u1ee7 C.", "H\\u1ee3p \\u00e2m m\\u01b0\\u1ee3n l\\u1ea5y t\\u1eeb key song song v\\u00e0 \\u0111\\u1eb7t v\\u00e0o key ch\\u00ednh.", "Trong C major: iv = Fm, \\u266dVI = Ab, \\u266dVII = Bb.", "M\\u01b0\\u1ee3n h\\u1ee3p \\u00e2m \\u0111\\u1ed5i m\\u00e0u \\u00e2m thanh, ch\\u01b0a ph\\u1ea3i chuy\\u1ec3n gi\\u1ecdng."]}
L07-B01	L07	1	callout	{"title": "Tr\\u01b0\\u1edbc khi h\\u1ecdc tension v\\u00e0 chord-scale", "prompt": "B\\u00e0i n\\u00e0y d\\u00f9ng h\\u1ee3p \\u00e2m b\\u1ea3y v\\u00e0 ti\\u1ebfn tr\\u00ecnh ii\\u2013V\\u2013I (b\\u00e0i v\\u1ec1 ii\\u2013V\\u2013I v\\u00e0 guide tone). N\\u1ebfu ch\\u01b0a ch\\u1eafc Dm7\\u2013G7\\u2013Cmaj7 g\\u1ed3m nh\\u1eefng n\\u1ed1t n\\u00e0o, h\\u00e3y \\u00f4n l\\u1ea1i b\\u00e0i \\u0111\\u00f3 tr\\u01b0\\u1edbc."}
L07-B02	L07	2	theory	{"title": "1. Chord tone v\\u00e0 tension", "paragraphs": ["Chord tone l\\u00e0 c\\u00e1c n\\u1ed1t t\\u1ea1o n\\u00ean h\\u1ee3p \\u00e2m b\\u1ea3y: root, qu\\u00e3ng 3, qu\\u00e3ng 5, qu\\u00e3ng 7. Cmaj7 c\\u00f3 C\\u2013E\\u2013G\\u2013B.", "Tension (c\\u00f2n g\\u1ecdi l\\u00e0 extension) l\\u00e0 n\\u1ed1t th\\u00eam ph\\u00eda tr\\u00ean h\\u1ee3p \\u00e2m b\\u1ea3y, \\u0111\\u00e1nh s\\u1ed1 9, 11, 13. \\u0110\\u00f3 l\\u00e0 c\\u00e1c n\\u1ed1t b\\u1eadc 2, 4, 6 t\\u00ednh t\\u1eeb root, nh\\u01b0ng n\\u1eb1m \\u1edf qu\\u00e3ng t\\u00e1m cao h\\u01a1n.", "Chord tone \\u0111\\u1ecbnh h\\u00ecnh h\\u1ee3p \\u00e2m. Tension ch\\u1ec9 m\\u1edf r\\u1ed9ng m\\u00e0u s\\u1eafc, n\\u00ean ch\\u1ecdn theo ng\\u1eef c\\u1ea3nh."]}
L07-B03	L07	3	theory	{"title": "2. Tension c\\u1ee7a ba h\\u1ee3p \\u00e2m trong ii\\u2013V\\u2013I \\u1edf C major", "items": ["Dm7 (D\\u2013F\\u2013A\\u2013C): 9 = E, 11 = G, 13 = B.", "G7 (G\\u2013B\\u2013D\\u2013F): 9 = A, 11 = C, 13 = E. N\\u1ed1t 11 (C) c\\u00e1ch qu\\u00e3ng 3 (B) n\\u1eeda cung n\\u00ean nhi\\u1ec1u nh\\u1ea1c s\\u0129 tr\\u00e1nh n\\u00f3 tr\\u00ean G7.", "Cmaj7 (C\\u2013E\\u2013G\\u2013B): 9 = D, 11 = F, 13 = A."]}
L07-BCP1	L07	4	checkpoint	{"title": "Chord tone tr\\u01b0\\u1edbc tension", "exercise_id": "L07-Q02", "note": "D\\u1ef1ng chord tone c\\u1ee7a Cmaj7 tr\\u01b0\\u1edbc khi th\\u00eam tension."}
L07-B04	L07	5	glossary	{"title": "3. Mode v\\u00e0 chord-scale", "intro": "Hai thu\\u1eadt ng\\u1eef d\\u00f9ng trong ph\\u1ea7n c\\u00f2n l\\u1ea1i.", "terms": [{"symbol": "Mode", "term": "\\u0110i\\u1ec7u th\\u1ee9c", "definition": "\\u00c2m giai t\\u1ea1o ra khi ch\\u01a1i c\\u00e1c n\\u1ed1t c\\u1ee7a major scale nh\\u01b0ng b\\u1eaft \\u0111\\u1ea7u t\\u1eeb m\\u1ed9t b\\u1eadc kh\\u00e1c.", "example": "D Dorian = D\\u2013E\\u2013F\\u2013G\\u2013A\\u2013B\\u2013C, c\\u00e1c n\\u1ed1t c\\u1ee7a C major b\\u1eaft \\u0111\\u1ea7u t\\u1eeb D"}, {"symbol": "Chord-scale", "term": "\\u00c2m giai g\\u1eafn v\\u1edbi h\\u1ee3p \\u00e2m", "definition": "Mode g\\u1ee3i \\u00fd cho c\\u00e1c n\\u1ed1t (k\\u1ec3 c\\u1ea3 tension) c\\u00f3 th\\u1ec3 d\\u00f9ng tr\\u00ean m\\u1ed9t h\\u1ee3p \\u00e2m, t\\u00f9y key v\\u00e0 ch\\u1ee9c n\\u0103ng.", "example": "Dm7 trong C major th\\u01b0\\u1eddng \\u0111i v\\u1edbi D Dorian"}]}
L11-BCP2	L11	9	checkpoint	{"title": "\\u0110\\u1ed5i gi\\u1ecdng cho v\\u00f2ng h\\u1ee3p \\u00e2m", "exercise_id": "L11-Q03", "note": "Vi\\u1ebft \\u00e2m giai G major tr\\u01b0\\u1edbc, r\\u1ed3i ch\\u1ecdn c\\u00e1c b\\u1eadc 1, 5, 6, 4."}
L08-B02	L08	2	theory	{"title": "1. Voicing v\\u00e0 shell voicing", "paragraphs": ["Voicing l\\u00e0 c\\u00e1ch s\\u1eafp x\\u1ebfp c\\u00e1c n\\u1ed1t c\\u1ee7a m\\u1ed9t h\\u1ee3p \\u00e2m \\u0111\\u1ec3 ch\\u01a1i. Khi ch\\u01a1i piano, b\\u1ea1n kh\\u00f4ng ph\\u1ea3i ch\\u01a1i \\u0111\\u1ee7 m\\u1ecdi chord tone.", "Shell voicing ch\\u1ec9 gi\\u1eef ba n\\u1ed1t: root, qu\\u00e3ng 3 v\\u00e0 qu\\u00e3ng 7. Qu\\u00e3ng 5 th\\u01b0\\u1eddng l\\u01b0\\u1ee3c \\u0111i v\\u00ec n\\u00f3 \\u00edt quy\\u1ebft \\u0111\\u1ecbnh m\\u00e0u c\\u1ee7a h\\u1ee3p \\u00e2m h\\u01a1n qu\\u00e3ng 3 v\\u00e0 qu\\u00e3ng 7.", "D\\u1ef1ng \\u0111\\u1ea7y \\u0111\\u1ee7 h\\u1ee3p \\u00e2m (\\u0111\\u1ee7 m\\u1ecdi chord tone) v\\u00e0 d\\u1ef1ng m\\u1ed9t voicing l\\u00e0 hai vi\\u1ec7c kh\\u00e1c nhau, n\\u00ean ch\\u1ea5m \\u0111i\\u1ec3m kh\\u00e1c nhau."]}
L08-B03	L08	3	theory	{"title": "2. Shell root\\u20133\\u20137 c\\u1ee7a ii\\u2013V\\u2013I \\u1edf C major", "items": ["Dm7: D\\u2013F\\u2013C.", "G7: G\\u2013B\\u2013F.", "Cmaj7: C\\u2013E\\u2013B."]}
L08-BCP1	L08	4	checkpoint	{"title": "D\\u1ef1ng shell G7", "exercise_id": "L08-Q03", "note": "L\\u1ea5y root, qu\\u00e3ng 3 v\\u00e0 qu\\u00e3ng 7 c\\u1ee7a G7."}
L08-B04	L08	5	theory	{"title": "3. N\\u1ed1i voicing b\\u1eb1ng guide tone", "paragraphs": ["Qu\\u00e3ng 3 v\\u00e0 qu\\u00e3ng 7 l\\u00e0 guide tone v\\u00ec ch\\u00fang d\\u1eabn tai t\\u1eeb h\\u1ee3p \\u00e2m n\\u00e0y sang h\\u1ee3p \\u00e2m k\\u1ebf ti\\u1ebfp.", "T\\u1eeb Dm7 sang G7: F (qu\\u00e3ng 3 c\\u1ee7a Dm7) gi\\u1eef nguy\\u00ean, tr\\u1edf th\\u00e0nh qu\\u00e3ng 7 c\\u1ee7a G7. C (qu\\u00e3ng 7 c\\u1ee7a Dm7) \\u0111i xu\\u1ed1ng n\\u1eeda cung th\\u00e0nh B, qu\\u00e3ng 3 c\\u1ee7a G7.", "T\\u1eeb G7 sang Cmaj7: B (qu\\u00e3ng 3 c\\u1ee7a G7) gi\\u1eef nguy\\u00ean, tr\\u1edf th\\u00e0nh qu\\u00e3ng 7 c\\u1ee7a Cmaj7. F (qu\\u00e3ng 7 c\\u1ee7a G7) \\u0111i xu\\u1ed1ng n\\u1eeda cung th\\u00e0nh E, qu\\u00e3ng 3 c\\u1ee7a Cmaj7.", "Nguy\\u00ean t\\u1eafc smooth voice leading: m\\u1ed7i n\\u1ed1t di chuy\\u1ec3n c\\u00e0ng \\u00edt c\\u00e0ng t\\u1ed1t."]}
L08-BCP2	L08	6	checkpoint	{"title": "N\\u1ed1i G7 sang Cmaj7", "exercise_id": "L08-Q05", "note": "N\\u1ed1t n\\u00e0o gi\\u1eef nguy\\u00ean, n\\u1ed1t n\\u00e0o \\u0111i xu\\u1ed1ng n\\u1eeda cung?"}
L08-B05	L08	7	audio	{"title": "4. Nghe ii\\u2013V\\u2013I", "prompt": "Nghe Dm7 \\u2192 G7 \\u2192 Cmaj7 v\\u00e0 \\u0111\\u1ec3 \\u00fd hai n\\u1ed1t \\u1edf gi\\u1eefa (qu\\u00e3ng 3 v\\u00e0 qu\\u00e3ng 7) chuy\\u1ec3n r\\u1ea5t \\u00edt.", "progression": ["Dm7", "G7", "Cmaj7"], "key": "C", "numerals": ["ii7", "V7", "Imaj7"], "bpm": 72}
L08-B06	L08	8	summary	{"title": "Ghi nh\\u1edb", "items": ["Shell voicing = root, qu\\u00e3ng 3, qu\\u00e3ng 7. Qu\\u00e3ng 5 th\\u01b0\\u1eddng l\\u01b0\\u1ee3c.", "Trong C major: Dm7 = D\\u2013F\\u2013C, G7 = G\\u2013B\\u2013F, Cmaj7 = C\\u2013E\\u2013B.", "Dm7 \\u2192 G7 \\u2192 Cmaj7: F gi\\u1eef r\\u1ed3i \\u0111i xu\\u1ed1ng E; C \\u0111i xu\\u1ed1ng B r\\u1ed3i gi\\u1eef.", "N\\u1ed1i voicing m\\u01b0\\u1ee3t: m\\u1ed7i n\\u1ed1t di chuy\\u1ec3n c\\u00e0ng \\u00edt c\\u00e0ng t\\u1ed1t."]}
L11-B01	L11	1	callout	{"title": "Tr\\u01b0\\u1edbc khi h\\u1ecdc v\\u00f2ng h\\u1ee3p \\u00e2m", "prompt": "B\\u00e0i n\\u00e0y d\\u00f9ng l\\u1ea1i h\\u1ee3p \\u00e2m tr\\u01b0\\u1edfng, h\\u1ee3p \\u00e2m th\\u1ee9 v\\u00e0 s\\u1ed1 La M\\u00e3 \\u0111\\u00e3 h\\u1ecdc \\u1edf c\\u00e1c b\\u00e0i tr\\u01b0\\u1edbc. N\\u1ebfu ch\\u01b0a ch\\u1eafc Am l\\u00e0 h\\u1ee3p \\u00e2m vi c\\u1ee7a C major, h\\u00e3y \\u00f4n l\\u1ea1i b\\u00e0i v\\u1ec1 s\\u1ed1 La M\\u00e3 tr\\u01b0\\u1edbc."}
L11-B02	L11	2	theory	{"title": "1. V\\u00f2ng h\\u1ee3p \\u00e2m l\\u00e0 g\\u00ec", "paragraphs": ["V\\u00f2ng h\\u1ee3p \\u00e2m (chord loop) l\\u00e0 m\\u1ed9t chu\\u1ed7i ng\\u1eafn, th\\u01b0\\u1eddng 4 h\\u1ee3p \\u00e2m, l\\u1eb7p \\u0111i l\\u1eb7p l\\u1ea1i su\\u1ed1t b\\u00e0i h\\u00e1t. Nhi\\u1ec1u b\\u00e0i pop ch\\u1ec9 d\\u00f9ng m\\u1ed9t v\\u00f2ng cho c\\u1ea3 \\u0111o\\u1ea1n.", "Ta ghi v\\u00f2ng b\\u1eb1ng s\\u1ed1 La M\\u00e3 (b\\u1eadc c\\u1ee7a h\\u1ee3p \\u00e2m trong gi\\u1ecdng) ch\\u1ee9 kh\\u00f4ng ghi t\\u00ean h\\u1ee3p \\u00e2m. Nh\\u1edd v\\u1eady c\\u00f9ng m\\u1ed9t v\\u00f2ng d\\u00f9ng \\u0111\\u01b0\\u1ee3c \\u1edf m\\u1ecdi gi\\u1ecdng: \\u0111\\u1ed5i gi\\u1ecdng th\\u00ec \\u0111\\u1ed5i t\\u00ean h\\u1ee3p \\u00e2m, c\\u00f2n d\\u00e3y b\\u1eadc gi\\u1eef nguy\\u00ean."]}
L11-B03	L11	3	glossary	{"title": "2. Thu\\u1eadt ng\\u1eef", "intro": "Ba thu\\u1eadt ng\\u1eef d\\u00f9ng trong c\\u1ea3 b\\u00e0i.", "terms": [{"symbol": "I\\u2013V\\u2013vi\\u2013IV", "term": "V\\u00f2ng h\\u1ee3p \\u00e2m \\u00b7 chord loop", "definition": "Chu\\u1ed7i b\\u1eadc h\\u1ee3p \\u00e2m l\\u1eb7p l\\u1ea1i. S\\u1ed1 La M\\u00e3 hoa l\\u00e0 h\\u1ee3p \\u00e2m tr\\u01b0\\u1edfng, ch\\u1eef th\\u01b0\\u1eddng l\\u00e0 h\\u1ee3p \\u00e2m th\\u1ee9.", "example": "Trong C major: C \\u2013 G \\u2013 Am \\u2013 F"}, {"symbol": "vi", "term": "H\\u1ee3p \\u00e2m b\\u1eadc 6", "definition": "H\\u1ee3p \\u00e2m th\\u1ee9 d\\u1ef1ng tr\\u00ean b\\u1eadc 6 c\\u1ee7a gi\\u1ecdng tr\\u01b0\\u1edfng, th\\u01b0\\u1eddng d\\u00f9ng \\u0111\\u1ec3 th\\u00eam m\\u00e0u bu\\u1ed3n nh\\u1eb9.", "example": "Am trong C major, Em trong G major"}, {"symbol": "Gi\\u1ecdng", "term": "Key", "definition": "N\\u1ed1t ch\\u1ee7 v\\u00e0 \\u00e2m giai l\\u00e0m chu\\u1ea9n cho c\\u00e1c b\\u1eadc. \\u0110\\u1ed5i gi\\u1ecdng l\\u00e0 d\\u1eddi c\\u1ea3 v\\u00f2ng l\\u00ean ho\\u1eb7c xu\\u1ed1ng.", "example": "C major, G major"}]}
L11-B04	L11	4	theory	{"title": "3. Ba v\\u00f2ng ph\\u1ed5 bi\\u1ebfn trong C major", "items": ["I\\u2013V\\u2013vi\\u2013IV = C \\u2013 G \\u2013 Am \\u2013 F.", "vi\\u2013IV\\u2013I\\u2013V = Am \\u2013 F \\u2013 C \\u2013 G. C\\u00f9ng b\\u1ed1n h\\u1ee3p \\u00e2m v\\u1edbi v\\u00f2ng tr\\u00ean, b\\u1eaft \\u0111\\u1ea7u t\\u1eeb vi n\\u00ean nghe bu\\u1ed3n h\\u01a1n.", "I\\u2013vi\\u2013IV\\u2013V = C \\u2013 Am \\u2013 F \\u2013 G. V\\u00f2ng n\\u00e0y th\\u01b0\\u1eddng g\\u1ecdi l\\u00e0 v\\u00f2ng '50s' v\\u00ec xu\\u1ea5t hi\\u1ec7n nhi\\u1ec1u trong nh\\u1ea1c th\\u1eadp ni\\u00ean 1950.", "C\\u1ea3 ba v\\u00f2ng ch\\u1ec9 d\\u00f9ng h\\u1ee3p \\u00e2m n\\u1eb1m trong C major (kh\\u00f4ng n\\u1ed1t l\\u1ea1 ngo\\u00e0i gi\\u1ecdng)."]}
L11-B05	L11	5	progression	{"title": "4. V\\u00ed d\\u1ee5: I \\u2013 V \\u2013 vi \\u2013 IV", "prompt": "C \\u2192 G \\u2192 Am \\u2192 F  =  I \\u2192 V \\u2192 vi \\u2192 IV", "key": "C", "numerals": ["I", "V", "vi", "IV"]}
L11-B06	L11	6	audio	{"title": "5. Nghe v\\u00f2ng I \\u2013 V \\u2013 vi \\u2013 IV", "prompt": "Nghe b\\u1ed1n h\\u1ee3p \\u00e2m r\\u1ed3i nghe v\\u00f2ng l\\u1eb7p l\\u1ea1i. Ch\\u00fa \\u00fd h\\u1ee3p \\u00e2m cu\\u1ed1i (F) t\\u1ef1 nhi\\u00ean d\\u1eabn v\\u1ec1 C \\u0111\\u1ea7u v\\u00f2ng.", "progression": ["C", "G", "Am", "F"], "key": "C", "numerals": ["I", "V", "vi", "IV"], "bpm": 80}
L11-BCP1	L11	7	checkpoint	{"title": "\\u0110\\u1ecdc m\\u1ed9t v\\u00f2ng h\\u1ee3p \\u00e2m", "exercise_id": "L11-Q01", "note": "\\u0110\\u1ed5i t\\u1eebng s\\u1ed1 La M\\u00e3 th\\u00e0nh h\\u1ee3p \\u00e2m c\\u1ee7a C major: I, V, vi, IV."}
L11-B07	L11	8	theory	{"title": "6. \\u0110\\u1ed5i gi\\u1ecdng b\\u1eb1ng s\\u1ed1 La M\\u00e3", "paragraphs": ["Mu\\u1ed1n ch\\u01a1i I\\u2013V\\u2013vi\\u2013IV \\u1edf G major, h\\u00e3y t\\u00ecm b\\u1eadc 1, 5, 6, 4 c\\u1ee7a G major: G, D, Em, C. V\\u00f2ng th\\u00e0nh G \\u2013 D \\u2013 Em \\u2013 C.", "Quy tr\\u00ecnh lu\\u00f4n gi\\u1ed1ng nhau: vi\\u1ebft \\u00e2m giai tr\\u01b0\\u1edfng c\\u1ee7a gi\\u1ecdng m\\u1edbi, r\\u1ed3i l\\u1ea5y h\\u1ee3p \\u00e2m \\u1edf c\\u00e1c b\\u1eadc c\\u1ea7n d\\u00f9ng. B\\u1eadc n\\u00e0o l\\u00e0 h\\u1ee3p \\u00e2m tr\\u01b0\\u1edfng hay th\\u1ee9 v\\u1eabn theo s\\u1ed1 La M\\u00e3 (hoa = tr\\u01b0\\u1edfng, th\\u01b0\\u1eddng = th\\u1ee9)."]}
L11-B08	L11	10	compose_link	{"title": "M\\u1edf trong Harmony Lab", "goals": ["A"], "items": ["V\\u00f2ng I\\u2013V\\u2013vi\\u2013IV trong C major n\\u1eb1m ngay trong Harmony Lab. M\\u1ed7i h\\u1ee3p \\u00e2m m\\u1ed9t \\u00f4 nh\\u1ecbp l\\u00e0 \\u0111\\u00e3 c\\u00f3 backing track 4 \\u00f4.", "Th\\u1eed \\u0111\\u1ed5i gi\\u1ecdng \\u1edf Harmony Lab v\\u00e0 nghe v\\u00f2ng v\\u1eabn 'gi\\u1ed1ng' d\\u00f9 t\\u00ean h\\u1ee3p \\u00e2m \\u0111\\u1ed5i."], "lab_key": "C", "lab_numerals": ["I", "V", "vi", "IV"]}
L11-B09	L11	11	summary	{"title": "Ghi nh\\u1edb", "items": ["V\\u00f2ng h\\u1ee3p \\u00e2m l\\u00e0 chu\\u1ed7i ng\\u1eafn l\\u1eb7p l\\u1ea1i; ghi b\\u1eb1ng s\\u1ed1 La M\\u00e3 \\u0111\\u1ec3 d\\u00f9ng \\u1edf m\\u1ecdi gi\\u1ecdng.", "C major: I\\u2013V\\u2013vi\\u2013IV = C\\u2013G\\u2013Am\\u2013F, vi\\u2013IV\\u2013I\\u2013V = Am\\u2013F\\u2013C\\u2013G, I\\u2013vi\\u2013IV\\u2013V = C\\u2013Am\\u2013F\\u2013G.", "\\u0110\\u1ed5i gi\\u1ecdng: t\\u00ecm c\\u00e1c b\\u1eadc t\\u01b0\\u01a1ng \\u1ee9ng trong \\u00e2m giai c\\u1ee7a gi\\u1ecdng m\\u1edbi."]}
L09-B01	L09	1	callout	{"status": "draft", "title": "B\\u1ea3n nh\\u00e1p, ch\\u01b0a duy\\u1ec7t", "prompt": "D\\u00e0n \\u00fd do Claude \\u0111\\u1ec1 xu\\u1ea5t \\u0111\\u1ec3 \\u0110\\u1ea1t/Astra so\\u1ea1n v\\u00e0 ki\\u1ec3m \\u0111\\u1ecbnh. Ch\\u01b0a c\\u00f3 c\\u00e2u h\\u1ecfi v\\u00e0 th\\u1ebb \\u00f4n."}
L09-B02	L09	2	theory	{"status": "draft", "title": "D\\u00e0n \\u00fd b\\u00e0i", "items": ["\\u00c2m giai th\\u1ee9 t\\u1ef1 nhi\\u00ean: c\\u00f4ng th\\u1ee9c cung/n\\u1eeda cung, so v\\u1edbi \\u00e2m giai tr\\u01b0\\u1edfng c\\u00f9ng ch\\u1ee7 \\u00e2m (b\\u1eadc 3, 6, 7 h\\u1ea1).", "Th\\u1ee9 h\\u00f2a \\u00e2m: n\\u00e2ng b\\u1eadc 7 \\u0111\\u1ec3 c\\u00f3 n\\u1ed1t d\\u1eabn; th\\u1ee9 giai \\u0111i\\u1ec7u \\u0111i l\\u00ean: n\\u00e2ng b\\u1eadc 6 v\\u00e0 7.", "Gi\\u1ecdng t\\u01b0\\u01a1ng \\u1ee9ng (A th\\u1ee9 \\u2194 C tr\\u01b0\\u1edfng) v\\u00e0 gi\\u1ecdng song song (C th\\u1ee9 \\u2194 C tr\\u01b0\\u1edfng).", "H\\u1ee3p \\u00e2m \\u0111i\\u1ec7u t\\u00ednh trong gi\\u1ecdng th\\u1ee9; V v\\u00e0 vii\\u00b0 khi d\\u00f9ng b\\u1eadc 7 n\\u00e2ng."]}
L09-B03	L09	3	compose_link	{"status": "draft", "title": "D\\u00f9ng v\\u00e0o s\\u00e1ng t\\u00e1c", "goals": ["B"], "items": ["V\\u00f2ng i \\u2013 iv \\u2013 V \\u2013 i trong gi\\u1ecdng th\\u1ee9 cho c\\u1ea3m gi\\u00e1c k\\u1ebft r\\u00f5 nh\\u1edd n\\u1ed1t d\\u1eabn \\u1edf h\\u1ee3p \\u00e2m V.", "M\\u01b0\\u1ee3n h\\u1ee3p \\u00e2m t\\u1eeb gi\\u1ecdng song song (L06) b\\u1eaft \\u0111\\u1ea7u t\\u1eeb vi\\u1ec7c bi\\u1ebft gi\\u1ecdng th\\u1ee9 c\\u00f3 nh\\u1eefng h\\u1ee3p \\u00e2m n\\u00e0o."]}
L10-B01	L10	1	callout	{"status": "draft", "title": "B\\u1ea3n nh\\u00e1p, ch\\u01b0a duy\\u1ec7t", "prompt": "D\\u00e0n \\u00fd do Claude \\u0111\\u1ec1 xu\\u1ea5t \\u0111\\u1ec3 \\u0110\\u1ea1t/Astra so\\u1ea1n v\\u00e0 ki\\u1ec3m \\u0111\\u1ecbnh. Ch\\u01b0a c\\u00f3 c\\u00e2u h\\u1ecfi v\\u00e0 th\\u1ebb \\u00f4n."}
L10-B02	L10	2	theory	{"status": "draft", "title": "D\\u00e0n \\u00fd b\\u00e0i", "items": ["Ph\\u00e1ch v\\u00e0 nh\\u1ecbp: ph\\u00e1ch m\\u1ea1nh, ph\\u00e1ch nh\\u1eb9; s\\u1ed1 ch\\u1ec9 nh\\u1ecbp cho bi\\u1ebft m\\u1ed7i \\u00f4 c\\u00f3 m\\u1ea5y ph\\u00e1ch v\\u00e0 ph\\u00e1ch l\\u00e0 n\\u1ed1t g\\u00ec.", "Tr\\u01b0\\u1eddng \\u0111\\u1ed9 v\\u00e0 d\\u1ea5u l\\u1eb7ng: tr\\u00f2n = 4 ph\\u00e1ch, tr\\u1eafng = 2, \\u0111en = 1, m\\u00f3c \\u0111\\u01a1n = 1/2 (trong 4/4).", "Ki\\u1ec3u \\u0111\\u1ec7m c\\u01a1 b\\u1ea3n: gi\\u1eef c\\u1ea3 \\u00f4, \\u0111\\u00e1nh m\\u1ed7i ph\\u00e1ch, nh\\u1ea5n ph\\u00e1ch 2 v\\u00e0 4."]}
L10-B03	L10	3	compose_link	{"status": "draft", "title": "D\\u00f9ng v\\u00e0o s\\u00e1ng t\\u00e1c", "goals": ["A"], "items": ["X\\u01b0\\u1edfng S\\u00e1ng t\\u00e1c l\\u01b0u th\\u1eddi gian theo ph\\u00e1ch (nguy\\u00ean t\\u1eafc 6): m\\u1ed7i h\\u1ee3p \\u00e2m c\\u00f3 \\u0111i\\u1ec3m b\\u1eaft \\u0111\\u1ea7u v\\u00e0 \\u0111\\u1ed9 d\\u00e0i t\\u00ednh b\\u1eb1ng ph\\u00e1ch.", "Backing track 4 \\u00f4 nh\\u1ecbp 4/4 = 16 ph\\u00e1ch; \\u0111\\u1ed5i h\\u1ee3p \\u00e2m \\u1edf ph\\u00e1ch 1 c\\u1ee7a m\\u1ed7i \\u00f4 l\\u00e0 c\\u00e1ch d\\u1ec5 nghe nh\\u1ea5t \\u0111\\u1ec3 b\\u1eaft \\u0111\\u1ea7u."]}
L12-B01	L12	1	callout	{"status": "draft", "title": "B\\u1ea3n nh\\u00e1p, ch\\u01b0a duy\\u1ec7t", "prompt": "D\\u00e0n \\u00fd do Claude \\u0111\\u1ec1 xu\\u1ea5t \\u0111\\u1ec3 \\u0110\\u1ea1t/Astra so\\u1ea1n v\\u00e0 ki\\u1ec3m \\u0111\\u1ecbnh. Ch\\u01b0a c\\u00f3 c\\u00e2u h\\u1ecfi v\\u00e0 th\\u1ebb \\u00f4n."}
L12-B02	L12	2	theory	{"status": "draft", "title": "D\\u00e0n \\u00fd b\\u00e0i", "items": ["B\\u01b0\\u1edbc 1: ghi v\\u00f2ng h\\u1ee3p \\u00e2m, g\\u00e1n s\\u1ed1 La M\\u00e3 v\\u00e0 ch\\u1ee9c n\\u0103ng.", "B\\u01b0\\u1edbc 2: ch\\u1ecdn m\\u1ed9t ch\\u1ed7 \\u0111\\u1ec3 thay: \\u0111\\u1ed9 l\\u1ea1 1 (\\u00e1t ph\\u1ee5, h\\u1ee3p \\u00e2m m\\u01b0\\u1ee3n), 2 (mode, thay tritone), 3 (chromatic mediant).", "B\\u01b0\\u1edbc 3: nghe l\\u1ea1i, vi\\u1ebft 2\\u20133 c\\u00e2u gi\\u1ea3i th\\u00edch h\\u1ee3p \\u00e2m m\\u1edbi l\\u00e0m g\\u00ec v\\u1edbi ch\\u1ee9c n\\u0103ng v\\u00e0 gi\\u1ecdng."]}
L12-B03	L12	3	compose_link	{"status": "draft", "title": "D\\u00f9ng v\\u00e0o s\\u00e1ng t\\u00e1c", "goals": ["A", "B"], "items": ["M\\u1ee5c ti\\u00eau B: v\\u00f2ng 'l\\u1ea1 nh\\u01b0ng d\\u1ec5 nghe' l\\u00e0 v\\u00f2ng gi\\u1eef khung ch\\u1ee9c n\\u0103ng T\\u2013PD\\u2013D nh\\u01b0ng \\u0111\\u1ed5i m\\u00e0u \\u1edf m\\u1ed9t ch\\u1ed7.", "Kh\\u00f4ng d\\u00f9ng b\\u00e0i c\\u00f3 b\\u1ea3n quy\\u1ec1n l\\u00e0m \\u0111\\u1ec1 (nguy\\u00ean t\\u1eafc 11); d\\u00f9ng b\\u00e0i t\\u1ef1 vi\\u1ebft ho\\u1eb7c v\\u00f2ng m\\u1eabu."]}
\.


--
-- Data for Name: lesson_progress; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.lesson_progress (id, user_id, lesson_id, status, started_at, completed_at) FROM stdin;
1	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01	completed	2026-11-30 05:25:07.789615+00	2026-11-30 05:25:08.097944+00
3	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02	completed	2026-11-30 05:25:08.137978+00	2026-11-30 05:25:08.427527+00
5	a3a00071-4241-4b79-a1a1-6ed107e5392a	L03	started	2026-11-30 05:25:08.464253+00	\N
\.


--
-- Data for Name: lesson_sources; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.lesson_sources (id, lesson_id, source_work_id, locator, note) FROM stdin;
1	L01	OMT_V2	Fundamentals → Intervals	Interval size/quality and enharmonic interval spelling.
2	L01	OMT_V2	Fundamentals → Triads	Triad structure, qualities, spelling, and listening.
3	L01	FANK_WIH	Unit 1: Music Fundamentals — scales, intervals, triads	Current official unit verified; exact current PDF page locators not locked.
4	L01	TEREFENKO_WB	Part I, Ch.1 Music Fundamentals, PDF pp. 13–22	Written notation plus interval/triad ear-training sequence.
5	L02	OMT_V2	Fundamentals → Seventh Chords	Seventh-chord structure and diatonic qualities.
6	L02	OMT_V2	Fundamentals → Roman Numerals	Relative labeling of diatonic harmony.
7	L02	FANK_WIH	Unit 1: Music Fundamentals — scales, intervals, triads	Current official unit verified; exact current PDF page locators not locked.
8	L02	FANK_WIH	Unit 2: Diatonic Harmony — Roman-numeral analysis, dominant seventh, diatonic seventh chords, smooth voice leading	Supporting cross-check; exact current PDF pages pending local PDF access.
9	L02	TEREFENKO_WB	Part I, Chs.4–5 Four-Part/Five-Part Chords, PDF pp. 29–43	Four/five-part chord construction, voicing, and ear training.
10	L03	OMT_V2	Introduction to Harmony, Cadences, and Phrase Endings	Tonic–predominant–dominant phrase model.
11	L03	FANK_WIH	Unit 2: Diatonic Harmony — Roman-numeral analysis, dominant seventh, diatonic seventh chords, smooth voice leading	Supporting cross-check; exact current PDF pages pending local PDF access.
12	L03	TEREFENKO_WB	Part I, Ch.3 Harmonic Function, PDF pp. 25–28	Written analysis, keyboard realization, and harmonic-function ear training.
13	L03	KHAIHOAN_JAZZ	Ch.1, printed pp. 21–37	Tonic/subdominant/dominant grouping and ii–V–I context.
14	L04	OMT_V2	Jazz → ii–V–I	ii–V–I schema and applied ii–V usage.
15	L04	OMT_V2	Jazz → Jazz Voicings	Smooth/lazy voice leading and voicing guidelines.
16	L04	TEREFENKO_WB	Part I, Ch.6 The II–V–I Progression, PDF pp. 44–46	Guide tones, drop-2 voicings, and functional analysis.
17	L04	KHAIHOAN_JAZZ	Ch.1, printed pp. 21–37	Tonic/subdominant/dominant grouping and ii–V–I context.
18	L04	KHAIHOAN_JAZZ	Ch.11, printed pp. 279–307	Three-note voicings, guide tones, root-motion voice leading, and advanced voicing families.
19	L05	OMT_V2	Diatonic Harmony, Tonicization, and Modulation → Tonicization	Secondary/applied dominant construction and temporary tonicization.
20	L05	FANK_WIH	Unit 3: Chromatic Harmony — Secondary Dominants; Mode Mixture	Supporting cross-check; exact current PDF pages pending local PDF access.
21	L05	KHAIHOAN_JAZZ	Ch.2, printed pp. 71–102	Secondary dominants, extended dominants, and related ii.
22	L05	TEREFENKO_WB	Part II, Ch.13 Idiomatic Jazz Progressions, PDF pp. 82–93	Applied ii–V/X and multi-key keyboard realization as later application.
23	L06	OMT_V2	Chromaticism → Modal Mixture	Borrowing from the parallel key; quality/color can change without necessarily changing function.
24	L06	FANK_WIH	Unit 3: Chromatic Harmony — Secondary Dominants; Mode Mixture	Supporting cross-check; exact current PDF pages pending local PDF access.
25	L06	KHAIHOAN_JAZZ	Ch.5, printed pp. 170–188	Modal interchange and subdominant-minor color.
26	L07	OMT_V2	Jazz → Chord-Scale Theory	Basic ii–V–I chord-scale relationships and limitations of the approach.
27	L07	OMT_V2	Jazz → Chord Symbols	Triad/seventh/extension notation and absolute chord-symbol semantics.
28	L07	TEREFENKO_WB	Part I, Chs.7–8 Modes and Chord-Scale Theory, PDF pp. 47–53	Mode construction and contextual chord-scale exercises.
29	L07	KHAIHOAN_JAZZ	Introduction + Ch.1, printed pp. 12–18 and 45–70	Chord tones, tensions, avoid-tone discussion, and chord scales.
30	L08	OMT_V2	Jazz → Jazz Voicings	Smooth/lazy voice leading and voicing guidelines.
31	L08	TEREFENKO_WB	Part II, Chs.12–14 Keyboard Textures / Idiomatic Jazz Progressions / Voicings, PDF pp. 78–103	Keyboard textures, progression realization, upper structures, and rootless formations.
32	L08	KHAIHOAN_JAZZ	Ch.11, printed pp. 279–307	Three-note voicings, guide tones, root-motion voice leading, and advanced voicing families.
33	L11	OMT_V2	Popular Music → Harmonic Schemas	Vòng hợp âm lặp lại trong nhạc pop; định vị trang do Claude đề xuất, chưa đối chiếu trang.
34	L11	OMT_V2	Fundamentals → Roman Numerals	Relative labeling of diatonic harmony.
35	L11	FANK_WIH	Unit 2: Diatonic Harmony — Roman-numeral analysis, dominant seventh, diatonic seventh chords, smooth voice leading	Supporting cross-check; exact current PDF pages pending local PDF access.
36	L09	OMT_V2	Fundamentals → Minor Scales	Định vị nguồn do Claude đề xuất, chưa đối chiếu trang; Đạt/Astra xác minh trước khi phát hành.
37	L09	FANK_WIH	Unit 1: Music Fundamentals — scales, intervals, triads	Current official unit verified; exact current PDF page locators not locked.
38	L09	TEREFENKO_WB	Part I, Ch.1 Music Fundamentals, PDF pp. 13–22	Written notation plus interval/triad ear-training sequence.
39	L10	OMT_V2	Fundamentals → Simple Meter and Time Signatures	Định vị nguồn do Claude đề xuất, chưa đối chiếu trang; Đạt/Astra xác minh trước khi phát hành.
40	L10	FANK_WIH	Unit 1: Music Fundamentals — scales, intervals, triads	Current official unit verified; exact current PDF page locators not locked.
41	L12	OMT_V2	Introduction to Harmony, Cadences, and Phrase Endings	Tonic–predominant–dominant phrase model.
42	L12	OMT_V2	Diatonic Harmony, Tonicization, and Modulation → Tonicization	Secondary/applied dominant construction and temporary tonicization.
43	L12	OMT_V2	Chromaticism → Modal Mixture	Borrowing from the parallel key; quality/color can change without necessarily changing function.
44	L12	FANK_WIH	Unit 3: Chromatic Harmony — Secondary Dominants; Mode Mixture	Supporting cross-check; exact current PDF pages pending local PDF access.
45	L12	KHAIHOAN_JAZZ	Ch.2, printed pp. 71–102	Secondary dominants, extended dominants, and related ii.
46	L12	KHAIHOAN_JAZZ	Ch.5, printed pp. 170–188	Modal interchange and subdominant-minor color.
\.


--
-- Data for Name: lessons; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.lessons (id, order_index, track, title, status, objectives, created_at, updated_at, sort_key, deleted_at, admin_meta) FROM stdin;
L01	1	M1. Nền tảng	Từ bàn phím đến hợp âm ba nốt	reviewed	["Nh\\u1eadn bi\\u1ebft t\\u00ean n\\u1ed1t v\\u00e0 t\\u1ef1 \\u0111\\u1ebfm \\u0111\\u01b0\\u1ee3c n\\u1eeda cung tr\\u00ean b\\u00e0n ph\\u00edm piano.", "Hi\\u1ec3u c\\u00e1ch \\u0111\\u1ebfm s\\u1ed1 qu\\u00e3ng v\\u00e0 \\u0111\\u1ecdc c\\u00e1c k\\u00fd hi\\u1ec7u M3, m3, P5, d5.", "D\\u1ef1ng h\\u1ee3p \\u00e2m tr\\u01b0\\u1edfng, th\\u1ee9 v\\u00e0 gi\\u1ea3m b\\u1eb1ng \\u0111\\u00fang t\\u00ean n\\u1ed1t thay v\\u00ec h\\u1ecdc thu\\u1ed9c m\\u1ed9t h\\u1ee3p \\u00e2m C.", "Kh\\u00e1m ph\\u00e1 h\\u1ee3p \\u00e2m ch\\u1ee7 tr\\u00ean 12 n\\u1ed1t g\\u1ed1c v\\u00e0 luy\\u1ec7n d\\u1ea7n 12 gi\\u1ecdng tr\\u01b0\\u1edfng + 12 gi\\u1ecdng th\\u1ee9."]	2026-11-30 05:24:19.837457+00	2026-11-30 05:24:19.837464+00	\N	\N	\N
L02	2	M1. Nền tảng	Âm giai trưởng và hợp âm bảy điệu tính	reviewed	["D\\u1ef1ng \\u00e2m giai tr\\u01b0\\u1edfng \\u0111\\u00fang th\\u1ee9 t\\u1ef1 b\\u1eadc v\\u00e0 spelling.", "Nh\\u1eadn di\\u1ec7n ch\\u1ea5t l\\u01b0\\u1ee3ng h\\u1ee3p \\u00e2m b\\u1ea3y \\u0111i\\u1ec7u t\\u00ednh trong major key.", "D\\u00f9ng chord symbol v\\u00e0 Roman numeral c\\u01a1 b\\u1ea3n cho seventh chords."]	2026-11-30 05:24:19.837465+00	2026-11-30 05:24:19.837466+00	\N	\N	\N
L03	5	M2. Hòa âm chức năng	Chức năng hòa âm: Tonic – Predominant/Subdominant – Dominant	reviewed	["Ph\\u00e2n bi\\u1ec7t tonic, predominant/subdominant v\\u00e0 dominant trong m\\u1ed9t major-key phrase \\u0111\\u01a1n gi\\u1ea3n.", "Ph\\u00e2n t\\u00edch ch\\u1ee9c n\\u0103ng theo ng\\u1eef c\\u1ea3nh thay v\\u00ec ch\\u1ec9 nh\\u00ecn chord symbol.", "Nh\\u1eadn di\\u1ec7n lu\\u1ed3ng T \\u2192 PD \\u2192 D \\u2192 T trong progression ng\\u1eafn."]	2026-11-30 05:24:19.837467+00	2026-11-30 05:24:19.837467+00	\N	\N	\N
L04	9	M4. Jazz	ii–V–I và guide-tone voice leading trên piano	reviewed	["Nh\\u1eadn di\\u1ec7n v\\u00e0 transpose ii\\u2013V\\u2013I major sang m\\u1ed9t s\\u1ed1 gi\\u1ecdng.", "X\\u00e1c \\u0111\\u1ecbnh 3rd v\\u00e0 7th nh\\u01b0 guide tones tr\\u1ecdng y\\u1ebfu c\\u1ee7a seventh chords trong b\\u00e0i.", "M\\u00f4 t\\u1ea3 voice leading m\\u01b0\\u1ee3t b\\u1eb1ng common tone v\\u00e0 chuy\\u1ec3n \\u0111\\u1ed9ng g\\u1ea7n."]	2026-11-30 05:24:19.837468+00	2026-11-30 05:24:19.837468+00	\N	\N	\N
L05	6	M2. Hòa âm chức năng	Secondary Dominants	reviewed	["Nh\\u1eadn di\\u1ec7n V7/x theo chord \\u0111\\u00edch t\\u1ea1m th\\u1eddi.", "D\\u1ef1ng secondary dominant b\\u1eb1ng dominant seventh c\\u1ee7a chord \\u0111\\u00edch.", "Ph\\u00e2n bi\\u1ec7t tonicization ng\\u1eafn v\\u1edbi modulation \\u1edf m\\u1ee9c nh\\u1eadp m\\u00f4n."]	2026-11-30 05:24:19.837469+00	2026-11-30 05:24:19.83747+00	\N	\N	\N
L06	8	M3. Pop	Modal Interchange trong Pop/Contemporary	reviewed	["Nh\\u1eadn bi\\u1ebft quan h\\u1ec7 parallel major/minor.", "Nh\\u1eadn di\\u1ec7n borrowed chord ph\\u1ed5 bi\\u1ebfn trong major-key context.", "\\u1ee8ng d\\u1ee5ng borrowed chord m\\u00e0 kh\\u00f4ng m\\u1eb7c \\u0111\\u1ecbnh \\u0111\\u00f3 l\\u00e0 modulation."]	2026-11-30 05:24:19.83747+00	2026-11-30 05:24:19.837471+00	\N	\N	\N
L07	10	M4. Jazz	Jazz Tensions, Modes và Chord-Scale Context	reviewed	["Ph\\u00e2n bi\\u1ec7t chord tones v\\u1edbi 9/11/13 trong extended-chord vocabulary.", "Nh\\u1eadn di\\u1ec7n ba chord-scale quan h\\u1ec7 c\\u01a1 b\\u1ea3n c\\u1ee7a major ii\\u2013V\\u2013I.", "Hi\\u1ec3u chord-scale l\\u00e0 c\\u00f4ng c\\u1ee5 theo context/function ch\\u1ee9 kh\\u00f4ng ph\\u1ea3i b\\u1ea3ng \\u0111\\u00e1p \\u00e1n tuy\\u1ec7t \\u0111\\u1ed1i."]	2026-11-30 05:24:19.837471+00	2026-11-30 05:24:19.837472+00	\N	\N	\N
L08	11	M4. Jazz	Jazz Piano Voicing: shell voicing và guide-tone connection	reviewed	["Ph\\u00e2n bi\\u1ec7t full chord inventory v\\u1edbi m\\u1ed9t voicing h\\u1ee3p l\\u1ec7.", "D\\u1ef1ng shell/3-note voicing root\\u20133rd\\u20137th trong ph\\u1ea1m vi lesson.", "N\\u1ed1i voicings b\\u1eb1ng common tones v\\u00e0 chuy\\u1ec3n \\u0111\\u1ed9ng g\\u1ea7n."]	2026-11-30 05:24:19.837472+00	2026-11-30 05:24:19.837473+00	\N	\N	\N
L11	7	M3. Pop	Vòng hợp âm Pop	reviewed	["Nh\\u1eadn ra c\\u00e1c v\\u00f2ng h\\u1ee3p \\u00e2m Pop th\\u01b0\\u1eddng g\\u1eb7p b\\u1eb1ng s\\u1ed1 La M\\u00e3: I\\u2013V\\u2013vi\\u2013IV, vi\\u2013IV\\u2013I\\u2013V, I\\u2013vi\\u2013IV\\u2013V.", "Chuy\\u1ec3n m\\u1ed9t v\\u00f2ng h\\u1ee3p \\u00e2m sang gi\\u1ecdng kh\\u00e1c b\\u1eb1ng s\\u1ed1 La M\\u00e3.", "M\\u1edf v\\u00f2ng v\\u1eeba h\\u1ecdc trong Harmony Lab v\\u00e0 nghe n\\u00f3 ch\\u1ea1y v\\u1edbi ki\\u1ec3u \\u0111\\u1ec7m."]	2026-11-30 05:24:19.837474+00	2026-11-30 05:24:19.837474+00	\N	\N	\N
L09	3	M1. Nền tảng	Âm giai thứ và giọng thứ	draft	["D\\u1ef1ng \\u00e2m giai th\\u1ee9 t\\u1ef1 nhi\\u00ean, th\\u1ee9 h\\u00f2a \\u00e2m v\\u00e0 th\\u1ee9 giai \\u0111i\\u1ec7u (\\u0111i l\\u00ean) tr\\u00ean m\\u1ed9t n\\u1ed1t g\\u1ed1c b\\u1ea5t k\\u1ef3.", "T\\u00ecm gi\\u1ecdng th\\u1ee9 t\\u01b0\\u01a1ng \\u1ee9ng (c\\u00f9ng h\\u00f3a bi\\u1ec3u) v\\u00e0 gi\\u1ecdng th\\u1ee9 song song (c\\u00f9ng ch\\u1ee7 \\u00e2m) c\\u1ee7a m\\u1ed9t gi\\u1ecdng tr\\u01b0\\u1edfng.", "G\\u1ecdi t\\u00ean h\\u1ee3p \\u00e2m \\u0111i\\u1ec7u t\\u00ednh trong gi\\u1ecdng th\\u1ee9 v\\u00e0 gi\\u1ea3i th\\u00edch v\\u00ec sao b\\u1eadc V th\\u01b0\\u1eddng l\\u00e0 h\\u1ee3p \\u00e2m tr\\u01b0\\u1edfng."]	2026-11-30 05:24:19.837475+00	2026-11-30 05:24:19.837475+00	\N	\N	\N
L10	4	M1. Nền tảng	Nhịp, phách và tiết tấu cơ bản	draft	["Ph\\u00e2n bi\\u1ec7t ph\\u00e1ch, \\u00f4 nh\\u1ecbp v\\u00e0 s\\u1ed1 ch\\u1ec9 nh\\u1ecbp 4/4, 3/4.", "\\u0110\\u1ecdc tr\\u01b0\\u1eddng \\u0111\\u1ed9 n\\u1ed1t tr\\u00f2n, tr\\u1eafng, \\u0111en, m\\u00f3c \\u0111\\u01a1n v\\u00e0 d\\u1ea5u l\\u1eb7ng t\\u01b0\\u01a1ng \\u1ee9ng.", "X\\u1ebfp h\\u1ee3p \\u00e2m theo ph\\u00e1ch \\u0111\\u1ec3 d\\u1ef1ng m\\u1ed9t backing track ng\\u1eafn."]	2026-11-30 05:24:19.837476+00	2026-11-30 05:24:19.837476+00	\N	\N	\N
L12	12	M5. Thực hành tích hợp	Phân tích và phối lại một ca khúc	draft	["Ph\\u00e2n t\\u00edch v\\u00f2ng h\\u1ee3p \\u00e2m c\\u1ee7a m\\u1ed9t b\\u00e0i t\\u1ef1 s\\u00e1ng t\\u00e1c ho\\u1eb7c b\\u00e0i m\\u1eabu kh\\u00f4ng b\\u1ea3n quy\\u1ec1n b\\u1eb1ng s\\u1ed1 La M\\u00e3 v\\u00e0 ch\\u1ee9c n\\u0103ng T\\u2013PD\\u2013D.", "Thay m\\u1ed9t h\\u1ee3p \\u00e2m theo thang \\u0111\\u1ed9 l\\u1ea1 0\\u20133 v\\u00e0 gi\\u1ea3i th\\u00edch v\\u00ec sao n\\u00f3 nghe l\\u1ea1 m\\u00e0 v\\u1eabn d\\u1ec5 nghe.", "Xu\\u1ea5t backing track t\\u1eeb x\\u01b0\\u1edfng S\\u00e1ng t\\u00e1c (d\\u1ef1 \\u00e1n cu\\u1ed1i, ch\\u1ec9 ph\\u00e2n t\\u00edch, kh\\u00f4ng t\\u00ednh mastery)."]	2026-11-30 05:24:19.837477+00	2026-11-30 05:24:19.837477+00	\N	\N	\N
\.


--
-- Data for Name: mastery_events; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.mastery_events (id, user_id, skill_id, source, source_id, result, counted, score_before, score_after, vn_day, created_at) FROM stdin;
1	a3a00071-4241-4b79-a1a1-6ed107e5392a	interval.naming	attempt	3a7fd18e-a135-4496-998c-b0d8f966b3a2	1	t	\N	0.3	2026-11-30	2026-11-30 05:25:07.84493+00
2	a3a00071-4241-4b79-a1a1-6ed107e5392a	chord.triad_build	attempt	4cafbed9-3e21-4093-9074-f87364c09e48	1	t	\N	0.3	2026-11-30	2026-11-30 05:25:07.88066+00
3	a3a00071-4241-4b79-a1a1-6ed107e5392a	chord.triad_formula	attempt	b4a23d63-0068-427e-8489-b6c740f86d7c	1	t	\N	0.3	2026-11-30	2026-11-30 05:25:07.899674+00
4	a3a00071-4241-4b79-a1a1-6ed107e5392a	chord.triad_build	attempt	676f71df-0d0b-4cf8-a261-f5a21b1b74b9	1	t	0.3	0.51	2026-11-30	2026-11-30 05:25:07.916962+00
5	a3a00071-4241-4b79-a1a1-6ed107e5392a	pitch.spelling	attempt	a060c48c-2cb3-4d5d-ae30-4cdd4e1a2443	1	t	\N	0.3	2026-11-30	2026-11-30 05:25:07.937733+00
6	a3a00071-4241-4b79-a1a1-6ed107e5392a	chord.triad_build	attempt	e9b2fe8b-d0b8-4d53-9ac2-cea9e6a675ef	1	t	0.51	0.657	2026-11-30	2026-11-30 05:25:07.965564+00
7	a3a00071-4241-4b79-a1a1-6ed107e5392a	pitch.spelling	attempt	9a8f5d5b-e4cf-4b71-af5e-058ccb094291	1	t	0.3	0.51	2026-11-30	2026-11-30 05:25:07.98397+00
8	a3a00071-4241-4b79-a1a1-6ed107e5392a	pitch.spelling	attempt	d552d3b2-5b9a-4543-91c6-6fdd4e468efe	1	t	0.51	0.657	2026-11-30	2026-11-30 05:25:08.010203+00
9	a3a00071-4241-4b79-a1a1-6ed107e5392a	interval.naming	attempt	47467225-5218-4033-94db-6c17e7a8933b	1	t	0.3	0.51	2026-11-30	2026-11-30 05:25:08.029426+00
10	a3a00071-4241-4b79-a1a1-6ed107e5392a	interval.naming	attempt	75cb52c7-a12f-4864-ac4a-025d34926942	1	t	0.51	0.657	2026-11-30	2026-11-30 05:25:08.046268+00
11	a3a00071-4241-4b79-a1a1-6ed107e5392a	chord.triad_formula	attempt	41632b1d-0271-4c83-9c74-814e052133ba	1	t	0.3	0.51	2026-11-30	2026-11-30 05:25:08.063561+00
12	a3a00071-4241-4b79-a1a1-6ed107e5392a	chord.triad_formula	attempt	c9d2de8a-4637-4a81-8208-777c3e7dc653	1	t	0.51	0.657	2026-11-30	2026-11-30 05:25:08.081244+00
13	a3a00071-4241-4b79-a1a1-6ed107e5392a	scale.major	attempt	7dea18dc-e94f-474f-9557-3f5875089b51	1	t	\N	0.3	2026-11-30	2026-11-30 05:25:08.1845+00
14	a3a00071-4241-4b79-a1a1-6ed107e5392a	chord.seventh_build	attempt	b1f2fd3e-044a-4fce-bcf3-cb50ba557a8b	1	t	\N	0.3	2026-11-30	2026-11-30 05:25:08.200597+00
15	a3a00071-4241-4b79-a1a1-6ed107e5392a	roman.major_seventh	attempt	7e24d0b5-5ebc-4b50-8b14-6b7db1e77949	1	t	\N	0.3	2026-11-30	2026-11-30 05:25:08.221782+00
16	a3a00071-4241-4b79-a1a1-6ed107e5392a	chord.seventh_quality	attempt	67f8d2e6-d3b4-47e9-b7af-501b6d1e4210	1	t	\N	0.3	2026-11-30	2026-11-30 05:25:08.259424+00
17	a3a00071-4241-4b79-a1a1-6ed107e5392a	chord.seventh_quality	attempt	dda48202-b16b-4259-ab55-cf785a5f4067	1	t	0.3	0.51	2026-11-30	2026-11-30 05:25:08.275789+00
18	a3a00071-4241-4b79-a1a1-6ed107e5392a	chord.seventh_build	attempt	ed0e7d8e-018b-439e-b258-cc866ca20d1b	1	t	0.3	0.51	2026-11-30	2026-11-30 05:25:08.300272+00
19	a3a00071-4241-4b79-a1a1-6ed107e5392a	chord.seventh_quality	attempt	e00eb05e-a395-4d88-8b73-3e282ef5515a	1	t	0.51	0.657	2026-11-30	2026-11-30 05:25:08.317651+00
20	a3a00071-4241-4b79-a1a1-6ed107e5392a	chord.seventh_build	attempt	72c0cc09-bd5b-49a7-a932-cfab93a86a52	1	t	0.51	0.657	2026-11-30	2026-11-30 05:25:08.343026+00
21	a3a00071-4241-4b79-a1a1-6ed107e5392a	roman.major_seventh	attempt	3d4df029-f2fe-4218-a554-9f716c0ac5e4	1	t	0.3	0.51	2026-11-30	2026-11-30 05:25:08.359803+00
22	a3a00071-4241-4b79-a1a1-6ed107e5392a	roman.major_seventh	attempt	c0738d29-189b-4e46-8bd7-b0512d0d682f	1	t	0.51	0.657	2026-11-30	2026-11-30 05:25:08.376593+00
23	a3a00071-4241-4b79-a1a1-6ed107e5392a	scale.major	attempt	2891ac31-ba91-40b5-aa5b-8b2fb9747ec5	1	t	0.3	0.51	2026-11-30	2026-11-30 05:25:08.393146+00
24	a3a00071-4241-4b79-a1a1-6ed107e5392a	scale.major	attempt	121bf08a-d181-4332-b923-4fb7ce31733e	1	t	0.51	0.657	2026-11-30	2026-11-30 05:25:08.411188+00
25	a3a00071-4241-4b79-a1a1-6ed107e5392a	function.tonic	placement	L03-Q01-v1	0.65	t	\N	0.65	2026-11-30	2026-11-30 05:25:23.399439+00
26	a3a00071-4241-4b79-a1a1-6ed107e5392a	function.dominant	placement	L03-Q03-v1	0	t	\N	0	2026-11-30	2026-11-30 05:25:23.399439+00
27	a3a00071-4241-4b79-a1a1-6ed107e5392a	function.progression	placement	L03-Q04-v2	0.65	t	\N	0.65	2026-11-30	2026-11-30 05:25:23.399439+00
28	a3a00071-4241-4b79-a1a1-6ed107e5392a	progression.ii_v_i	placement	L04-Q01-v1	0	t	\N	0	2026-11-30	2026-11-30 05:25:23.399439+00
29	a3a00071-4241-4b79-a1a1-6ed107e5392a	interval.naming	attempt	4d2dabd6-b741-46a1-af2b-19b462601f59	\N	f	0.657	0.657	2026-11-30	2026-11-30 05:25:23.48212+00
30	a3a00071-4241-4b79-a1a1-6ed107e5392a	chord.triad_build	attempt	318066b0-c7f0-45fa-aff1-93e92de96593	\N	f	0.657	0.657	2026-11-30	2026-11-30 05:25:23.499186+00
31	a3a00071-4241-4b79-a1a1-6ed107e5392a	chord.triad_formula	attempt	30039d32-954a-4a28-bc5a-0f856d99db95	\N	f	0.657	0.657	2026-11-30	2026-11-30 05:25:23.513945+00
32	a3a00071-4241-4b79-a1a1-6ed107e5392a	chord.triad_build	attempt	a7492cbf-dd90-46aa-8a57-c267cca4ec2f	\N	f	0.657	0.657	2026-11-30	2026-11-30 05:25:23.529094+00
33	a3a00071-4241-4b79-a1a1-6ed107e5392a	pitch.spelling	attempt	6de5dae2-fdf2-49bb-8f71-4c73758d3ef5	0	t	0.657	0.45990000000000003	2026-11-30	2026-11-30 05:25:23.546501+00
34	a3a00071-4241-4b79-a1a1-6ed107e5392a	pitch.spelling	attempt	654b0b99-45cd-4615-953a-45ba3ea3c1d6	0.5	t	0.45990000000000003	0.47193	2026-11-30	2026-11-30 05:25:23.56554+00
35	a3a00071-4241-4b79-a1a1-6ed107e5392a	chord.triad_build	attempt	adc5f813-0dcd-44d5-9820-134d4daa1d69	\N	f	0.657	0.657	2026-11-30	2026-11-30 05:25:23.581735+00
36	a3a00071-4241-4b79-a1a1-6ed107e5392a	pitch.spelling	attempt	bc8929f7-1536-4055-88e3-d878c46352c4	\N	f	0.47193	0.47193	2026-11-30	2026-11-30 05:25:23.599082+00
37	a3a00071-4241-4b79-a1a1-6ed107e5392a	pitch.spelling	attempt	ba99e28d-82af-495f-8164-37830d368cc0	\N	f	0.47193	0.47193	2026-11-30	2026-11-30 05:25:23.616633+00
38	a3a00071-4241-4b79-a1a1-6ed107e5392a	interval.naming	attempt	b48f5d75-f5a9-48d4-99f9-38e09b361931	0	t	0.657	0.45990000000000003	2026-11-30	2026-11-30 05:25:23.63552+00
39	a3a00071-4241-4b79-a1a1-6ed107e5392a	interval.naming	attempt	2a2a09c8-bdb4-4e8a-a802-ea0cc2ac8274	0.5	t	0.45990000000000003	0.47193	2026-11-30	2026-11-30 05:25:23.652984+00
40	a3a00071-4241-4b79-a1a1-6ed107e5392a	interval.naming	attempt	18639e68-1b45-466e-abe6-7ba38ee47d43	\N	f	0.47193	0.47193	2026-11-30	2026-11-30 05:25:23.667707+00
41	a3a00071-4241-4b79-a1a1-6ed107e5392a	chord.triad_formula	attempt	8a714840-9753-483d-877e-1e59203f6f0c	\N	f	0.657	0.657	2026-11-30	2026-11-30 05:25:23.684183+00
42	a3a00071-4241-4b79-a1a1-6ed107e5392a	chord.triad_formula	attempt	6f0bfb1a-5908-4c1f-927f-5c3009b4deff	\N	f	0.657	0.657	2026-11-30	2026-11-30 05:25:23.700915+00
43	a3a00071-4241-4b79-a1a1-6ed107e5392a	scale.major	attempt	d7e3a5fd-a5ad-43c5-8f20-32ac137addd4	\N	f	0.657	0.657	2026-11-30	2026-11-30 05:25:23.760043+00
44	a3a00071-4241-4b79-a1a1-6ed107e5392a	chord.seventh_build	attempt	84a1d467-6ead-488c-bdd8-05fba69eb5ca	\N	f	0.657	0.657	2026-11-30	2026-11-30 05:25:23.776645+00
45	a3a00071-4241-4b79-a1a1-6ed107e5392a	roman.major_seventh	attempt	407f04a8-fd7d-4bd9-9e9d-4ccd73ec4d87	\N	f	0.657	0.657	2026-11-30	2026-11-30 05:25:23.79308+00
46	a3a00071-4241-4b79-a1a1-6ed107e5392a	chord.seventh_quality	attempt	18dc6d5d-cdf2-4faf-9442-ab25c7cc557d	\N	f	0.657	0.657	2026-11-30	2026-11-30 05:25:23.810997+00
47	a3a00071-4241-4b79-a1a1-6ed107e5392a	chord.seventh_quality	attempt	5628a790-3d64-4a39-a300-c7d739d7739b	\N	f	0.657	0.657	2026-11-30	2026-11-30 05:25:23.828182+00
48	a3a00071-4241-4b79-a1a1-6ed107e5392a	chord.seventh_build	attempt	d727c339-6d70-4df9-be25-f83a1a22d91a	\N	f	0.657	0.657	2026-11-30	2026-11-30 05:25:23.846361+00
49	a3a00071-4241-4b79-a1a1-6ed107e5392a	chord.seventh_quality	attempt	5462af30-4243-41dc-bb50-b3d741f9803c	\N	f	0.657	0.657	2026-11-30	2026-11-30 05:25:23.865476+00
50	a3a00071-4241-4b79-a1a1-6ed107e5392a	chord.seventh_build	attempt	a58c1d4b-f7bd-45b4-a3f4-0d692b3b807e	\N	f	0.657	0.657	2026-11-30	2026-11-30 05:25:23.893289+00
51	a3a00071-4241-4b79-a1a1-6ed107e5392a	roman.major_seventh	attempt	49d4fe03-8754-4708-89e0-3d904fb268dc	\N	f	0.657	0.657	2026-11-30	2026-11-30 05:25:23.912194+00
52	a3a00071-4241-4b79-a1a1-6ed107e5392a	roman.major_seventh	attempt	ea4cf425-0279-458e-8971-fffe568ab410	\N	f	0.657	0.657	2026-11-30	2026-11-30 05:25:23.92851+00
53	a3a00071-4241-4b79-a1a1-6ed107e5392a	scale.major	attempt	d6ac810a-dfe9-4a72-8d9f-59bf7f8ea956	\N	f	0.657	0.657	2026-11-30	2026-11-30 05:25:23.945361+00
54	a3a00071-4241-4b79-a1a1-6ed107e5392a	scale.major	attempt	1347c563-9c79-4a62-a11d-9892c293caad	\N	f	0.657	0.657	2026-11-30	2026-11-30 05:25:23.962398+00
\.


--
-- Data for Name: mastery_states; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.mastery_states (id, user_id, skill_id, score, attempts_count, last_error_code, updated_at) FROM stdin;
9	a3a00071-4241-4b79-a1a1-6ed107e5392a	function.tonic	0.65	1	\N	2026-11-30 05:25:23.399439+00
10	a3a00071-4241-4b79-a1a1-6ed107e5392a	function.dominant	0	1	\N	2026-11-30 05:25:23.399439+00
11	a3a00071-4241-4b79-a1a1-6ed107e5392a	function.progression	0.65	1	\N	2026-11-30 05:25:23.399439+00
12	a3a00071-4241-4b79-a1a1-6ed107e5392a	progression.ii_v_i	0	1	\N	2026-11-30 05:25:23.399439+00
2	a3a00071-4241-4b79-a1a1-6ed107e5392a	chord.triad_build	0.657	6	\N	2026-11-30 05:25:23.581735+00
4	a3a00071-4241-4b79-a1a1-6ed107e5392a	pitch.spelling	0.47193	7	INCORRECT_ANSWER	2026-11-30 05:25:23.616633+00
1	a3a00071-4241-4b79-a1a1-6ed107e5392a	interval.naming	0.47193	7	INCORRECT_ANSWER	2026-11-30 05:25:23.667707+00
3	a3a00071-4241-4b79-a1a1-6ed107e5392a	chord.triad_formula	0.657	6	\N	2026-11-30 05:25:23.700915+00
8	a3a00071-4241-4b79-a1a1-6ed107e5392a	chord.seventh_quality	0.657	6	\N	2026-11-30 05:25:23.865476+00
6	a3a00071-4241-4b79-a1a1-6ed107e5392a	chord.seventh_build	0.657	6	\N	2026-11-30 05:25:23.893289+00
7	a3a00071-4241-4b79-a1a1-6ed107e5392a	roman.major_seventh	0.657	6	\N	2026-11-30 05:25:23.92851+00
5	a3a00071-4241-4b79-a1a1-6ed107e5392a	scale.major	0.657	6	\N	2026-11-30 05:25:23.962398+00
\.


--
-- Data for Name: media_files; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.media_files (id, filename, content_type, size, data, created_by, created_at) FROM stdin;
\.


--
-- Data for Name: password_reset_tokens; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.password_reset_tokens (id, user_id, token_hash, created_at, expires_at, used_at, requested_ip) FROM stdin;
\.


--
-- Data for Name: placement_results; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.placement_results (user_id, status, answers, taken_count, completed_at) FROM stdin;
a3a00071-4241-4b79-a1a1-6ed107e5392a	completed	[{"exercise_version_id": "L01-Q05-v6", "skill_id": "pitch.spelling", "answer": "Ch\\u1ec9 Gb m\\u1edbi l\\u00e0 t\\u00ean \\u0111\\u00fang, F# l\\u00e0 t\\u00ean sai", "correct": false}, {"exercise_version_id": "L01-Q01-v4", "skill_id": "interval.naming", "answer": "P5", "correct": false}, {"exercise_version_id": "L01-Q03-v5", "skill_id": "chord.triad_formula", "answer": "1-b3-5", "correct": true}, {"exercise_version_id": "L01-Q02-v4", "skill_id": "chord.triad_build", "answer": "G B D", "correct": true}, {"exercise_version_id": "L02-Q01-v1", "skill_id": "scale.major", "answer": "G A B C D E F#", "correct": true}, {"exercise_version_id": "L02-Q04-v1", "skill_id": "chord.seventh_quality", "answer": "Gm7", "correct": false}, {"exercise_version_id": "L02-Q02-v1", "skill_id": "chord.seventh_build", "answer": "C E G B", "correct": true}, {"exercise_version_id": "L02-Q03-v1", "skill_id": "roman.major_seventh", "answer": "ii7", "correct": true}, {"exercise_version_id": "L03-Q01-v1", "skill_id": "function.tonic", "answer": "Tonic", "correct": true}, {"exercise_version_id": "L03-Q03-v1", "skill_id": "function.dominant", "answer": "Modal", "correct": false}, {"exercise_version_id": "L03-Q04-v2", "skill_id": "function.progression", "answer": "t-pd-d-t", "correct": true}, {"exercise_version_id": "L04-Q01-v1", "skill_id": "progression.ii_v_i", "answer": "Em7-Am7-Dm7", "correct": false}]	1	2026-11-30 05:25:23.399439+00
\.


--
-- Data for Name: practice_attempts; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.practice_attempts (id, user_id, kind, level, question, answer, correct, primary_error, is_test, created_at) FROM stdin;
\.


--
-- Data for Name: recommendation_logs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.recommendation_logs (id, user_id, lesson_ids, scores, explanation, context, clicked_lesson_id, clicked_at, created_at) FROM stdin;
\.


--
-- Data for Name: refresh_tokens; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.refresh_tokens (id, user_id, token_hash, expires_at, revoked_at, created_at, remember, session_started_at) FROM stdin;
\.


--
-- Data for Name: review_attempts; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.review_attempts (id, review_state_id, answer, correct, rating, response_time_ms, created_at, due_before) FROM stdin;
\.


--
-- Data for Name: review_items; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.review_items (id, lesson_id, skill_id, mode, front, back, grading_strategy, answer_key, grader_config, provenance, deleted_at) FROM stdin;
L01-F01	L01	interval.naming	recall	Quãng F–A?	M3 · 4 nửa cung	exact	{"expected": "M3"}	{"case_sensitive": true}	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Intervals", "note": "Interval size/quality and enharmonic interval spelling."}]	\N
L01-F02	L01	interval.naming	recall	Quãng D–F?	m3 · 3 nửa cung	exact	{"expected": "m3"}	{"case_sensitive": true}	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Intervals", "note": "Interval size/quality and enharmonic interval spelling."}]	\N
L01-F03	L01	interval.naming	recall	Quãng G–D?	P5 · 7 nửa cung	exact	{"expected": "P5"}	{"case_sensitive": true}	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Intervals", "note": "Interval size/quality and enharmonic interval spelling."}]	\N
L01-F04	L01	interval.naming	recall	Quãng B–F?	d5 · 6 nửa cung	exact	{"expected": "d5"}	{"case_sensitive": true}	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Intervals", "note": "Interval size/quality and enharmonic interval spelling."}]	\N
L01-F05	L01	chord.triad_build	build	Dựng hợp âm F major (F trưởng): gồm những nốt nào?	F–A–C	music_engine	{"expected": ["F", "A", "C"]}	{"kind": "build_chord", "symbol": "F"}	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Triads", "note": "Triad structure, qualities, spelling, and listening."}]	\N
L01-F06	L01	chord.triad_build	build	Dựng hợp âm A minor (A thứ): gồm những nốt nào?	A–C–E	music_engine	{"expected": ["A", "C", "E"]}	{"kind": "build_chord", "symbol": "Am"}	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Triads", "note": "Triad structure, qualities, spelling, and listening."}]	\N
L01-F07	L01	chord.triad_build	build	Dựng hợp âm B diminished (B giảm): gồm những nốt nào?	B–D–F	music_engine	{"expected": ["B", "D", "F"]}	{"kind": "build_chord", "symbol": "Bdim"}	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Triads", "note": "Triad structure, qualities, spelling, and listening."}]	\N
L01-F08	L01	pitch.spelling	context	Muốn viết một quãng 3 phía trên D, nốt trên phải thuộc họ chữ nào?	Họ F (F, Fb hoặc F# tùy chất lượng quãng).	rubric	{"accepted": ["f", "h\\u1ecd f", "ho f"]}	{"mode": "contains_any", "strip_accents": true}	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Intervals", "note": "Interval size/quality and enharmonic interval spelling."}, {"source_id": "FANK_WIH", "locator": "Unit 1: Music Fundamentals \\u2014 scales, intervals, triads", "note": "Current official unit verified; exact current PDF page locators not locked."}]	\N
L02-F01	L02	scale.major	build	Viết âm giai G major (G trưởng), đi lên, không lặp chủ âm	G–A–B–C–D–E–F#	music_engine	{"expected": ["G", "A", "B", "C", "D", "E", "F#"]}	{"kind": "build_scale", "tonic": "G", "scale_type": "major"}	[{"source_id": "FANK_WIH", "locator": "Unit 1: Music Fundamentals \\u2014 scales, intervals, triads", "note": "Current official unit verified; exact current PDF page locators not locked."}]	\N
L02-F02	L02	chord.seventh_build	build	Dựng hợp âm Cmaj7: gồm những nốt nào?	C–E–G–B	music_engine	{"expected": ["C", "E", "G", "B"]}	{"kind": "build_chord", "symbol": "Cmaj7"}	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Seventh Chords", "note": "Seventh-chord structure and diatonic qualities."}]	\N
L02-F03	L02	chord.seventh_build	build	Dựng hợp âm Dm7: gồm những nốt nào?	D–F–A–C	music_engine	{"expected": ["D", "F", "A", "C"]}	{"kind": "build_chord", "symbol": "Dm7"}	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Seventh Chords", "note": "Seventh-chord structure and diatonic qualities."}]	\N
L02-F04	L02	roman.major_seventh	context	Trong giọng C major, hợp âm V7 là hợp âm nào?	G7	exact	{"expected": "G7"}	{}	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Seventh Chords", "note": "Seventh-chord structure and diatonic qualities."}]	\N
L02-F05	L02	roman.major_seventh	context	Trong giọng C major, hợp âm ii7 là hợp âm nào?	Dm7	exact	{"expected": "Dm7"}	{}	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Seventh Chords", "note": "Seventh-chord structure and diatonic qualities."}]	\N
L02-F06	L02	roman.major_seventh	context	Trong giọng C major, hợp âm viiø7 là hợp âm nào?	Bm7b5	exact	{"expected": "Bm7b5"}	{}	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Seventh Chords", "note": "Seventh-chord structure and diatonic qualities."}]	\N
L02-F07	L02	chord.seventh_quality	recall	Hợp âm bảy át (dominant seventh) = hợp âm ba loại gì + quãng 7 loại gì?	Major triad + minor seventh	rubric	{"accepted": ["major triad + minor seventh", "major + minor seventh", "tr\\u01b0\\u1edfng + b\\u1ea3y th\\u1ee9", "truong + bay thu"]}	{"mode": "contains_any", "strip_accents": true}	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Seventh Chords", "note": "Seventh-chord structure and diatonic qualities."}]	\N
L02-F08	L02	roman.major_seventh	recall	Roman numeral của Dm7 trong C major	ii7	music_engine	{"expected": "ii7"}	{"kind": "roman_numeral", "key": "C", "chord": "Dm7"}	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Roman Numerals", "note": "Relative labeling of diatonic harmony."}]	\N
L03-F01	L03	function.tonic	recall	Chức năng Tonic tạo cảm giác gì trong giọng?	Ổn định / điểm quy chiếu của giọng.	rubric	{"accepted": ["\\u1ed5n \\u0111\\u1ecbnh", "on dinh", "\\u0111i\\u1ec3m quy chi\\u1ebfu", "diem quy chieu", "home", "resolution"]}	{"mode": "contains_any", "strip_accents": true}	[{"source_id": "OMT_V2", "locator": "Introduction to Harmony, Cadences, and Phrase Endings", "note": "Tonic\\u2013predominant\\u2013dominant phrase model."}]	\N
L03-F02	L03	function.predominant	recall	Chức năng Predominant/Subdominant làm nhiệm vụ gì?	Rời tonic và chuẩn bị dominant.	rubric	{"accepted": ["chu\\u1ea9n b\\u1ecb dominant", "chuan bi dominant", "predominant", "subdominant"]}	{"mode": "contains_any", "strip_accents": true}	[{"source_id": "OMT_V2", "locator": "Introduction to Harmony, Cadences, and Phrase Endings", "note": "Tonic\\u2013predominant\\u2013dominant phrase model."}]	\N
L03-F03	L03	function.dominant	recall	Chức năng Dominant tạo lực hướng về đâu?	Tạo lực hướng/giải quyết về tonic.	rubric	{"accepted": ["v\\u1ec1 tonic", "ve tonic", "resolve tonic", "dominant"]}	{"mode": "contains_any", "strip_accents": true}	[{"source_id": "OMT_V2", "locator": "Introduction to Harmony, Cadences, and Phrase Endings", "note": "Tonic\\u2013predominant\\u2013dominant phrase model."}]	\N
L03-F04	L03	function.tonic	context	Cmaj7 trong C major (ổn định cuối phrase)	Tonic	exact	{"expected": "Tonic"}	{}	[{"source_id": "OMT_V2", "locator": "Introduction to Harmony, Cadences, and Phrase Endings", "note": "Tonic\\u2013predominant\\u2013dominant phrase model."}]	\N
L08-F02	L08	voicing.shell	build	G7 shell root–3–7	G–B–F	rubric	{"accepted": ["g b f", "g,b,f", "g-b-f"]}	{"mode": "equals_any", "normalize_dashes": true}	[{"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.11, printed pp. 279\\u2013307", "note": "Three-note voicings, guide tones, root-motion voice leading, and advanced voicing families."}]	\N
L03-F05	L03	function.predominant	context	Dm7 trong Dm7–G7–Cmaj7	Predominant/Subdominant	rubric	{"accepted": ["predominant", "subdominant"]}	{"mode": "equals_any"}	[{"source_id": "OMT_V2", "locator": "Introduction to Harmony, Cadences, and Phrase Endings", "note": "Tonic\\u2013predominant\\u2013dominant phrase model."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.1, printed pp. 21\\u201337", "note": "Tonic/subdominant/dominant grouping and ii\\u2013V\\u2013I context."}]	\N
L03-F06	L03	function.dominant	context	G7 trong Dm7–G7–Cmaj7	Dominant	exact	{"expected": "Dominant"}	{}	[{"source_id": "OMT_V2", "locator": "Introduction to Harmony, Cadences, and Phrase Endings", "note": "Tonic\\u2013predominant\\u2013dominant phrase model."}]	\N
L03-F07	L03	function.progression	recall	Viết thứ tự chức năng cơ bản (dùng T, PD, D)	T → PD/SD → D → T	rubric	{"accepted": ["t-pd-d-t", "t-sd-d-t", "tonic-predominant-dominant-tonic"]}	{"mode": "equals_any", "normalize_dashes": true, "sequence": true}	[{"source_id": "OMT_V2", "locator": "Introduction to Harmony, Cadences, and Phrase Endings", "note": "Tonic\\u2013predominant\\u2013dominant phrase model."}]	\N
L03-F08	L03	function.progression	context	Function có phải thuộc tính cố định chỉ nhìn chord symbol?	Không; phải xét key/progression/context.	rubric	{"accepted": ["kh\\u00f4ng", "khong", "context", "ng\\u1eef c\\u1ea3nh", "ngu canh"]}	{"mode": "contains_any", "strip_accents": true}	[{"source_id": "OMT_V2", "locator": "Introduction to Harmony, Cadences, and Phrase Endings", "note": "Tonic\\u2013predominant\\u2013dominant phrase model."}]	\N
L04-F01	L04	progression.ii_v_i	context	Viết ii–V–I trong giọng C bằng ký hiệu hợp âm	Dm7–G7–Cmaj7	exact	{"expected": "Dm7-G7-Cmaj7"}	{"normalize_dashes": true, "sequence": true}	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 ii\\u2013V\\u2013I", "note": "ii\\u2013V\\u2013I schema and applied ii\\u2013V usage."}]	\N
L04-F02	L04	progression.ii_v_i	context	Viết ii–V–I trong giọng F bằng ký hiệu hợp âm	Gm7–C7–Fmaj7	exact	{"expected": "Gm7-C7-Fmaj7"}	{"normalize_dashes": true, "sequence": true}	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 ii\\u2013V\\u2013I", "note": "ii\\u2013V\\u2013I schema and applied ii\\u2013V usage."}]	\N
L04-F03	L04	progression.ii_v_i	context	Viết ii–V–I trong giọng Bb bằng ký hiệu hợp âm	Cm7–F7–Bbmaj7	exact	{"expected": "Cm7-F7-Bbmaj7"}	{"normalize_dashes": true, "sequence": true}	[{"source_id": "TEREFENKO_WB", "locator": "Part I, Ch.6 The II\\u2013V\\u2013I Progression, PDF pp. 44\\u201346", "note": "Guide tones, drop-2 voicings, and functional analysis."}]	\N
L04-F04	L04	voicing.guide_tones	build	Guide tones của G7	B (3rd) và F (♭7)	rubric	{"accepted": ["b f"]}	{"mode": "equals_any", "unordered": true}	[{"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.11, printed pp. 279\\u2013307", "note": "Three-note voicings, guide tones, root-motion voice leading, and advanced voicing families."}]	\N
L04-F05	L04	voicing.guide_tones	build	Guide tones của Dm7	F (3rd) và C (♭7)	rubric	{"accepted": ["f c"]}	{"mode": "equals_any", "unordered": true}	[{"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.11, printed pp. 279\\u2013307", "note": "Three-note voicings, guide tones, root-motion voice leading, and advanced voicing families."}]	\N
L04-F06	L04	voicing.voice_leading	context	G7 → Cmaj7: B đi đâu trong basic guide-tone example?	Giữ B như common tone	rubric	{"accepted": ["b", "gi\\u1eef b", "giu b", "common tone"]}	{"mode": "contains_any", "strip_accents": true}	[{"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.11, printed pp. 279\\u2013307", "note": "Three-note voicings, guide tones, root-motion voice leading, and advanced voicing families."}]	\N
L04-F07	L04	voicing.voice_leading	context	G7 → Cmaj7: F đi đâu?	F → E	exact	{"expected": "F-E"}	{"normalize_dashes": true, "sequence": true}	[{"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.11, printed pp. 279\\u2013307", "note": "Three-note voicings, guide tones, root-motion voice leading, and advanced voicing families."}]	\N
L04-F08	L04	voicing.voice_leading	recall	Nguyên tắc nối hợp âm mượt (smooth voice leading) là gì?	Giữ common tones và di chuyển mỗi voice ít nhất có thể khi phù hợp.	rubric	{"accepted": ["common tone", "di chuy\\u1ec3n \\u00edt", "di chuyen it", "chuy\\u1ec3n \\u0111\\u1ed9ng g\\u1ea7n", "chuyen dong gan"]}	{"mode": "contains_any", "strip_accents": true}	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 Jazz Voicings", "note": "Smooth/lazy voice leading and voicing guidelines."}]	\N
L05-F01	L05	harmony.secondary_dominant.build	recall	V7/ii in C	A7	exact	{"expected": "A7"}	{}	[{"source_id": "OMT_V2", "locator": "Diatonic Harmony, Tonicization, and Modulation \\u2192 Tonicization", "note": "Secondary/applied dominant construction and temporary tonicization."}]	\N
L05-F02	L05	harmony.secondary_dominant.build	recall	V7/V in C	D7	exact	{"expected": "D7"}	{}	[{"source_id": "OMT_V2", "locator": "Diatonic Harmony, Tonicization, and Modulation \\u2192 Tonicization", "note": "Secondary/applied dominant construction and temporary tonicization."}]	\N
L05-F03	L05	harmony.secondary_dominant.build	recall	V7/vi in C	E7	exact	{"expected": "E7"}	{}	[{"source_id": "OMT_V2", "locator": "Diatonic Harmony, Tonicization, and Modulation \\u2192 Tonicization", "note": "Secondary/applied dominant construction and temporary tonicization."}]	\N
L05-F04	L05	harmony.secondary_dominant.identify	context	A7 → Dm7 in C	A7 = V7/ii	exact	{"expected": "V7/ii"}	{}	[{"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.2, printed pp. 71\\u2013102", "note": "Secondary dominants, extended dominants, and related ii."}]	\N
L05-F05	L05	harmony.secondary_dominant.identify	context	D7 → G7 in C	D7 = V7/V	exact	{"expected": "V7/V"}	{}	[{"source_id": "OMT_V2", "locator": "Diatonic Harmony, Tonicization, and Modulation \\u2192 Tonicization", "note": "Secondary/applied dominant construction and temporary tonicization."}]	\N
L05-F06	L05	harmony.secondary_dominant.identify	context	E7 → Am7 in C	E7 = V7/vi	exact	{"expected": "V7/vi"}	{}	[{"source_id": "OMT_V2", "locator": "Diatonic Harmony, Tonicization, and Modulation \\u2192 Tonicization", "note": "Secondary/applied dominant construction and temporary tonicization."}]	\N
L05-F07	L05	harmony.secondary_dominant.identify	recall	Át phụ (secondary dominant) dùng để làm gì?	Tạm thời nhấn mạnh một hợp âm đích bằng hợp âm có chức năng Dominant (tonicization).	rubric	{"accepted": ["tonicize", "nh\\u1ea5n m\\u1ea1nh", "nhan manh", "dominant"]}	{"mode": "contains_any", "strip_accents": true}	[{"source_id": "OMT_V2", "locator": "Diatonic Harmony, Tonicization, and Modulation \\u2192 Tonicization", "note": "Secondary/applied dominant construction and temporary tonicization."}]	\N
L08-F03	L08	voicing.shell	build	Dm7 shell root–3–7	D–F–C	rubric	{"accepted": ["d f c", "d,f,c", "d-f-c"]}	{"mode": "equals_any", "normalize_dashes": true}	[{"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.11, printed pp. 279\\u2013307", "note": "Three-note voicings, guide tones, root-motion voice leading, and advanced voicing families."}]	\N
L05-F08	L05	harmony.secondary_dominant.identify	context	Át phụ có phải là chuyển giọng hoàn chỉnh không?	Không nhất thiết; có thể chỉ nhấn mạnh một hợp âm trong chốc lát.	rubric	{"accepted": ["kh\\u00f4ng", "khong", "kh\\u00f4ng nh\\u1ea5t thi\\u1ebft", "khong nhat thiet"]}	{"mode": "contains_any", "strip_accents": true}	[{"source_id": "OMT_V2", "locator": "Diatonic Harmony, Tonicization, and Modulation \\u2192 Tonicization", "note": "Secondary/applied dominant construction and temporary tonicization."}]	\N
L06-F01	L06	scale.parallel_minor	recall	Giọng thứ song song (parallel minor) của C major	C minor	exact	{"expected": "C minor"}	{}	[{"source_id": "OMT_V2", "locator": "Chromaticism \\u2192 Modal Mixture", "note": "Borrowing from the parallel key; quality/color can change without necessarily changing function."}]	\N
L06-F02	L06	harmony.modal_interchange.identify	context	Hợp âm iv mượn trong C major	Fm	exact	{"expected": "Fm"}	{}	[{"source_id": "OMT_V2", "locator": "Chromaticism \\u2192 Modal Mixture", "note": "Borrowing from the parallel key; quality/color can change without necessarily changing function."}]	\N
L06-F03	L06	harmony.modal_interchange.identify	context	Hợp âm ♭VI mượn trong C major	Ab	exact	{"expected": "Ab"}	{}	[{"source_id": "OMT_V2", "locator": "Chromaticism \\u2192 Modal Mixture", "note": "Borrowing from the parallel key; quality/color can change without necessarily changing function."}]	\N
L06-F04	L06	harmony.modal_interchange.identify	context	Hợp âm ♭VII mượn trong C major	Bb	exact	{"expected": "Bb"}	{}	[{"source_id": "OMT_V2", "locator": "Chromaticism \\u2192 Modal Mixture", "note": "Borrowing from the parallel key; quality/color can change without necessarily changing function."}]	\N
L06-F05	L06	harmony.modal_interchange.identify	context	C–F–Fm–C: Fm là hợp âm gì?	iv mượn (pha trộn điệu thức, modal mixture)	rubric	{"accepted": ["borrowed iv", "iv", "modal mixture"]}	{"mode": "contains_any"}	[{"source_id": "OMT_V2", "locator": "Chromaticism \\u2192 Modal Mixture", "note": "Borrowing from the parallel key; quality/color can change without necessarily changing function."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.5, printed pp. 170\\u2013188", "note": "Modal interchange and subdominant-minor color."}]	\N
L06-F06	L06	scale.parallel_minor	recall	Hợp âm mượn được lấy từ loại giọng nào?	Giọng song song (parallel): trưởng và thứ cùng nốt chủ	rubric	{"accepted": ["parallel", "song song"]}	{"mode": "contains_any"}	[{"source_id": "OMT_V2", "locator": "Chromaticism \\u2192 Modal Mixture", "note": "Borrowing from the parallel key; quality/color can change without necessarily changing function."}]	\N
L06-F07	L06	harmony.modal_interchange.identify	context	Hợp âm mượn có bắt buộc là chuyển giọng không?	Không.	rubric	{"accepted": ["kh\\u00f4ng", "khong"]}	{"mode": "contains_any", "strip_accents": true}	[{"source_id": "OMT_V2", "locator": "Chromaticism \\u2192 Modal Mixture", "note": "Borrowing from the parallel key; quality/color can change without necessarily changing function."}]	\N
L06-F08	L06	harmony.modal_interchange.identify	recall	Pha trộn điệu thức chủ yếu thay đổi gì ở hợp âm?	Phẩm chất và màu sắc (quality/color); chức năng không nhất thiết đổi.	rubric	{"accepted": ["quality", "color", "m\\u00e0u", "mau", "ch\\u1ea5t l\\u01b0\\u1ee3ng", "chat luong"]}	{"mode": "contains_any", "strip_accents": true}	[{"source_id": "OMT_V2", "locator": "Chromaticism \\u2192 Modal Mixture", "note": "Borrowing from the parallel key; quality/color can change without necessarily changing function."}]	\N
L07-F01	L07	tension.naming	recall	Các số tension (nốt mở rộng) trên hợp âm bảy	9, 11, 13	exact	{"expected": "9, 11, 13"}	{}	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 Chord Symbols", "note": "Triad/seventh/extension notation and absolute chord-symbol semantics."}]	\N
L07-F02	L07	tension.naming	build	Chord tones của Cmaj7	C–E–G–B	music_engine	{"expected": ["C", "E", "G", "B"]}	{"kind": "build_chord", "symbol": "Cmaj7"}	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Seventh Chords", "note": "Seventh-chord structure and diatonic qualities."}]	\N
L07-F03	L07	chord_scale.basic	context	Dm7 trong C major: âm giai (mode) cơ bản	D Dorian	exact	{"expected": "D Dorian"}	{}	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 Chord-Scale Theory", "note": "Basic ii\\u2013V\\u2013I chord-scale relationships and limitations of the approach."}]	\N
L07-F04	L07	chord_scale.basic	context	G7 trong C major: âm giai (mode) cơ bản	G Mixolydian	exact	{"expected": "G Mixolydian"}	{}	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 Chord-Scale Theory", "note": "Basic ii\\u2013V\\u2013I chord-scale relationships and limitations of the approach."}]	\N
L07-F05	L07	chord_scale.basic	context	Cmaj7 trong C major: âm giai (mode) cơ bản	C Ionian	exact	{"expected": "C Ionian"}	{}	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 Chord-Scale Theory", "note": "Basic ii\\u2013V\\u2013I chord-scale relationships and limitations of the approach."}]	\N
L07-F06	L07	chord_scale.context	recall	Chọn âm giai cho hợp âm (chord-scale) nên bắt đầu từ điều gì?	Giọng chủ + chức năng và ngữ cảnh của hợp âm	rubric	{"accepted": ["key", "function", "context", "ng\\u1eef c\\u1ea3nh", "ngu canh", "ch\\u1ee9c n\\u0103ng", "chuc nang"]}	{"mode": "contains_any", "strip_accents": true}	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 Chord-Scale Theory", "note": "Basic ii\\u2013V\\u2013I chord-scale relationships and limitations of the approach."}]	\N
L07-F07	L07	tension.naming	recall	Nốt của hợp âm (chord tone) khác tension thế nào?	Nốt hợp âm định hình hợp âm; tension mở rộng màu sắc tùy ngữ cảnh.	rubric	{"accepted": ["m\\u00e0u", "mau", "extension", "m\\u1edf r\\u1ed9ng", "mo rong", "chord tone"]}	{"mode": "contains_any", "strip_accents": true}	[{"source_id": "KHAIHOAN_JAZZ", "locator": "Introduction + Ch.1, printed pp. 12\\u201318 and 45\\u201370", "note": "Chord tones, tensions, avoid-tone discussion, and chord scales."}]	\N
L07-F08	L07	chord_scale.context	context	Lý thuyết chord-scale có thay được tai nghe và cách nối hợp âm không?	Không; đó chỉ là một công cụ và có giới hạn.	rubric	{"accepted": ["kh\\u00f4ng", "khong", "gi\\u1edbi h\\u1ea1n", "gioi han"]}	{"mode": "contains_any", "strip_accents": true}	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 Chord-Scale Theory", "note": "Basic ii\\u2013V\\u2013I chord-scale relationships and limitations of the approach."}]	\N
L08-F01	L08	voicing.shell	recall	Khung shell cơ bản gồm những nốt nào?	Root–3rd–7th (nốt gốc, quãng 3, quãng 7)	exact	{"expected": "Root-3rd-7th"}	{"normalize_dashes": true}	[{"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.11, printed pp. 279\\u2013307", "note": "Three-note voicings, guide tones, root-motion voice leading, and advanced voicing families."}]	\N
L08-F04	L08	voicing.shell	build	Cmaj7 shell root–3–7	C–E–B	rubric	{"accepted": ["c e b", "c,e,b", "c-e-b"]}	{"mode": "equals_any", "normalize_dashes": true}	[{"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.11, printed pp. 279\\u2013307", "note": "Three-note voicings, guide tones, root-motion voice leading, and advanced voicing families."}]	\N
L08-F05	L08	voicing.voice_leading	recall	Nốt chung (common tone) có ích gì khi nối hợp âm?	Giảm chuyển động và nối hợp âm mượt hơn.	rubric	{"accepted": ["m\\u01b0\\u1ee3t", "muot", "gi\\u1ea3m chuy\\u1ec3n \\u0111\\u1ed9ng", "giam chuyen dong", "common tone"]}	{"mode": "contains_any", "strip_accents": true}	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 Jazz Voicings", "note": "Smooth/lazy voice leading and voicing guidelines."}]	\N
L08-F06	L08	voicing.voice_leading	recall	Nối hợp âm mượt (smooth voice leading) ưu tiên điều gì?	Mỗi nốt di chuyển càng ít càng tốt.	rubric	{"accepted": ["as little as possible", "di chuy\\u1ec3n \\u00edt", "di chuyen it", "chuy\\u1ec3n \\u0111\\u1ed9ng g\\u1ea7n", "chuyen dong gan"]}	{"mode": "contains_any", "strip_accents": true}	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 Jazz Voicings", "note": "Smooth/lazy voice leading and voicing guidelines."}]	\N
L08-F07	L08	voicing.voice_leading	context	G7 → Cmaj7: hai guide tone nối thế nào?	B đứng yên; F hạ nửa cung xuống E	rubric	{"accepted": ["b stays", "f-e", "f \\u2192 e", "gi\\u1eef b", "giu b", "\\u0111\\u1ee9ng y\\u00ean", "dung yen", "h\\u1ea1 n\\u1eeda cung", "ha nua cung"]}	{"mode": "contains_any", "strip_accents": true, "normalize_dashes": true}	[{"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.11, printed pp. 279\\u2013307", "note": "Three-note voicings, guide tones, root-motion voice leading, and advanced voicing families."}]	\N
L08-F08	L08	voicing.shell	context	Công thức hợp âm khác voicing thế nào?	Công thức = danh sách các nốt của hợp âm; voicing = cách sắp xếp, lược bớt hoặc nhân đôi các nốt.	rubric	{"accepted": ["inventory", "voicing", "omit", "l\\u01b0\\u1ee3c", "luoc", "ph\\u00e2n b\\u1ed1", "phan bo", "s\\u1eafp x\\u1ebfp", "sap xep", "nh\\u00e2n \\u0111\\u00f4i", "nhan doi", "danh s\\u00e1ch", "danh sach"]}	{"mode": "contains_any", "strip_accents": true}	[{"source_id": "OMT_V2", "locator": "Jazz \\u2192 Jazz Voicings", "note": "Smooth/lazy voice leading and voicing guidelines."}, {"source_id": "KHAIHOAN_JAZZ", "locator": "Ch.11, printed pp. 279\\u2013307", "note": "Three-note voicings, guide tones, root-motion voice leading, and advanced voicing families."}]	\N
L11-F01	L11	function.progression	recall	I–V–vi–IV trong C major	C – G – Am – F	exact	{"expected": "C-G-Am-F"}	{"normalize_dashes": true, "sequence": true}	[{"source_id": "OMT_V2", "locator": "Popular Music \\u2192 Harmonic Schemas", "note": "V\\u00f2ng h\\u1ee3p \\u00e2m l\\u1eb7p l\\u1ea1i trong nh\\u1ea1c pop; \\u0111\\u1ecbnh v\\u1ecb trang do Claude \\u0111\\u1ec1 xu\\u1ea5t, ch\\u01b0a \\u0111\\u1ed1i chi\\u1ebfu trang."}]	\N
L11-F02	L11	function.progression	recall	vi–IV–I–V trong C major	Am – F – C – G	exact	{"expected": "Am-F-C-G"}	{"normalize_dashes": true, "sequence": true}	[{"source_id": "OMT_V2", "locator": "Popular Music \\u2192 Harmonic Schemas", "note": "V\\u00f2ng h\\u1ee3p \\u00e2m l\\u1eb7p l\\u1ea1i trong nh\\u1ea1c pop; \\u0111\\u1ecbnh v\\u1ecb trang do Claude \\u0111\\u1ec1 xu\\u1ea5t, ch\\u01b0a \\u0111\\u1ed1i chi\\u1ebfu trang."}]	\N
L11-F03	L11	function.progression	recall	I–vi–IV–V trong C major	C – Am – F – G	exact	{"expected": "C-Am-F-G"}	{"normalize_dashes": true, "sequence": true}	[{"source_id": "OMT_V2", "locator": "Popular Music \\u2192 Harmonic Schemas", "note": "V\\u00f2ng h\\u1ee3p \\u00e2m l\\u1eb7p l\\u1ea1i trong nh\\u1ea1c pop; \\u0111\\u1ecbnh v\\u1ecb trang do Claude \\u0111\\u1ec1 xu\\u1ea5t, ch\\u01b0a \\u0111\\u1ed1i chi\\u1ebfu trang."}]	\N
L11-F04	L11	function.progression	recall	I–V–vi–IV trong G major	G – D – Em – C	exact	{"expected": "G-D-Em-C"}	{"normalize_dashes": true, "sequence": true}	[{"source_id": "OMT_V2", "locator": "Popular Music \\u2192 Harmonic Schemas", "note": "V\\u00f2ng h\\u1ee3p \\u00e2m l\\u1eb7p l\\u1ea1i trong nh\\u1ea1c pop; \\u0111\\u1ecbnh v\\u1ecb trang do Claude \\u0111\\u1ec1 xu\\u1ea5t, ch\\u01b0a \\u0111\\u1ed1i chi\\u1ebfu trang."}, {"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Roman Numerals", "note": "Relative labeling of diatonic harmony."}]	\N
L11-F05	L11	chord.triad_build	build	Dựng hợp âm Am	A – C – E	music_engine	{"expected": ["A", "C", "E"]}	{"kind": "build_chord", "symbol": "Am"}	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Triads", "note": "Triad structure, qualities, spelling, and listening."}]	\N
L11-F06	L11	function.progression	context	Ghi vòng hợp âm bằng số La Mã có lợi gì?	Dùng được ở mọi giọng: đổi giọng thì tên hợp âm đổi, dãy bậc giữ nguyên.	rubric	{"accepted": ["m\\u1ecdi gi\\u1ecdng", "moi giong", "\\u0111\\u1ed5i gi\\u1ecdng", "doi giong", "b\\u1eadc", "bac"]}	{"mode": "contains_any", "strip_accents": true}	[{"source_id": "OMT_V2", "locator": "Fundamentals \\u2192 Roman Numerals", "note": "Relative labeling of diatonic harmony."}]	\N
\.


--
-- Data for Name: review_states; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.review_states (id, user_id, review_item_id, status, stage, interval_days, due_at, success_streak, failure_count, last_reviewed_at) FROM stdin;
1	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-F01	active	0	1	2026-11-30 05:25:08.097944+00	0	0	\N
2	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-F02	active	0	1	2026-11-30 05:25:08.097944+00	0	0	\N
3	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-F03	active	0	1	2026-11-30 05:25:08.097944+00	0	0	\N
4	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-F04	active	0	1	2026-11-30 05:25:08.097944+00	0	0	\N
5	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-F05	active	0	1	2026-11-30 05:25:08.097944+00	0	0	\N
6	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-F06	active	0	1	2026-11-30 05:25:08.097944+00	0	0	\N
7	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-F07	active	0	1	2026-11-30 05:25:08.097944+00	0	0	\N
8	a3a00071-4241-4b79-a1a1-6ed107e5392a	L01-F08	active	0	1	2026-11-30 05:25:08.097944+00	0	0	\N
9	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-F01	active	0	1	2026-11-30 05:25:08.427527+00	0	0	\N
10	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-F02	active	0	1	2026-11-30 05:25:08.427527+00	0	0	\N
11	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-F03	active	0	1	2026-11-30 05:25:08.427527+00	0	0	\N
12	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-F04	active	0	1	2026-11-30 05:25:08.427527+00	0	0	\N
13	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-F05	active	0	1	2026-11-30 05:25:08.427527+00	0	0	\N
14	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-F06	active	0	1	2026-11-30 05:25:08.427527+00	0	0	\N
15	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-F07	active	0	1	2026-11-30 05:25:08.427527+00	0	0	\N
16	a3a00071-4241-4b79-a1a1-6ed107e5392a	L02-F08	active	0	1	2026-11-30 05:25:08.427527+00	0	0	\N
\.


--
-- Data for Name: skill_prerequisites; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.skill_prerequisites (id, skill_id, prerequisite_skill_id) FROM stdin;
1	interval.naming	pitch.spelling
2	chord.triad_formula	interval.naming
3	chord.triad_build	chord.triad_formula
4	scale.major	pitch.spelling
5	chord.seventh_quality	chord.triad_build
6	chord.seventh_build	chord.seventh_quality
7	roman.major_seventh	scale.major
8	roman.major_seventh	chord.seventh_quality
9	function.tonic	roman.major_seventh
10	function.predominant	roman.major_seventh
11	function.dominant	roman.major_seventh
12	function.progression	function.tonic
13	function.progression	function.predominant
14	function.progression	function.dominant
15	progression.ii_v_i	function.progression
16	progression.ii_v_i	chord.seventh_build
17	voicing.guide_tones	chord.seventh_quality
18	voicing.guide_tones	progression.ii_v_i
19	voicing.voice_leading	voicing.guide_tones
20	voicing.shell	voicing.guide_tones
21	harmony.secondary_dominant.identify	function.dominant
22	harmony.secondary_dominant.identify	roman.major_seventh
23	harmony.secondary_dominant.build	harmony.secondary_dominant.identify
24	harmony.secondary_dominant.build	chord.seventh_build
25	harmony.secondary_dominant.apply	harmony.secondary_dominant.build
26	harmony.secondary_dominant.apply	function.progression
27	scale.parallel_minor	scale.major
28	harmony.modal_interchange.identify	scale.parallel_minor
29	harmony.modal_interchange.identify	function.progression
30	harmony.modal_interchange.apply	harmony.modal_interchange.identify
31	tension.naming	chord.seventh_quality
32	mode.basic	scale.major
33	chord_scale.basic	mode.basic
34	chord_scale.basic	tension.naming
35	chord_scale.context	chord_scale.basic
36	chord_scale.context	function.progression
\.


--
-- Data for Name: skills; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.skills (id, name, domain, srs_code, group_code, ready_threshold, mastery_threshold) FROM stdin;
pitch.spelling	Tên nốt và enharmonic spelling	foundation	accidentals	accidentals	0.6	0.8
interval.naming	Nhận diện/gọi tên quãng	foundation	intervals	intervals	0.6	0.8
chord.triad_formula	Công thức hợp âm ba	foundation	triads	triads	0.6	0.8
chord.triad_build	Dựng hợp âm ba	foundation	triads	triads	0.6	0.8
scale.major	Dựng âm giai trưởng	foundation	major_scales	major_scales	0.6	0.8
chord.seventh_quality	Chất lượng hợp âm bảy	foundation	seventh_chords	seventh_chords	0.6	0.8
chord.seventh_build	Dựng hợp âm bảy	foundation	seventh_chords	seventh_chords	0.6	0.8
roman.major_seventh	Số La Mã cho hợp âm bảy trong giọng trưởng	foundation	diatonic_chords	diatonic_chords	0.6	0.8
function.tonic	Chức năng tonic	harmony	progressions	progressions	0.6	0.8
function.predominant	Chức năng predominant/subdominant	harmony	progressions	progressions	0.6	0.8
function.dominant	Chức năng dominant	harmony	progressions	progressions	0.6	0.8
function.progression	Luồng chức năng T–PD–D–T	harmony	progressions	progressions	0.6	0.8
progression.ii_v_i	Nhận diện và dựng ii–V–I	jazz_core	progressions	progressions	0.6	0.8
voicing.guide_tones	Guide tones của hợp âm bảy	piano	post_mvp	jazz_voicing	0.6	0.8
voicing.voice_leading	Voice leading giữa voicings	piano	post_mvp	jazz_voicing	0.6	0.8
voicing.shell	Shell / 3-note voicing cơ bản	piano	post_mvp	jazz_voicing	0.6	0.8
harmony.secondary_dominant.identify	Nhận diện secondary dominant	chromatic_harmony	post_mvp	chromatic_harmony	0.6	0.8
harmony.secondary_dominant.build	Dựng secondary dominant	chromatic_harmony	post_mvp	chromatic_harmony	0.6	0.8
harmony.secondary_dominant.apply	Ứng dụng secondary dominant	chromatic_harmony	post_mvp	chromatic_harmony	0.6	0.8
scale.parallel_minor	Quan hệ major–parallel minor	chromatic_harmony	post_mvp	chromatic_harmony	0.6	0.8
harmony.modal_interchange.identify	Nhận diện modal interchange	chromatic_harmony	post_mvp	chromatic_harmony	0.6	0.8
harmony.modal_interchange.apply	Ứng dụng modal interchange	chromatic_harmony	post_mvp	chromatic_harmony	0.6	0.8
tension.naming	Tên và bậc tension 9/11/13	jazz	post_mvp	jazz_scales_tensions	0.6	0.8
mode.basic	Các mode cơ bản dùng trong chord-scale	jazz	post_mvp	jazz_scales_tensions	0.6	0.8
chord_scale.basic	Quan hệ chord–scale cơ bản	jazz	post_mvp	jazz_scales_tensions	0.6	0.8
chord_scale.context	Chọn chord-scale theo chức năng/ngữ cảnh	jazz	post_mvp	jazz_scales_tensions	0.6	0.8
\.


--
-- Data for Name: source_documents; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.source_documents (id, uploaded_by, filename, kind, size_bytes, sha256, source_title, source_note, consent, pages, created_at, deleted_at, relevance_status, relevance_score, relevance_reason, relevance_detail, reviewed_by, reviewed_at) FROM stdin;
\.


--
-- Data for Name: source_works; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.source_works (id, title, author, url) FROM stdin;
OMT_V2	Open Music Theory — Version 2	Open Music Theory contributors	https://viva.pressbooks.pub/openmusictheory/
FANK_WIH	Working in Harmony	Gabriel Fankhauser	https://faculty.ung.edu/gfankhauser/
TEREFENKO_WB	Workbook to Accompany Jazz Theory: From Basic to Advanced Study	Dariusz Terefenko	\N
KHAIHOAN_JAZZ	Hòa âm Jazz cơ bản đến nâng cao	Trần Khải Hoàn	\N
MT21C	Music Theory for the 21st-Century Classroom	Robert Hutchinson	https://musictheory.pugetsound.edu/mt21c/
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.users (id, display_name, created_at, email, hashed_password, role, preferred_instrument, goal_text, is_active, is_synthetic, goal_embedding, goal_embedding_model, avatar_key, password_changed_at, email_verified_at) FROM stdin;
demo-user	Demo Learner	2026-11-30 05:24:19.801137+00	\N	\N	learner	\N	\N	t	f	\N	\N	\N	\N	\N
49f8444d-8f66-4277-8c7e-211e44cecdb2	Demo Admin	2026-11-30 05:25:06.922912+00	admin.demo@harmonymentor.dev	$2b$12$keIytps8RWyrg0EbXo/rVeBnt0UFO8tXZUCpdqgLhN9cBEX3zx5y6	admin	\N	\N	t	f	\N	\N	\N	\N	2026-11-30 05:25:22.421631+00
b5069a93-b67f-4f46-acca-1a8f4d142822	Demo Learner (new)	2026-11-30 05:25:07.213433+00	learner.new@harmonymentor.dev	$2b$12$PJdtMaAmkmxrL717VBahzOBMJv3CPB5GZwQ0iBswWD.gJh5yh3ovC	learner	\N	\N	t	f	\N	\N	\N	\N	2026-11-30 05:25:22.421631+00
a3a00071-4241-4b79-a1a1-6ed107e5392a	Demo Learner (in progress)	2026-11-30 05:25:07.504833+00	learner.demo@harmonymentor.dev	$2b$12$p0tgWzIjsZgCgYuwsMdyn.qDAaKxLeq5yCyhtLb./VU1WSdLcvyoe	learner	\N	\N	t	f	\N	\N	\N	\N	2026-11-30 05:25:22.421631+00
\.


--
-- Name: admin_audit_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.admin_audit_log_id_seq', 1, false);


--
-- Name: attempt_errors_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.attempt_errors_id_seq', 2, true);


--
-- Name: chat_feedback_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.chat_feedback_id_seq', 1, false);


--
-- Name: chat_messages_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.chat_messages_id_seq', 1, false);


--
-- Name: lesson_progress_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.lesson_progress_id_seq', 10, true);


--
-- Name: lesson_sources_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.lesson_sources_id_seq', 46, true);


--
-- Name: mastery_events_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.mastery_events_id_seq', 54, true);


--
-- Name: mastery_states_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.mastery_states_id_seq', 12, true);


--
-- Name: review_states_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.review_states_id_seq', 16, true);


--
-- Name: skill_prerequisites_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.skill_prerequisites_id_seq', 36, true);


--
-- Name: admin_audit_log admin_audit_log_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.admin_audit_log
    ADD CONSTRAINT admin_audit_log_pkey PRIMARY KEY (id);


--
-- Name: ai_lesson_drafts ai_lesson_drafts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ai_lesson_drafts
    ADD CONSTRAINT ai_lesson_drafts_pkey PRIMARY KEY (id);


--
-- Name: ai_summary_jobs ai_summary_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ai_summary_jobs
    ADD CONSTRAINT ai_summary_jobs_pkey PRIMARY KEY (id);


--
-- Name: alembic_version alembic_version_pkc; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.alembic_version
    ADD CONSTRAINT alembic_version_pkc PRIMARY KEY (version_num);


--
-- Name: app_settings app_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.app_settings
    ADD CONSTRAINT app_settings_pkey PRIMARY KEY (key);


--
-- Name: attempt_errors attempt_errors_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attempt_errors
    ADD CONSTRAINT attempt_errors_pkey PRIMARY KEY (id);


--
-- Name: attempts attempts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attempts
    ADD CONSTRAINT attempts_pkey PRIMARY KEY (id);


--
-- Name: chat_feedback chat_feedback_message_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chat_feedback
    ADD CONSTRAINT chat_feedback_message_id_key UNIQUE (message_id);


--
-- Name: chat_feedback chat_feedback_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chat_feedback
    ADD CONSTRAINT chat_feedback_pkey PRIMARY KEY (id);


--
-- Name: chat_messages chat_messages_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chat_messages
    ADD CONSTRAINT chat_messages_pkey PRIMARY KEY (id);


--
-- Name: chat_sessions chat_sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chat_sessions
    ADD CONSTRAINT chat_sessions_pkey PRIMARY KEY (id);


--
-- Name: chord_events chord_events_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chord_events
    ADD CONSTRAINT chord_events_pkey PRIMARY KEY (id);


--
-- Name: composition_projects composition_projects_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.composition_projects
    ADD CONSTRAINT composition_projects_pkey PRIMARY KEY (id);


--
-- Name: content_revisions content_revisions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.content_revisions
    ADD CONSTRAINT content_revisions_pkey PRIMARY KEY (id);


--
-- Name: drum_events drum_events_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.drum_events
    ADD CONSTRAINT drum_events_pkey PRIMARY KEY (id);


--
-- Name: email_verification_tokens email_verification_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.email_verification_tokens
    ADD CONSTRAINT email_verification_tokens_pkey PRIMARY KEY (id);


--
-- Name: exercise_versions exercise_versions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exercise_versions
    ADD CONSTRAINT exercise_versions_pkey PRIMARY KEY (id);


--
-- Name: exercises exercises_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exercises
    ADD CONSTRAINT exercises_pkey PRIMARY KEY (id);


--
-- Name: lesson_blocks lesson_blocks_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_blocks
    ADD CONSTRAINT lesson_blocks_pkey PRIMARY KEY (id);


--
-- Name: lesson_progress lesson_progress_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_progress
    ADD CONSTRAINT lesson_progress_pkey PRIMARY KEY (id);


--
-- Name: lesson_sources lesson_sources_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_sources
    ADD CONSTRAINT lesson_sources_pkey PRIMARY KEY (id);


--
-- Name: lessons lessons_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lessons
    ADD CONSTRAINT lessons_pkey PRIMARY KEY (id);


--
-- Name: mastery_events mastery_events_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mastery_events
    ADD CONSTRAINT mastery_events_pkey PRIMARY KEY (id);


--
-- Name: mastery_states mastery_states_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mastery_states
    ADD CONSTRAINT mastery_states_pkey PRIMARY KEY (id);


--
-- Name: media_files media_files_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.media_files
    ADD CONSTRAINT media_files_pkey PRIMARY KEY (id);


--
-- Name: password_reset_tokens password_reset_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_pkey PRIMARY KEY (id);


--
-- Name: placement_results placement_results_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.placement_results
    ADD CONSTRAINT placement_results_pkey PRIMARY KEY (user_id);


--
-- Name: practice_attempts practice_attempts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.practice_attempts
    ADD CONSTRAINT practice_attempts_pkey PRIMARY KEY (id);


--
-- Name: recommendation_logs recommendation_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.recommendation_logs
    ADD CONSTRAINT recommendation_logs_pkey PRIMARY KEY (id);


--
-- Name: refresh_tokens refresh_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.refresh_tokens
    ADD CONSTRAINT refresh_tokens_pkey PRIMARY KEY (id);


--
-- Name: review_attempts review_attempts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.review_attempts
    ADD CONSTRAINT review_attempts_pkey PRIMARY KEY (id);


--
-- Name: review_items review_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.review_items
    ADD CONSTRAINT review_items_pkey PRIMARY KEY (id);


--
-- Name: review_states review_states_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.review_states
    ADD CONSTRAINT review_states_pkey PRIMARY KEY (id);


--
-- Name: skill_prerequisites skill_prerequisites_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.skill_prerequisites
    ADD CONSTRAINT skill_prerequisites_pkey PRIMARY KEY (id);


--
-- Name: skills skills_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.skills
    ADD CONSTRAINT skills_pkey PRIMARY KEY (id);


--
-- Name: source_documents source_documents_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.source_documents
    ADD CONSTRAINT source_documents_pkey PRIMARY KEY (id);


--
-- Name: source_works source_works_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.source_works
    ADD CONSTRAINT source_works_pkey PRIMARY KEY (id);


--
-- Name: exercise_versions uq_exercise_version; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exercise_versions
    ADD CONSTRAINT uq_exercise_version UNIQUE (exercise_id, version);


--
-- Name: lesson_blocks uq_lesson_block_position; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_blocks
    ADD CONSTRAINT uq_lesson_block_position UNIQUE (lesson_id, "position");


--
-- Name: lesson_sources uq_lesson_source; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_sources
    ADD CONSTRAINT uq_lesson_source UNIQUE (lesson_id, source_work_id, locator);


--
-- Name: mastery_states uq_mastery_user_skill; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mastery_states
    ADD CONSTRAINT uq_mastery_user_skill UNIQUE (user_id, skill_id);


--
-- Name: skill_prerequisites uq_skill_prerequisite; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.skill_prerequisites
    ADD CONSTRAINT uq_skill_prerequisite UNIQUE (skill_id, prerequisite_skill_id);


--
-- Name: lesson_progress uq_user_lesson_progress; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_progress
    ADD CONSTRAINT uq_user_lesson_progress UNIQUE (user_id, lesson_id);


--
-- Name: review_states uq_user_review_item; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.review_states
    ADD CONSTRAINT uq_user_review_item UNIQUE (user_id, review_item_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: ix_admin_audit_log_action; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_admin_audit_log_action ON public.admin_audit_log USING btree (action);


--
-- Name: ix_admin_audit_log_actor_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_admin_audit_log_actor_id ON public.admin_audit_log USING btree (actor_id);


--
-- Name: ix_ai_lesson_drafts_document_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_ai_lesson_drafts_document_id ON public.ai_lesson_drafts USING btree (document_id);


--
-- Name: ix_ai_summary_jobs_document_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_ai_summary_jobs_document_id ON public.ai_summary_jobs USING btree (document_id);


--
-- Name: ix_attempt_errors_attempt_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_attempt_errors_attempt_id ON public.attempt_errors USING btree (attempt_id);


--
-- Name: ix_attempts_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_attempts_created_at ON public.attempts USING btree (created_at);


--
-- Name: ix_attempts_exercise_version_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_attempts_exercise_version_id ON public.attempts USING btree (exercise_version_id);


--
-- Name: ix_attempts_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_attempts_user_id ON public.attempts USING btree (user_id);


--
-- Name: ix_chat_feedback_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_chat_feedback_user_id ON public.chat_feedback USING btree (user_id);


--
-- Name: ix_chat_messages_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_chat_messages_created_at ON public.chat_messages USING btree (created_at);


--
-- Name: ix_chat_messages_session_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_chat_messages_session_id ON public.chat_messages USING btree (session_id);


--
-- Name: ix_chat_sessions_updated_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_chat_sessions_updated_at ON public.chat_sessions USING btree (updated_at);


--
-- Name: ix_chat_sessions_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_chat_sessions_user_id ON public.chat_sessions USING btree (user_id);


--
-- Name: ix_chord_events_project_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_chord_events_project_id ON public.chord_events USING btree (project_id);


--
-- Name: ix_composition_projects_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_composition_projects_user_id ON public.composition_projects USING btree (user_id);


--
-- Name: ix_content_revisions_lesson_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_content_revisions_lesson_id ON public.content_revisions USING btree (lesson_id);


--
-- Name: ix_drum_events_project_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_drum_events_project_id ON public.drum_events USING btree (project_id);


--
-- Name: ix_email_verification_tokens_token_hash; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX ix_email_verification_tokens_token_hash ON public.email_verification_tokens USING btree (token_hash);


--
-- Name: ix_email_verification_tokens_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_email_verification_tokens_user_id ON public.email_verification_tokens USING btree (user_id);


--
-- Name: ix_exercise_versions_exercise_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_exercise_versions_exercise_id ON public.exercise_versions USING btree (exercise_id);


--
-- Name: ix_exercises_lesson_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_exercises_lesson_id ON public.exercises USING btree (lesson_id);


--
-- Name: ix_exercises_skill_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_exercises_skill_id ON public.exercises USING btree (skill_id);


--
-- Name: ix_lesson_blocks_lesson_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_lesson_blocks_lesson_id ON public.lesson_blocks USING btree (lesson_id);


--
-- Name: ix_lesson_progress_lesson_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_lesson_progress_lesson_id ON public.lesson_progress USING btree (lesson_id);


--
-- Name: ix_lesson_progress_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_lesson_progress_user_id ON public.lesson_progress USING btree (user_id);


--
-- Name: ix_lesson_sources_lesson_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_lesson_sources_lesson_id ON public.lesson_sources USING btree (lesson_id);


--
-- Name: ix_lesson_sources_source_work_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_lesson_sources_source_work_id ON public.lesson_sources USING btree (source_work_id);


--
-- Name: ix_lessons_order_index; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX ix_lessons_order_index ON public.lessons USING btree (order_index);


--
-- Name: ix_mastery_events_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_mastery_events_created_at ON public.mastery_events USING btree (created_at);


--
-- Name: ix_mastery_events_skill_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_mastery_events_skill_id ON public.mastery_events USING btree (skill_id);


--
-- Name: ix_mastery_events_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_mastery_events_user_id ON public.mastery_events USING btree (user_id);


--
-- Name: ix_mastery_events_vn_day; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_mastery_events_vn_day ON public.mastery_events USING btree (vn_day);


--
-- Name: ix_mastery_states_skill_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_mastery_states_skill_id ON public.mastery_states USING btree (skill_id);


--
-- Name: ix_mastery_states_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_mastery_states_user_id ON public.mastery_states USING btree (user_id);


--
-- Name: ix_password_reset_tokens_token_hash; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX ix_password_reset_tokens_token_hash ON public.password_reset_tokens USING btree (token_hash);


--
-- Name: ix_password_reset_tokens_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_password_reset_tokens_user_id ON public.password_reset_tokens USING btree (user_id);


--
-- Name: ix_practice_attempts_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_practice_attempts_created_at ON public.practice_attempts USING btree (created_at);


--
-- Name: ix_practice_attempts_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_practice_attempts_user_id ON public.practice_attempts USING btree (user_id);


--
-- Name: ix_recommendation_logs_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_recommendation_logs_created_at ON public.recommendation_logs USING btree (created_at);


--
-- Name: ix_recommendation_logs_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_recommendation_logs_user_id ON public.recommendation_logs USING btree (user_id);


--
-- Name: ix_refresh_tokens_token_hash; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX ix_refresh_tokens_token_hash ON public.refresh_tokens USING btree (token_hash);


--
-- Name: ix_refresh_tokens_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_refresh_tokens_user_id ON public.refresh_tokens USING btree (user_id);


--
-- Name: ix_review_attempts_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_review_attempts_created_at ON public.review_attempts USING btree (created_at);


--
-- Name: ix_review_attempts_review_state_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_review_attempts_review_state_id ON public.review_attempts USING btree (review_state_id);


--
-- Name: ix_review_items_lesson_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_review_items_lesson_id ON public.review_items USING btree (lesson_id);


--
-- Name: ix_review_items_skill_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_review_items_skill_id ON public.review_items USING btree (skill_id);


--
-- Name: ix_review_states_due_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_review_states_due_at ON public.review_states USING btree (due_at);


--
-- Name: ix_review_states_review_item_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_review_states_review_item_id ON public.review_states USING btree (review_item_id);


--
-- Name: ix_review_states_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_review_states_user_id ON public.review_states USING btree (user_id);


--
-- Name: ix_skill_prerequisites_prerequisite_skill_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_skill_prerequisites_prerequisite_skill_id ON public.skill_prerequisites USING btree (prerequisite_skill_id);


--
-- Name: ix_skill_prerequisites_skill_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_skill_prerequisites_skill_id ON public.skill_prerequisites USING btree (skill_id);


--
-- Name: ix_skills_group_code; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_skills_group_code ON public.skills USING btree (group_code);


--
-- Name: ix_source_documents_uploaded_by; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_source_documents_uploaded_by ON public.source_documents USING btree (uploaded_by);


--
-- Name: ix_users_email; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX ix_users_email ON public.users USING btree (email);


--
-- Name: exercises hm_bao_ve_danh_tinh_cau_hoi; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER hm_bao_ve_danh_tinh_cau_hoi BEFORE UPDATE ON public.exercises FOR EACH ROW EXECUTE FUNCTION public.hm_bao_ve_danh_tinh_cau_hoi();


--
-- Name: exercise_versions hm_bao_ve_phien_ban_bai_tap; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER hm_bao_ve_phien_ban_bai_tap BEFORE DELETE OR UPDATE ON public.exercise_versions FOR EACH ROW EXECUTE FUNCTION public.hm_bao_ve_phien_ban_bai_tap();


--
-- Name: admin_audit_log admin_audit_log_actor_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.admin_audit_log
    ADD CONSTRAINT admin_audit_log_actor_id_fkey FOREIGN KEY (actor_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: ai_lesson_drafts ai_lesson_drafts_created_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ai_lesson_drafts
    ADD CONSTRAINT ai_lesson_drafts_created_by_fkey FOREIGN KEY (created_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: ai_lesson_drafts ai_lesson_drafts_document_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ai_lesson_drafts
    ADD CONSTRAINT ai_lesson_drafts_document_id_fkey FOREIGN KEY (document_id) REFERENCES public.source_documents(id) ON DELETE CASCADE;


--
-- Name: ai_summary_jobs ai_summary_jobs_created_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ai_summary_jobs
    ADD CONSTRAINT ai_summary_jobs_created_by_fkey FOREIGN KEY (created_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: ai_summary_jobs ai_summary_jobs_document_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ai_summary_jobs
    ADD CONSTRAINT ai_summary_jobs_document_id_fkey FOREIGN KEY (document_id) REFERENCES public.source_documents(id) ON DELETE CASCADE;


--
-- Name: app_settings app_settings_updated_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.app_settings
    ADD CONSTRAINT app_settings_updated_by_fkey FOREIGN KEY (updated_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: attempt_errors attempt_errors_attempt_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attempt_errors
    ADD CONSTRAINT attempt_errors_attempt_id_fkey FOREIGN KEY (attempt_id) REFERENCES public.attempts(id) ON DELETE CASCADE;


--
-- Name: attempts attempts_exercise_version_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attempts
    ADD CONSTRAINT attempts_exercise_version_id_fkey FOREIGN KEY (exercise_version_id) REFERENCES public.exercise_versions(id);


--
-- Name: attempts attempts_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attempts
    ADD CONSTRAINT attempts_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: chat_feedback chat_feedback_message_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chat_feedback
    ADD CONSTRAINT chat_feedback_message_id_fkey FOREIGN KEY (message_id) REFERENCES public.chat_messages(id) ON DELETE CASCADE;


--
-- Name: chat_feedback chat_feedback_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chat_feedback
    ADD CONSTRAINT chat_feedback_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: chat_messages chat_messages_session_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chat_messages
    ADD CONSTRAINT chat_messages_session_id_fkey FOREIGN KEY (session_id) REFERENCES public.chat_sessions(id) ON DELETE CASCADE;


--
-- Name: chat_sessions chat_sessions_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chat_sessions
    ADD CONSTRAINT chat_sessions_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: chord_events chord_events_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.chord_events
    ADD CONSTRAINT chord_events_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.composition_projects(id);


--
-- Name: composition_projects composition_projects_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.composition_projects
    ADD CONSTRAINT composition_projects_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: content_revisions content_revisions_created_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.content_revisions
    ADD CONSTRAINT content_revisions_created_by_fkey FOREIGN KEY (created_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: content_revisions content_revisions_lesson_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.content_revisions
    ADD CONSTRAINT content_revisions_lesson_id_fkey FOREIGN KEY (lesson_id) REFERENCES public.lessons(id) ON DELETE CASCADE;


--
-- Name: content_revisions content_revisions_published_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.content_revisions
    ADD CONSTRAINT content_revisions_published_by_fkey FOREIGN KEY (published_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: drum_events drum_events_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.drum_events
    ADD CONSTRAINT drum_events_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.composition_projects(id);


--
-- Name: email_verification_tokens email_verification_tokens_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.email_verification_tokens
    ADD CONSTRAINT email_verification_tokens_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: exercise_versions exercise_versions_exercise_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exercise_versions
    ADD CONSTRAINT exercise_versions_exercise_id_fkey FOREIGN KEY (exercise_id) REFERENCES public.exercises(id) ON DELETE CASCADE;


--
-- Name: exercises exercises_lesson_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exercises
    ADD CONSTRAINT exercises_lesson_id_fkey FOREIGN KEY (lesson_id) REFERENCES public.lessons(id) ON DELETE CASCADE;


--
-- Name: exercises exercises_skill_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exercises
    ADD CONSTRAINT exercises_skill_id_fkey FOREIGN KEY (skill_id) REFERENCES public.skills(id);


--
-- Name: lesson_blocks lesson_blocks_lesson_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_blocks
    ADD CONSTRAINT lesson_blocks_lesson_id_fkey FOREIGN KEY (lesson_id) REFERENCES public.lessons(id) ON DELETE CASCADE;


--
-- Name: lesson_progress lesson_progress_lesson_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_progress
    ADD CONSTRAINT lesson_progress_lesson_id_fkey FOREIGN KEY (lesson_id) REFERENCES public.lessons(id);


--
-- Name: lesson_progress lesson_progress_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_progress
    ADD CONSTRAINT lesson_progress_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: lesson_sources lesson_sources_lesson_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_sources
    ADD CONSTRAINT lesson_sources_lesson_id_fkey FOREIGN KEY (lesson_id) REFERENCES public.lessons(id) ON DELETE CASCADE;


--
-- Name: lesson_sources lesson_sources_source_work_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lesson_sources
    ADD CONSTRAINT lesson_sources_source_work_id_fkey FOREIGN KEY (source_work_id) REFERENCES public.source_works(id) ON DELETE CASCADE;


--
-- Name: mastery_events mastery_events_skill_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mastery_events
    ADD CONSTRAINT mastery_events_skill_id_fkey FOREIGN KEY (skill_id) REFERENCES public.skills(id);


--
-- Name: mastery_events mastery_events_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mastery_events
    ADD CONSTRAINT mastery_events_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: mastery_states mastery_states_skill_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mastery_states
    ADD CONSTRAINT mastery_states_skill_id_fkey FOREIGN KEY (skill_id) REFERENCES public.skills(id);


--
-- Name: mastery_states mastery_states_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mastery_states
    ADD CONSTRAINT mastery_states_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: media_files media_files_created_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.media_files
    ADD CONSTRAINT media_files_created_by_fkey FOREIGN KEY (created_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: password_reset_tokens password_reset_tokens_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: placement_results placement_results_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.placement_results
    ADD CONSTRAINT placement_results_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: practice_attempts practice_attempts_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.practice_attempts
    ADD CONSTRAINT practice_attempts_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: recommendation_logs recommendation_logs_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.recommendation_logs
    ADD CONSTRAINT recommendation_logs_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: refresh_tokens refresh_tokens_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.refresh_tokens
    ADD CONSTRAINT refresh_tokens_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: review_attempts review_attempts_review_state_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.review_attempts
    ADD CONSTRAINT review_attempts_review_state_id_fkey FOREIGN KEY (review_state_id) REFERENCES public.review_states(id) ON DELETE CASCADE;


--
-- Name: review_items review_items_lesson_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.review_items
    ADD CONSTRAINT review_items_lesson_id_fkey FOREIGN KEY (lesson_id) REFERENCES public.lessons(id) ON DELETE CASCADE;


--
-- Name: review_items review_items_skill_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.review_items
    ADD CONSTRAINT review_items_skill_id_fkey FOREIGN KEY (skill_id) REFERENCES public.skills(id);


--
-- Name: review_states review_states_review_item_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.review_states
    ADD CONSTRAINT review_states_review_item_id_fkey FOREIGN KEY (review_item_id) REFERENCES public.review_items(id) ON DELETE CASCADE;


--
-- Name: review_states review_states_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.review_states
    ADD CONSTRAINT review_states_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: skill_prerequisites skill_prerequisites_prerequisite_skill_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.skill_prerequisites
    ADD CONSTRAINT skill_prerequisites_prerequisite_skill_id_fkey FOREIGN KEY (prerequisite_skill_id) REFERENCES public.skills(id) ON DELETE CASCADE;


--
-- Name: skill_prerequisites skill_prerequisites_skill_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.skill_prerequisites
    ADD CONSTRAINT skill_prerequisites_skill_id_fkey FOREIGN KEY (skill_id) REFERENCES public.skills(id) ON DELETE CASCADE;


--
-- Name: source_documents source_documents_uploaded_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.source_documents
    ADD CONSTRAINT source_documents_uploaded_by_fkey FOREIGN KEY (uploaded_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- PostgreSQL database dump complete
--


