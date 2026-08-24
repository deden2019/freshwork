--
-- PostgreSQL database dump
--

\restrict 8iPXTML4MJ45Jrg5zwqbZUWn7tQXLSwMWgpagc0tzYImTbd7cxaFbephf5TTGMu

-- Dumped from database version 17.11
-- Dumped by pg_dump version 17.11

-- Started on 2026-08-24 18:13:04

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 250 (class 1259 OID 17522)
-- Name: asset_categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.asset_categories (
    id bigint NOT NULL,
    category_name character varying(100),
    description text
);


ALTER TABLE public.asset_categories OWNER TO postgres;

--
-- TOC entry 249 (class 1259 OID 17521)
-- Name: asset_categories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.asset_categories_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.asset_categories_id_seq OWNER TO postgres;

--
-- TOC entry 5156 (class 0 OID 0)
-- Dependencies: 249
-- Name: asset_categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.asset_categories_id_seq OWNED BY public.asset_categories.id;


--
-- TOC entry 254 (class 1259 OID 17554)
-- Name: asset_maintenances; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.asset_maintenances (
    id bigint NOT NULL,
    asset_id bigint,
    maintenance_type character varying(100),
    cost numeric(18,2),
    notes text,
    maintenance_date date
);


ALTER TABLE public.asset_maintenances OWNER TO postgres;

--
-- TOC entry 253 (class 1259 OID 17553)
-- Name: asset_maintenances_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.asset_maintenances_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.asset_maintenances_id_seq OWNER TO postgres;

--
-- TOC entry 5157 (class 0 OID 0)
-- Dependencies: 253
-- Name: asset_maintenances_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.asset_maintenances_id_seq OWNED BY public.asset_maintenances.id;


--
-- TOC entry 252 (class 1259 OID 17532)
-- Name: assets; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.assets (
    id bigint NOT NULL,
    asset_code character varying(50),
    asset_name character varying(255),
    category_id bigint,
    serial_number character varying(100),
    assigned_user_id bigint,
    location character varying(255),
    purchase_date date,
    warranty_end date,
    status character varying(50),
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.assets OWNER TO postgres;

--
-- TOC entry 251 (class 1259 OID 17531)
-- Name: assets_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.assets_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.assets_id_seq OWNER TO postgres;

--
-- TOC entry 5158 (class 0 OID 0)
-- Dependencies: 251
-- Name: assets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.assets_id_seq OWNED BY public.assets.id;


--
-- TOC entry 262 (class 1259 OID 17616)
-- Name: audit_logs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.audit_logs (
    id bigint NOT NULL,
    table_name character varying(100),
    record_id bigint,
    action character varying(50),
    old_values jsonb,
    new_values jsonb,
    action_by bigint,
    action_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.audit_logs OWNER TO postgres;

--
-- TOC entry 261 (class 1259 OID 17615)
-- Name: audit_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.audit_logs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.audit_logs_id_seq OWNER TO postgres;

--
-- TOC entry 5159 (class 0 OID 0)
-- Dependencies: 261
-- Name: audit_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.audit_logs_id_seq OWNED BY public.audit_logs.id;


--
-- TOC entry 271 (class 1259 OID 17685)
-- Name: category_fields; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.category_fields (
    id bigint NOT NULL,
    category_id bigint,
    field_label character varying(255) NOT NULL,
    field_name character varying(255) NOT NULL,
    field_type character varying(50) NOT NULL,
    options jsonb,
    is_required boolean DEFAULT false,
    order_index integer DEFAULT 0,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE public.category_fields OWNER TO postgres;

--
-- TOC entry 270 (class 1259 OID 17684)
-- Name: category_fields_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.category_fields_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.category_fields_id_seq OWNER TO postgres;

--
-- TOC entry 5160 (class 0 OID 0)
-- Dependencies: 270
-- Name: category_fields_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.category_fields_id_seq OWNED BY public.category_fields.id;


--
-- TOC entry 220 (class 1259 OID 17250)
-- Name: departments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.departments (
    id bigint NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.departments OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 17249)
-- Name: departments_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.departments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.departments_id_seq OWNER TO postgres;

--
-- TOC entry 5161 (class 0 OID 0)
-- Dependencies: 219
-- Name: departments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.departments_id_seq OWNED BY public.departments.id;


--
-- TOC entry 256 (class 1259 OID 17568)
-- Name: knowledge_articles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.knowledge_articles (
    id bigint NOT NULL,
    title character varying(255),
    content text,
    author_id bigint,
    is_published boolean DEFAULT true,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.knowledge_articles OWNER TO postgres;

--
-- TOC entry 255 (class 1259 OID 17567)
-- Name: knowledge_articles_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.knowledge_articles_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.knowledge_articles_id_seq OWNER TO postgres;

--
-- TOC entry 5162 (class 0 OID 0)
-- Dependencies: 255
-- Name: knowledge_articles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.knowledge_articles_id_seq OWNED BY public.knowledge_articles.id;


--
-- TOC entry 267 (class 1259 OID 17657)
-- Name: migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.migrations (
    id integer NOT NULL,
    migration character varying(255) NOT NULL,
    batch integer NOT NULL
);


ALTER TABLE public.migrations OWNER TO postgres;

--
-- TOC entry 266 (class 1259 OID 17656)
-- Name: migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.migrations_id_seq OWNER TO postgres;

--
-- TOC entry 5163 (class 0 OID 0)
-- Dependencies: 266
-- Name: migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.migrations_id_seq OWNED BY public.migrations.id;


--
-- TOC entry 258 (class 1259 OID 17584)
-- Name: notifications; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.notifications (
    id bigint NOT NULL,
    user_id bigint,
    title character varying(255),
    message text,
    is_read boolean DEFAULT false,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.notifications OWNER TO postgres;

--
-- TOC entry 257 (class 1259 OID 17583)
-- Name: notifications_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.notifications_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.notifications_id_seq OWNER TO postgres;

--
-- TOC entry 5164 (class 0 OID 0)
-- Dependencies: 257
-- Name: notifications_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.notifications_id_seq OWNED BY public.notifications.id;


--
-- TOC entry 264 (class 1259 OID 17631)
-- Name: permissions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.permissions (
    id bigint NOT NULL,
    name character varying(100) NOT NULL,
    description text
);


ALTER TABLE public.permissions OWNER TO postgres;

--
-- TOC entry 263 (class 1259 OID 17630)
-- Name: permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.permissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.permissions_id_seq OWNER TO postgres;

--
-- TOC entry 5165 (class 0 OID 0)
-- Dependencies: 263
-- Name: permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.permissions_id_seq OWNED BY public.permissions.id;


--
-- TOC entry 269 (class 1259 OID 17665)
-- Name: personal_access_tokens; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.personal_access_tokens (
    id bigint NOT NULL,
    tokenable_type character varying(255) NOT NULL,
    tokenable_id bigint NOT NULL,
    name character varying(255) NOT NULL,
    token character varying(64) NOT NULL,
    abilities text,
    last_used_at timestamp without time zone,
    expires_at timestamp without time zone,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE public.personal_access_tokens OWNER TO postgres;

--
-- TOC entry 268 (class 1259 OID 17664)
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.personal_access_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.personal_access_tokens_id_seq OWNER TO postgres;

--
-- TOC entry 5166 (class 0 OID 0)
-- Dependencies: 268
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.personal_access_tokens_id_seq OWNED BY public.personal_access_tokens.id;


--
-- TOC entry 265 (class 1259 OID 17641)
-- Name: role_permissions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.role_permissions (
    role_id bigint NOT NULL,
    permission_id bigint NOT NULL
);


ALTER TABLE public.role_permissions OWNER TO postgres;

--
-- TOC entry 218 (class 1259 OID 17238)
-- Name: roles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.roles (
    id bigint NOT NULL,
    name character varying(50) NOT NULL,
    description text,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.roles OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 17237)
-- Name: roles_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.roles_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.roles_id_seq OWNER TO postgres;

--
-- TOC entry 5167 (class 0 OID 0)
-- Dependencies: 217
-- Name: roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.roles_id_seq OWNED BY public.roles.id;


--
-- TOC entry 246 (class 1259 OID 17495)
-- Name: slas; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.slas (
    id bigint NOT NULL,
    name character varying(100),
    response_time_minutes integer,
    resolution_time_minutes integer,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.slas OWNER TO postgres;

--
-- TOC entry 245 (class 1259 OID 17494)
-- Name: slas_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.slas_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.slas_id_seq OWNER TO postgres;

--
-- TOC entry 5168 (class 0 OID 0)
-- Dependencies: 245
-- Name: slas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.slas_id_seq OWNED BY public.slas.id;


--
-- TOC entry 226 (class 1259 OID 17294)
-- Name: support_group_members; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.support_group_members (
    id bigint NOT NULL,
    group_id bigint NOT NULL,
    user_id bigint NOT NULL,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.support_group_members OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 17293)
-- Name: support_group_members_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.support_group_members_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.support_group_members_id_seq OWNER TO postgres;

--
-- TOC entry 5169 (class 0 OID 0)
-- Dependencies: 225
-- Name: support_group_members_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.support_group_members_id_seq OWNED BY public.support_group_members.id;


--
-- TOC entry 224 (class 1259 OID 17284)
-- Name: support_groups; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.support_groups (
    id bigint NOT NULL,
    group_name character varying(100) NOT NULL,
    description text,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.support_groups OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 17283)
-- Name: support_groups_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.support_groups_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.support_groups_id_seq OWNER TO postgres;

--
-- TOC entry 5170 (class 0 OID 0)
-- Dependencies: 223
-- Name: support_groups_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.support_groups_id_seq OWNED BY public.support_groups.id;


--
-- TOC entry 242 (class 1259 OID 17447)
-- Name: ticket_assignment_histories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ticket_assignment_histories (
    id bigint NOT NULL,
    ticket_id bigint NOT NULL,
    old_assignee bigint,
    new_assignee bigint,
    assigned_by bigint,
    assigned_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.ticket_assignment_histories OWNER TO postgres;

--
-- TOC entry 241 (class 1259 OID 17446)
-- Name: ticket_assignment_histories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ticket_assignment_histories_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.ticket_assignment_histories_id_seq OWNER TO postgres;

--
-- TOC entry 5171 (class 0 OID 0)
-- Dependencies: 241
-- Name: ticket_assignment_histories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ticket_assignment_histories_id_seq OWNED BY public.ticket_assignment_histories.id;


--
-- TOC entry 238 (class 1259 OID 17399)
-- Name: ticket_attachments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ticket_attachments (
    id bigint NOT NULL,
    ticket_id bigint NOT NULL,
    file_name character varying(255),
    file_path text,
    uploaded_by bigint,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.ticket_attachments OWNER TO postgres;

--
-- TOC entry 237 (class 1259 OID 17398)
-- Name: ticket_attachments_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ticket_attachments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.ticket_attachments_id_seq OWNER TO postgres;

--
-- TOC entry 5172 (class 0 OID 0)
-- Dependencies: 237
-- Name: ticket_attachments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ticket_attachments_id_seq OWNED BY public.ticket_attachments.id;


--
-- TOC entry 228 (class 1259 OID 17312)
-- Name: ticket_categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ticket_categories (
    id bigint NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    parent_id bigint,
    icon character varying(255),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    support_group_id bigint
);


ALTER TABLE public.ticket_categories OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 17311)
-- Name: ticket_categories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ticket_categories_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.ticket_categories_id_seq OWNER TO postgres;

--
-- TOC entry 5173 (class 0 OID 0)
-- Dependencies: 227
-- Name: ticket_categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ticket_categories_id_seq OWNED BY public.ticket_categories.id;


--
-- TOC entry 236 (class 1259 OID 17379)
-- Name: ticket_comments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ticket_comments (
    id bigint NOT NULL,
    ticket_id bigint NOT NULL,
    user_id bigint NOT NULL,
    comment text NOT NULL,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.ticket_comments OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 17378)
-- Name: ticket_comments_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ticket_comments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.ticket_comments_id_seq OWNER TO postgres;

--
-- TOC entry 5174 (class 0 OID 0)
-- Dependencies: 235
-- Name: ticket_comments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ticket_comments_id_seq OWNED BY public.ticket_comments.id;


--
-- TOC entry 273 (class 1259 OID 17701)
-- Name: ticket_field_values; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ticket_field_values (
    id bigint NOT NULL,
    ticket_id bigint,
    category_field_id bigint,
    field_value text,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE public.ticket_field_values OWNER TO postgres;

--
-- TOC entry 272 (class 1259 OID 17700)
-- Name: ticket_field_values_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ticket_field_values_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.ticket_field_values_id_seq OWNER TO postgres;

--
-- TOC entry 5175 (class 0 OID 0)
-- Dependencies: 272
-- Name: ticket_field_values_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ticket_field_values_id_seq OWNED BY public.ticket_field_values.id;


--
-- TOC entry 230 (class 1259 OID 17321)
-- Name: ticket_priorities; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ticket_priorities (
    id bigint NOT NULL,
    name character varying(30) NOT NULL,
    response_time_minutes integer,
    resolution_time_minutes integer
);


ALTER TABLE public.ticket_priorities OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 17320)
-- Name: ticket_priorities_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ticket_priorities_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.ticket_priorities_id_seq OWNER TO postgres;

--
-- TOC entry 5176 (class 0 OID 0)
-- Dependencies: 229
-- Name: ticket_priorities_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ticket_priorities_id_seq OWNED BY public.ticket_priorities.id;


--
-- TOC entry 248 (class 1259 OID 17503)
-- Name: ticket_slas; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ticket_slas (
    id bigint NOT NULL,
    ticket_id bigint,
    sla_id bigint,
    response_due timestamp without time zone,
    resolution_due timestamp without time zone,
    response_breached boolean DEFAULT false,
    resolution_breached boolean DEFAULT false,
    created_at timestamp without time zone,
    updated_at timestamp without time zone
);


ALTER TABLE public.ticket_slas OWNER TO postgres;

--
-- TOC entry 247 (class 1259 OID 17502)
-- Name: ticket_slas_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ticket_slas_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.ticket_slas_id_seq OWNER TO postgres;

--
-- TOC entry 5177 (class 0 OID 0)
-- Dependencies: 247
-- Name: ticket_slas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ticket_slas_id_seq OWNED BY public.ticket_slas.id;


--
-- TOC entry 240 (class 1259 OID 17419)
-- Name: ticket_status_histories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ticket_status_histories (
    id bigint NOT NULL,
    ticket_id bigint NOT NULL,
    old_status_id bigint,
    new_status_id bigint,
    changed_by bigint,
    changed_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.ticket_status_histories OWNER TO postgres;

--
-- TOC entry 239 (class 1259 OID 17418)
-- Name: ticket_status_histories_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ticket_status_histories_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.ticket_status_histories_id_seq OWNER TO postgres;

--
-- TOC entry 5178 (class 0 OID 0)
-- Dependencies: 239
-- Name: ticket_status_histories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ticket_status_histories_id_seq OWNED BY public.ticket_status_histories.id;


--
-- TOC entry 232 (class 1259 OID 17328)
-- Name: ticket_statuses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ticket_statuses (
    id bigint NOT NULL,
    name character varying(50) NOT NULL
);


ALTER TABLE public.ticket_statuses OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 17327)
-- Name: ticket_statuses_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ticket_statuses_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.ticket_statuses_id_seq OWNER TO postgres;

--
-- TOC entry 5179 (class 0 OID 0)
-- Dependencies: 231
-- Name: ticket_statuses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ticket_statuses_id_seq OWNED BY public.ticket_statuses.id;


--
-- TOC entry 260 (class 1259 OID 17600)
-- Name: ticket_surveys; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ticket_surveys (
    id bigint NOT NULL,
    ticket_id bigint,
    rating integer,
    comment text,
    created_at timestamp without time zone DEFAULT now(),
    CONSTRAINT ticket_surveys_rating_check CHECK (((rating >= 1) AND (rating <= 5)))
);


ALTER TABLE public.ticket_surveys OWNER TO postgres;

--
-- TOC entry 259 (class 1259 OID 17599)
-- Name: ticket_surveys_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ticket_surveys_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.ticket_surveys_id_seq OWNER TO postgres;

--
-- TOC entry 5180 (class 0 OID 0)
-- Dependencies: 259
-- Name: ticket_surveys_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ticket_surveys_id_seq OWNED BY public.ticket_surveys.id;


--
-- TOC entry 244 (class 1259 OID 17475)
-- Name: ticket_worklogs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ticket_worklogs (
    id bigint NOT NULL,
    ticket_id bigint,
    engineer_id bigint,
    work_minutes integer,
    work_description text,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.ticket_worklogs OWNER TO postgres;

--
-- TOC entry 243 (class 1259 OID 17474)
-- Name: ticket_worklogs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ticket_worklogs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.ticket_worklogs_id_seq OWNER TO postgres;

--
-- TOC entry 5181 (class 0 OID 0)
-- Dependencies: 243
-- Name: ticket_worklogs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ticket_worklogs_id_seq OWNED BY public.ticket_worklogs.id;


--
-- TOC entry 234 (class 1259 OID 17335)
-- Name: tickets; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tickets (
    id bigint NOT NULL,
    ticket_number character varying(50) NOT NULL,
    requester_id bigint NOT NULL,
    assigned_to bigint,
    group_id bigint,
    category_id bigint,
    priority_id bigint,
    status_id bigint,
    subject character varying(255) NOT NULL,
    description text NOT NULL,
    opened_at timestamp without time zone DEFAULT now(),
    assigned_at timestamp without time zone,
    resolved_at timestamp without time zone,
    closed_at timestamp without time zone,
    created_at timestamp without time zone DEFAULT now(),
    updated_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.tickets OWNER TO postgres;

--
-- TOC entry 233 (class 1259 OID 17334)
-- Name: tickets_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tickets_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tickets_id_seq OWNER TO postgres;

--
-- TOC entry 5182 (class 0 OID 0)
-- Dependencies: 233
-- Name: tickets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tickets_id_seq OWNED BY public.tickets.id;


--
-- TOC entry 222 (class 1259 OID 17260)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id bigint NOT NULL,
    employee_number character varying(50),
    full_name character varying(150) NOT NULL,
    email character varying(150) NOT NULL,
    phone character varying(30),
    password_hash text NOT NULL,
    role_id bigint,
    department_id bigint,
    is_active boolean DEFAULT true,
    created_at timestamp without time zone DEFAULT now(),
    updated_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 17259)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- TOC entry 5183 (class 0 OID 0)
-- Dependencies: 221
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 4816 (class 2604 OID 17525)
-- Name: asset_categories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.asset_categories ALTER COLUMN id SET DEFAULT nextval('public.asset_categories_id_seq'::regclass);


--
-- TOC entry 4819 (class 2604 OID 17557)
-- Name: asset_maintenances id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.asset_maintenances ALTER COLUMN id SET DEFAULT nextval('public.asset_maintenances_id_seq'::regclass);


--
-- TOC entry 4817 (class 2604 OID 17535)
-- Name: assets id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.assets ALTER COLUMN id SET DEFAULT nextval('public.assets_id_seq'::regclass);


--
-- TOC entry 4828 (class 2604 OID 17619)
-- Name: audit_logs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.audit_logs ALTER COLUMN id SET DEFAULT nextval('public.audit_logs_id_seq'::regclass);


--
-- TOC entry 4833 (class 2604 OID 17688)
-- Name: category_fields id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.category_fields ALTER COLUMN id SET DEFAULT nextval('public.category_fields_id_seq'::regclass);


--
-- TOC entry 4782 (class 2604 OID 17253)
-- Name: departments id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.departments ALTER COLUMN id SET DEFAULT nextval('public.departments_id_seq'::regclass);


--
-- TOC entry 4820 (class 2604 OID 17571)
-- Name: knowledge_articles id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.knowledge_articles ALTER COLUMN id SET DEFAULT nextval('public.knowledge_articles_id_seq'::regclass);


--
-- TOC entry 4831 (class 2604 OID 17660)
-- Name: migrations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migrations ALTER COLUMN id SET DEFAULT nextval('public.migrations_id_seq'::regclass);


--
-- TOC entry 4823 (class 2604 OID 17587)
-- Name: notifications id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notifications ALTER COLUMN id SET DEFAULT nextval('public.notifications_id_seq'::regclass);


--
-- TOC entry 4830 (class 2604 OID 17634)
-- Name: permissions id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.permissions ALTER COLUMN id SET DEFAULT nextval('public.permissions_id_seq'::regclass);


--
-- TOC entry 4832 (class 2604 OID 17668)
-- Name: personal_access_tokens id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_access_tokens ALTER COLUMN id SET DEFAULT nextval('public.personal_access_tokens_id_seq'::regclass);


--
-- TOC entry 4780 (class 2604 OID 17241)
-- Name: roles id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles ALTER COLUMN id SET DEFAULT nextval('public.roles_id_seq'::regclass);


--
-- TOC entry 4811 (class 2604 OID 17498)
-- Name: slas id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.slas ALTER COLUMN id SET DEFAULT nextval('public.slas_id_seq'::regclass);


--
-- TOC entry 4790 (class 2604 OID 17297)
-- Name: support_group_members id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.support_group_members ALTER COLUMN id SET DEFAULT nextval('public.support_group_members_id_seq'::regclass);


--
-- TOC entry 4788 (class 2604 OID 17287)
-- Name: support_groups id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.support_groups ALTER COLUMN id SET DEFAULT nextval('public.support_groups_id_seq'::regclass);


--
-- TOC entry 4807 (class 2604 OID 17450)
-- Name: ticket_assignment_histories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_assignment_histories ALTER COLUMN id SET DEFAULT nextval('public.ticket_assignment_histories_id_seq'::regclass);


--
-- TOC entry 4803 (class 2604 OID 17402)
-- Name: ticket_attachments id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_attachments ALTER COLUMN id SET DEFAULT nextval('public.ticket_attachments_id_seq'::regclass);


--
-- TOC entry 4792 (class 2604 OID 17315)
-- Name: ticket_categories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_categories ALTER COLUMN id SET DEFAULT nextval('public.ticket_categories_id_seq'::regclass);


--
-- TOC entry 4801 (class 2604 OID 17382)
-- Name: ticket_comments id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_comments ALTER COLUMN id SET DEFAULT nextval('public.ticket_comments_id_seq'::regclass);


--
-- TOC entry 4836 (class 2604 OID 17704)
-- Name: ticket_field_values id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_field_values ALTER COLUMN id SET DEFAULT nextval('public.ticket_field_values_id_seq'::regclass);


--
-- TOC entry 4795 (class 2604 OID 17324)
-- Name: ticket_priorities id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_priorities ALTER COLUMN id SET DEFAULT nextval('public.ticket_priorities_id_seq'::regclass);


--
-- TOC entry 4813 (class 2604 OID 17506)
-- Name: ticket_slas id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_slas ALTER COLUMN id SET DEFAULT nextval('public.ticket_slas_id_seq'::regclass);


--
-- TOC entry 4805 (class 2604 OID 17422)
-- Name: ticket_status_histories id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_status_histories ALTER COLUMN id SET DEFAULT nextval('public.ticket_status_histories_id_seq'::regclass);


--
-- TOC entry 4796 (class 2604 OID 17331)
-- Name: ticket_statuses id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_statuses ALTER COLUMN id SET DEFAULT nextval('public.ticket_statuses_id_seq'::regclass);


--
-- TOC entry 4826 (class 2604 OID 17603)
-- Name: ticket_surveys id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_surveys ALTER COLUMN id SET DEFAULT nextval('public.ticket_surveys_id_seq'::regclass);


--
-- TOC entry 4809 (class 2604 OID 17478)
-- Name: ticket_worklogs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_worklogs ALTER COLUMN id SET DEFAULT nextval('public.ticket_worklogs_id_seq'::regclass);


--
-- TOC entry 4797 (class 2604 OID 17338)
-- Name: tickets id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tickets ALTER COLUMN id SET DEFAULT nextval('public.tickets_id_seq'::regclass);


--
-- TOC entry 4784 (class 2604 OID 17263)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 5127 (class 0 OID 17522)
-- Dependencies: 250
-- Data for Name: asset_categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.asset_categories (id, category_name, description) FROM stdin;
\.


--
-- TOC entry 5131 (class 0 OID 17554)
-- Dependencies: 254
-- Data for Name: asset_maintenances; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.asset_maintenances (id, asset_id, maintenance_type, cost, notes, maintenance_date) FROM stdin;
\.


--
-- TOC entry 5129 (class 0 OID 17532)
-- Dependencies: 252
-- Data for Name: assets; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.assets (id, asset_code, asset_name, category_id, serial_number, assigned_user_id, location, purchase_date, warranty_end, status, created_at) FROM stdin;
\.


--
-- TOC entry 5139 (class 0 OID 17616)
-- Dependencies: 262
-- Data for Name: audit_logs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.audit_logs (id, table_name, record_id, action, old_values, new_values, action_by, action_at) FROM stdin;
\.


--
-- TOC entry 5148 (class 0 OID 17685)
-- Dependencies: 271
-- Data for Name: category_fields; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.category_fields (id, category_id, field_label, field_name, field_type, options, is_required, order_index, created_at, updated_at) FROM stdin;
7	18	Qty Kebutuhan	qty_kebutuhan	number	\N	t	1	\N	\N
8	18	Keterangan / Justifikasi	keterangan_justifikasi	textarea	\N	t	2	\N	\N
9	18	Asal Unit IHC	asal_unit_ihc	text	\N	t	3	\N	\N
10	18	Nomer Telepon	nomer_telepon	text	\N	t	4	\N	\N
11	18	Tanggal Permintaan	tanggal_permintaan	date	\N	t	5	\N	\N
12	14	Jenis Akun	jenis_akun	select	["Active Directory", "Email Corporate", "VPN", "Aplikasi Internal"]	t	1	\N	\N
13	14	Activity	activity	select	["Reset Password", "Reset MFA", "Unlock Account"]	t	2	\N	\N
14	14	Username	username	text	\N	f	3	\N	\N
15	14	Keterangan / Justifikasi	keterangan_justifikasi	textarea	\N	t	4	\N	\N
16	14	Asal Unit IHC	asal_unit_ihc	text	\N	t	5	\N	\N
17	14	Nomer Telepon	nomer_telepon	text	\N	t	6	\N	\N
18	14	Tanggal Permintaan	tanggal_permintaan	date	\N	t	7	\N	\N
19	13	Judul Permintaan	judul_permintaan	text	\N	t	1	\N	\N
20	13	Deskripsi Permintaan	deskripsi_permintaan	textarea	\N	t	2	\N	\N
21	13	Jenis Akun	jenis_akun	select	["User Baru", "Perpanjangan", "Ubah Hak Akses"]	t	3	\N	\N
22	13	Asal Unit IHC	asal_unit_ihc	text	\N	t	4	\N	\N
23	13	Nomer Telepon	nomer_telepon	text	\N	t	5	\N	\N
24	13	Tanggal Permintaan	tanggal_permintaan	date	\N	t	6	\N	\N
25	26	Nomor Registrasi	nomor_registrasi	text	\N	t	1	\N	\N
26	12	Jenis Media Sosial	jenis_media_sosial	text	\N	t	1	2026-08-24 00:39:05	2026-08-24 00:39:05
\.


--
-- TOC entry 5097 (class 0 OID 17250)
-- Dependencies: 220
-- Data for Name: departments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.departments (id, name, description, created_at) FROM stdin;
1	Medical Record	MIA	2026-08-22 22:01:32.64329
\.


--
-- TOC entry 5133 (class 0 OID 17568)
-- Dependencies: 256
-- Data for Name: knowledge_articles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.knowledge_articles (id, title, content, author_id, is_published, created_at) FROM stdin;
\.


--
-- TOC entry 5144 (class 0 OID 17657)
-- Dependencies: 267
-- Data for Name: migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.migrations (id, migration, batch) FROM stdin;
\.


--
-- TOC entry 5135 (class 0 OID 17584)
-- Dependencies: 258
-- Data for Name: notifications; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.notifications (id, user_id, title, message, is_read, created_at) FROM stdin;
\.


--
-- TOC entry 5141 (class 0 OID 17631)
-- Dependencies: 264
-- Data for Name: permissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.permissions (id, name, description) FROM stdin;
1	ticket.view	View Ticket
2	ticket.create	Create Ticket
3	ticket.update	Update Ticket
4	ticket.delete	Delete Ticket
5	user.view	View User
6	user.create	Create User
7	user.update	Update User
8	user.delete	Delete User
9	role.view	View Role
10	role.manage	Manage Role
11	dashboard.view	View Dashboard
\.


--
-- TOC entry 5146 (class 0 OID 17665)
-- Dependencies: 269
-- Data for Name: personal_access_tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.personal_access_tokens (id, tokenable_type, tokenable_id, name, token, abilities, last_used_at, expires_at, created_at, updated_at) FROM stdin;
6	App\\Models\\User	2	auth-token	d78840349f81b0b3b1e18d5ccda9b55fccdc08d7a34adef71563d1fc9be4e48b	["*"]	\N	\N	2026-08-19 08:12:25	2026-08-19 08:12:25
29	App\\Models\\User	4	auth-token	574fb68bf0a5f06a1e1a2d34625ce63f3026da1bdf9293c6652c14ed3b41ed82	["*"]	2026-08-24 03:36:25	\N	2026-08-24 03:27:55	2026-08-24 03:36:25
7	App\\Models\\User	2	auth-token	5ca407957b097a02e2a58e6ce518c72a959616a0db5cce42bb9551cbb77abb5c	["*"]	2026-08-20 12:28:15	\N	2026-08-19 10:50:47	2026-08-20 12:28:15
13	App\\Models\\User	3	auth-token	59deee4390de2ff54c389a43bc4cdf5fe1e772dbacb17c9a61d87ba92b621eef	["*"]	2026-08-21 22:34:52	\N	2026-08-21 22:28:27	2026-08-21 22:34:52
19	App\\Models\\User	3	auth-token	190a37330fb02bdbef1c49713b6863ae50cca59834b28e1955d792be93e88cf0	["*"]	2026-08-22 15:01:47	\N	2026-08-22 14:17:29	2026-08-22 15:01:47
22	App\\Models\\User	4	auth-token	54beb2aff4d2639451e03758d399a39b8f90070aea4690de6bdf1b67dec31fba	["*"]	2026-08-23 03:12:21	\N	2026-08-23 02:57:55	2026-08-23 03:12:21
15	App\\Models\\User	3	auth-token	d0f01236d43866d653cce61ef3f151bfa328e256ca4a8943d78e2fff03a7d94d	["*"]	2026-08-22 00:46:57	\N	2026-08-21 22:37:16	2026-08-22 00:46:57
28	App\\Models\\User	3	auth-token	9b9444ac5e6027443ed00127625bc63c002bdb86e2a1ce0d19a6047af78d9c0d	["*"]	2026-08-24 03:18:06	\N	2026-08-23 07:36:16	2026-08-24 03:18:06
25	App\\Models\\User	3	auth-token	62e83f8eddfdd5a5e934c3465dbf5985dd3096a795e86a4d30cb2a860d96ef43	["*"]	2026-08-23 07:33:43	\N	2026-08-23 07:28:10	2026-08-23 07:33:43
14	App\\Models\\User	4	auth-token	15c22288cd2792049e413f4f0c871606c6b052b391aa977ef2c818a60792de59	["*"]	2026-08-21 22:36:53	\N	2026-08-21 22:35:42	2026-08-21 22:36:53
8	App\\Models\\User	2	auth-token	5780375c298dd7afb5b8973c1e57b26284d93855de6874e63592a72a3263dc2f	["*"]	2026-08-21 00:29:14	\N	2026-08-20 12:13:07	2026-08-21 00:29:14
9	App\\Models\\User	2	auth-token	f9418d76f5aa0c707dab4198261536dfe1d73778f1f0e6aa369cd30f811e946f	["*"]	2026-08-21 00:34:53	\N	2026-08-21 00:34:44	2026-08-21 00:34:53
24	App\\Models\\User	4	auth-token	41800f63582cba2e45aa12fc8953b33f82dafeeb2c484d39289ee36b0d1c8414	["*"]	2026-08-23 07:27:26	\N	2026-08-23 07:20:49	2026-08-23 07:27:26
21	App\\Models\\User	3	auth-token	24b48eed520d1a16ad2bde210ba06c0b11be5efdaf3fa741608de998f1c922a8	["*"]	2026-08-23 02:55:43	\N	2026-08-22 21:06:31	2026-08-23 02:55:43
16	App\\Models\\User	4	auth-token	576ae031d8a8e2b63d17630ad931aed2dcd968a067330a7ee7e49e69066241b7	["*"]	2026-08-22 00:50:52	\N	2026-08-22 00:50:41	2026-08-22 00:50:52
11	App\\Models\\User	2	auth-token	fbc865c06c5a7d7357a1deacab2d15e614a4c03198e5f74751d466322d669fda	["*"]	2026-08-21 02:26:13	\N	2026-08-21 02:13:35	2026-08-21 02:26:13
18	App\\Models\\User	3	auth-token	bc0efb32386fcba21d8f4e2078d0bcf3bf6100ee1ba3010305b933a17a3765cc	["*"]	2026-08-22 09:04:00	\N	2026-08-22 08:08:00	2026-08-22 09:04:00
20	App\\Models\\User	4	auth-token	d1b17428f0f6d37aa55641668b181224b25091e20a22ee2ca65d765191a44b8d	["*"]	2026-08-22 15:02:37	\N	2026-08-22 15:02:10	2026-08-22 15:02:37
23	App\\Models\\User	3	auth-token	84a5eaf07babd170e3b8fa23a2d6548d31d754658dd5304150b1b99f519226b4	["*"]	2026-08-23 07:20:30	\N	2026-08-23 03:13:01	2026-08-23 07:20:30
12	App\\Models\\User	2	auth-token	8abf83298f4d4ca64dfe60d89b5158de0a0f85c1a599105185a14d0e683effb7	["*"]	2026-08-21 22:28:01	\N	2026-08-21 02:26:24	2026-08-21 22:28:01
17	App\\Models\\User	3	auth-token	faea383a2a14918de8496c7a3b118aeba4554929ded33c405c3351c891f487cc	["*"]	2026-08-22 08:07:41	\N	2026-08-22 00:51:16	2026-08-22 08:07:41
10	App\\Models\\User	2	auth-token	81793511a07c698960511a3c70fb2e2a53188325a3f66036210ace580b3e2dad	["*"]	2026-08-21 02:12:13	\N	2026-08-21 00:39:09	2026-08-21 02:12:13
26	App\\Models\\User	3	auth-token	e85dee50d49cd92f5b822a686dae49a5705d5ebe29469d716269d79d6055b233	["*"]	2026-08-23 07:34:14	\N	2026-08-23 07:34:10	2026-08-23 07:34:14
27	App\\Models\\User	4	auth-token	db8d4ce2091c7db5063c2ca6096ee5f04d939e5e2bba70e955ff3291a595a28e	["*"]	2026-08-23 07:34:43	\N	2026-08-23 07:34:39	2026-08-23 07:34:43
40	App\\Models\\User	2	auth-token	8dced3ca87cd6789179563ea703335a0d4e7c2fe0264631618983cc5aa0890db	["*"]	2026-08-24 09:21:48	\N	2026-08-24 08:04:15	2026-08-24 09:21:48
34	App\\Models\\User	6	auth-token	3946966bda6dea0c5967224b7491082323969de904cff45463c1547252626c1f	["*"]	2026-08-24 03:43:47	\N	2026-08-24 03:43:42	2026-08-24 03:43:47
30	App\\Models\\User	3	auth-token	0287c2c81926faa1c21d11852b41f9252ecaecbdca2d502998fc0ff85e0c9fae	["*"]	2026-08-24 03:37:01	\N	2026-08-24 03:36:44	2026-08-24 03:37:01
32	App\\Models\\User	6	auth-token	4cf7abcefa4590e8efecfe6b28551bf55aa5df0613e74250f470495beefa6023	["*"]	2026-08-24 03:42:10	\N	2026-08-24 03:41:21	2026-08-24 03:42:10
31	App\\Models\\User	11	auth-token	83c7b278c8512a814a55ac921ce5d6c30ca19887c372918b8f5f9c1ca03ff2dd	["*"]	2026-08-24 03:40:56	\N	2026-08-24 03:37:48	2026-08-24 03:40:56
37	App\\Models\\User	10	auth-token	6f2a9a8c6d3759b6074f245cfd96fe2417f4c799a029976bbdb76eb1be92d7e7	["*"]	2026-08-24 06:37:28	\N	2026-08-24 06:36:19	2026-08-24 06:37:28
41	App\\Models\\User	10	auth-token	aa7a930bb7bfd8a2eec915e619ed41b115b559a1a6ec3c3c4b363f0dcf1782e5	["*"]	2026-08-24 09:22:27	\N	2026-08-24 09:22:06	2026-08-24 09:22:27
35	App\\Models\\User	11	auth-token	244248a55cb7414c50a33757f5ac45e9942897ad6bb3919d3e96b1da1dd1d828	["*"]	2026-08-24 05:44:39	\N	2026-08-24 03:44:02	2026-08-24 05:44:39
33	App\\Models\\User	4	auth-token	4daa2640ef2c6e4444b816a1cfddc9f41308e3e991bb8619b6d0ad82c07bfada	["*"]	2026-08-24 03:43:25	\N	2026-08-24 03:42:40	2026-08-24 03:43:25
36	App\\Models\\User	2	auth-token	9afc6dcdb33d231da291d817a8d69bf79f29dba3880ca9109c80d2a1d0d763b5	["*"]	2026-08-24 06:35:12	\N	2026-08-24 06:35:10	2026-08-24 06:35:12
39	App\\Models\\User	10	auth-token	326e58a4e2af33dd4fe08b589b0004c8baac3f076a66101918abc8d203c4e8a4	["*"]	2026-08-24 08:02:42	\N	2026-08-24 07:02:28	2026-08-24 08:02:42
38	App\\Models\\User	11	auth-token	a9cfc071b7a49f1f7e825445c03d5431f276aedd71720ce9e7b94dfce129e10f	["*"]	2026-08-24 06:59:02	\N	2026-08-24 06:37:44	2026-08-24 06:59:02
\.


--
-- TOC entry 5142 (class 0 OID 17641)
-- Dependencies: 265
-- Data for Name: role_permissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.role_permissions (role_id, permission_id) FROM stdin;
1	1
1	2
1	3
1	4
2	1
2	2
2	3
2	4
4	1
4	2
4	3
5	1
5	2
\.


--
-- TOC entry 5095 (class 0 OID 17238)
-- Dependencies: 218
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.roles (id, name, description, created_at) FROM stdin;
1	SUPER_ADMIN	System Administrator	2026-08-19 13:35:08.808743
2	ADMIN	Administrator	2026-08-19 13:35:08.808743
3	SUPERVISOR	Supervisor	2026-08-19 13:35:08.808743
4	AGENT	Helpdesk Agent	2026-08-19 13:35:08.808743
5	USER	End User	2026-08-19 13:35:08.808743
\.


--
-- TOC entry 5123 (class 0 OID 17495)
-- Dependencies: 246
-- Data for Name: slas; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.slas (id, name, response_time_minutes, resolution_time_minutes, created_at) FROM stdin;
1	Low	240	1440	2026-08-19 20:55:17.590106
2	Medium	120	720	2026-08-19 20:55:17.590106
3	High	60	240	2026-08-19 20:55:17.590106
4	Critical	15	120	2026-08-19 20:55:17.590106
\.


--
-- TOC entry 5103 (class 0 OID 17294)
-- Dependencies: 226
-- Data for Name: support_group_members; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.support_group_members (id, group_id, user_id, created_at) FROM stdin;
1	2	2	2026-08-24 10:17:31.592918
2	2	10	2026-08-24 10:17:31.592918
3	2	11	2026-08-24 10:17:31.592918
4	4	5	2026-08-24 10:17:31.592918
5	4	6	2026-08-24 10:17:31.592918
6	4	7	2026-08-24 10:17:31.592918
7	4	8	2026-08-24 10:17:31.592918
8	4	9	2026-08-24 10:17:31.592918
\.


--
-- TOC entry 5101 (class 0 OID 17284)
-- Dependencies: 224
-- Data for Name: support_groups; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.support_groups (id, group_name, description, created_at) FROM stdin;
1	IT Helpdesk	General Helpdesk Support	2026-08-19 20:25:23.431026
2	Infrastructure	Server and Infrastructure Team	2026-08-19 20:25:23.431026
3	Network Team	Network Support Team	2026-08-19 20:25:23.431026
4	Software & Application	Tim Penanganan Aplikasi, SIMRS, & Perbaikan Data	2026-08-24 08:07:46.86908
\.


--
-- TOC entry 5119 (class 0 OID 17447)
-- Dependencies: 242
-- Data for Name: ticket_assignment_histories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ticket_assignment_histories (id, ticket_id, old_assignee, new_assignee, assigned_by, assigned_at) FROM stdin;
1	2	\N	\N	\N	2026-08-19 13:59:46
2	2	\N	2	\N	2026-08-19 13:59:59
3	11	\N	10	10	2026-08-24 07:36:32
4	10	\N	10	10	2026-08-24 07:37:42
5	9	\N	10	10	2026-08-24 07:38:08
\.


--
-- TOC entry 5115 (class 0 OID 17399)
-- Dependencies: 238
-- Data for Name: ticket_attachments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ticket_attachments (id, ticket_id, file_name, file_path, uploaded_by, created_at) FROM stdin;
1	2	printer-error.jpg	/uploads/printer-error.jpg	\N	2026-08-19 13:47:39
2	7	WhatsApp Image 2026-08-21 at 09.22.10 (1).jpeg	attachments/MJ4mCgdKEEVtNtCHZWScVZEMAjAHuysfZjiLzCal.jpg	3	2026-08-23 03:26:40
3	7	WhatsApp Image 2026-08-21 at 09.22.10 (1).jpeg	attachments/nHPmAFFGVg13SANdiity5CavaEOT7N1G2bn3GGAP.jpg	3	2026-08-23 03:27:27
4	7	WhatsApp Image 2026-08-21 at 09.22.10 (1).jpeg	attachments/UtiyBlo1aqTGaDOJw8QERiVjvrQ3cKLn1OcvsgOC.jpg	3	2026-08-23 03:29:22
5	7	WhatsApp Image 2026-08-21 at 09.22.10 (1).jpeg	attachments/TXpLhkgfjSefI5zJwsA96Y16v8qL0CPocwi17vi4.jpg	3	2026-08-23 03:32:00
6	7	WhatsApp Image 2026-08-21 at 09.22.10.jpeg	attachments/n6rXqvxNzWk0v3phfiYouzwjbignrHWtRVeCnudo.jpg	3	2026-08-23 03:35:08
\.


--
-- TOC entry 5105 (class 0 OID 17312)
-- Dependencies: 228
-- Data for Name: ticket_categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ticket_categories (id, name, description, parent_id, icon, created_at, updated_at, support_group_id) FROM stdin;
12	Access Social Media	Akses ke sistem Pertamedika IHC	11	\N	2026-08-22 21:29:19.66016	2026-08-22 21:29:19.66016	\N
13	Akun Domain	Pembuatan & pengaturan akun domain	11	\N	2026-08-22 21:29:19.66016	2026-08-22 21:29:19.66016	\N
14	Reset MFA / Password	Permintaan reset password akun atau MFA	11	\N	2026-08-22 21:29:19.66016	2026-08-22 21:29:19.66016	\N
16	DNS	Penambahan / Perubahan DNS Record	15	\N	2026-08-22 14:30:48	2026-08-22 14:30:48	\N
17	Firewall	Firewall Access	15	\N	2026-08-22 14:31:11	2026-08-22 14:31:11	\N
18	Anti Virus	Anti Virus	15	\N	2026-08-22 14:31:33	2026-08-22 14:31:33	\N
19	P-Office	P-Office Pertamina	11	\N	2026-08-22 14:32:13	2026-08-22 14:32:13	\N
20	Link Meeting	Permintaan Link Teams	11	\N	2026-08-22 14:32:37	2026-08-22 14:32:37	\N
21	Support Event	Support Tenaga ICT Event	11	\N	2026-08-22 14:33:25	2026-08-22 14:33:25	\N
23	Printer	Perbaikan Printer	11	\N	2026-08-22 14:33:53	2026-08-22 14:33:53	\N
26	Perbaikan Data Tarik	Perbaikan Data Tarik Kasir	24	\N	2026-08-22 14:35:34	2026-08-22 14:35:34	\N
27	Peminjaman Laptop	Peminjaman Laptop ICT	11	\N	2026-08-22 22:13:06	2026-08-22 22:13:06	\N
11	ICT Operational	Layanan operasional harian IT	\N	\N	2026-08-22 21:29:19.66016	2026-08-22 21:29:19.66016	2
15	ICT Cyber Security	Open PORT , USB	\N	\N	2026-08-22 14:29:27	2026-08-22 14:29:27	2
24	ICT Software	Team Aplikasi	\N	\N	2026-08-22 14:34:27	2026-08-22 14:34:27	4
\.


--
-- TOC entry 5113 (class 0 OID 17379)
-- Dependencies: 236
-- Data for Name: ticket_comments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ticket_comments (id, ticket_id, user_id, comment, created_at) FROM stdin;
2	2	2	Sedang ditangani oleh tim Infrastructure	2026-08-19 13:42:36
3	6	3	sudah bisa ya di lampiran	2026-08-21 22:37:44
4	6	3	sudha bisa belum	2026-08-22 00:59:22
5	7	3	saat ini sedang di proses dengan corporate untuk di lakukan reset password	2026-08-23 03:14:13
6	13	10	sudah bisa	2026-08-24 07:31:14
7	13	10	sudah bisa	2026-08-24 07:31:31
8	11	10	sudah selesai	2026-08-24 07:36:46
\.


--
-- TOC entry 5150 (class 0 OID 17701)
-- Dependencies: 273
-- Data for Name: ticket_field_values; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ticket_field_values (id, ticket_id, category_field_id, field_value, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5107 (class 0 OID 17321)
-- Dependencies: 230
-- Data for Name: ticket_priorities; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ticket_priorities (id, name, response_time_minutes, resolution_time_minutes) FROM stdin;
1	Low	\N	\N
2	Medium	\N	\N
3	High	\N	\N
4	Critical	\N	\N
5	Low	240	1440
6	Medium	120	720
7	High	60	240
8	Critical	15	120
\.


--
-- TOC entry 5125 (class 0 OID 17503)
-- Dependencies: 248
-- Data for Name: ticket_slas; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ticket_slas (id, ticket_id, sla_id, response_due, resolution_due, response_breached, resolution_breached, created_at, updated_at) FROM stdin;
1	3	1	2026-08-19 18:20:14	2026-08-20 14:20:14	f	f	\N	\N
2	4	1	2026-08-20 16:33:36	2026-08-21 12:33:36	f	f	\N	\N
3	5	1	2026-08-21 04:59:59	2026-08-22 00:59:59	f	f	\N	\N
4	6	1	2026-08-22 02:36:37	2026-08-22 22:36:37	f	f	\N	\N
5	7	1	2026-08-23 07:12:19	2026-08-24 03:12:19	f	f	\N	\N
7	12	1	2026-08-24 07:36:22	2026-08-25 03:36:22	f	f	2026-08-24 03:36:22	2026-08-24 03:36:22
8	13	2	2026-08-24 05:43:23	2026-08-24 15:43:23	f	f	2026-08-24 03:43:23	2026-08-24 07:33:18
6	11	2	2026-08-24 05:35:44	2026-08-24 15:35:44	f	f	2026-08-24 03:35:44	2026-08-24 07:36:32
9	10	2	2026-08-24 05:32:24	2026-08-24 15:32:24	f	f	\N	2026-08-24 07:37:42
10	9	2	2026-08-24 05:31:11	2026-08-24 15:31:11	f	f	\N	2026-08-24 07:38:08
\.


--
-- TOC entry 5117 (class 0 OID 17419)
-- Dependencies: 240
-- Data for Name: ticket_status_histories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ticket_status_histories (id, ticket_id, old_status_id, new_status_id, changed_by, changed_at) FROM stdin;
1	2	1	2	2	2026-08-19 13:58:20
2	13	\N	\N	10	2026-08-24 07:11:00
3	13	\N	\N	10	2026-08-24 07:12:28
4	13	\N	\N	10	2026-08-24 07:22:21
5	13	4	3	10	2026-08-24 07:27:17
6	13	3	4	10	2026-08-24 07:31:11
7	13	4	5	10	2026-08-24 07:33:18
8	11	1	4	10	2026-08-24 07:36:29
9	10	1	2	10	2026-08-24 07:37:39
10	9	1	3	10	2026-08-24 07:38:03
\.


--
-- TOC entry 5109 (class 0 OID 17328)
-- Dependencies: 232
-- Data for Name: ticket_statuses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ticket_statuses (id, name) FROM stdin;
1	Open
2	Assigned
3	In Progress
4	Resolved
5	Closed
6	Open
7	Assigned
8	In Progress
9	Resolved
10	Closed
\.


--
-- TOC entry 5137 (class 0 OID 17600)
-- Dependencies: 260
-- Data for Name: ticket_surveys; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ticket_surveys (id, ticket_id, rating, comment, created_at) FROM stdin;
1	2	5	Masalah cepat diselesaikan	2026-08-19 14:14:50
\.


--
-- TOC entry 5121 (class 0 OID 17475)
-- Dependencies: 244
-- Data for Name: ticket_worklogs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ticket_worklogs (id, ticket_id, engineer_id, work_minutes, work_description, created_at) FROM stdin;
1	2	\N	30	Restart spooler printer dan test print	2026-08-19 14:03:20
2	2	2	30	Restart spooler printer dan test print	2026-08-19 14:05:55
\.


--
-- TOC entry 5111 (class 0 OID 17335)
-- Dependencies: 234
-- Data for Name: tickets; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tickets (id, ticket_number, requester_id, assigned_to, group_id, category_id, priority_id, status_id, subject, description, opened_at, assigned_at, resolved_at, closed_at, created_at, updated_at) FROM stdin;
2	TKT-1787145947	2	2	\N	\N	\N	2	Printer Error	Printer tidak bisa mencetak	2026-08-19 13:25:47	2026-08-19 13:59:59	\N	\N	2026-08-19 13:25:47	2026-08-19 13:59:59
3	TKT-1787149214	2	\N	\N	\N	\N	1	Email Error	Tidak bisa kirim email	2026-08-19 14:20:14	\N	\N	\N	2026-08-19 14:20:14	2026-08-19 14:20:14
4	TKT-1787229216	2	\N	\N	\N	\N	1	monitor error	Monitor tidak menampilkan gambar	2026-08-20 12:33:36	\N	\N	\N	2026-08-20 12:33:36	2026-08-20 12:33:36
6	TKT-1787351797	4	2	\N	\N	\N	3	minta tolong vpn aku	gak bisa buka remun	2026-08-21 22:36:37	\N	\N	\N	2026-08-21 22:36:37	2026-08-22 08:13:40
7	TKT-1787454739	4	2	\N	19	\N	5	P-Office	tidak bisa login	2026-08-23 03:12:19	\N	\N	\N	2026-08-23 03:12:19	2026-08-23 04:09:59
5	TKT-1787273999	2	2	\N	\N	\N	2	komputer minta ganti	gantikan	2026-08-21 00:59:59	\N	\N	\N	2026-08-21 00:59:59	2026-08-23 04:43:51
8	TKT-1787542123	4	\N	2	12	1	1	Access Social Media	minta kan buka akses berikut	2026-08-24 03:28:43	\N	\N	\N	2026-08-24 03:28:43	2026-08-24 03:28:43
12	TKT-1787542582	4	\N	4	26	1	1	Perbaikan Data Tarik	gnti kan ke cash	2026-08-24 03:36:22	\N	\N	\N	2026-08-24 03:36:22	2026-08-24 03:36:22
13	TKT-1787543003	4	11	2	18	2	5	Anti Virus	Anti Virus	2026-08-24 03:43:23	\N	\N	\N	2026-08-24 03:43:23	2026-08-24 07:33:18
11	TKT-1787542544	4	10	2	12	2	4	Access Social Media	buka kan akses	2026-08-24 03:35:44	2026-08-24 07:36:32	\N	\N	2026-08-24 03:35:44	2026-08-24 07:36:32
10	TKT-1787542344	4	10	2	12	2	2	Access Social Media	minta buka kan	2026-08-24 03:32:24	2026-08-24 07:37:42	\N	\N	2026-08-24 03:32:24	2026-08-24 07:37:42
9	TKT-1787542271	4	10	2	12	2	3	Access Social Media	minta kan buka akses berikut	2026-08-24 03:31:11	2026-08-24 07:38:08	\N	\N	2026-08-24 03:31:11	2026-08-24 07:38:08
\.


--
-- TOC entry 5099 (class 0 OID 17260)
-- Dependencies: 222
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, employee_number, full_name, email, phone, password_hash, role_id, department_id, is_active, created_at, updated_at) FROM stdin;
2	EMP001	Muhammad Deden Saputra	admin@freshwork.local	\N	$2y$12$8VKdxoEJt2PVhSMXZwldn.qfqjXp63B1p4lOZKXxkjc68PlPfqKcG	1	\N	t	2026-08-19 13:35:23.76724	2026-08-20 01:36:16
3	EMP002	Engineer IT Test	agent@freshwork.local	\N	$2y$12$8VKdxoEJt2PVhSMXZwldn.qfqjXp63B1p4lOZKXxkjc68PlPfqKcG	4	\N	t	2026-08-22 05:26:08.371595	2026-08-22 05:26:08.371595
4	EMP003	User Biasa Test	user@freshwork.local	\N	$2y$12$8VKdxoEJt2PVhSMXZwldn.qfqjXp63B1p4lOZKXxkjc68PlPfqKcG	5	\N	t	2026-08-22 05:26:08.371595	2026-08-22 05:26:08.371595
5	\N	Deswita Maharani	deswita@freshwork.local	\N	$2y$12$8VKdxoEJt2PVhSMXZwldn.qfqjXp63B1p4lOZKXxkjc68PlPfqKcG	4	\N	t	2026-08-24 10:15:43.344637	2026-08-24 10:15:43.344637
6	\N	Nevia Sista	nevia@freshwork.local	\N	$2y$12$8VKdxoEJt2PVhSMXZwldn.qfqjXp63B1p4lOZKXxkjc68PlPfqKcG	4	\N	t	2026-08-24 10:15:43.344637	2026-08-24 10:15:43.344637
7	\N	Pratama Taufik Juliantono	pratama@freshwork.local	\N	$2y$12$8VKdxoEJt2PVhSMXZwldn.qfqjXp63B1p4lOZKXxkjc68PlPfqKcG	4	\N	t	2026-08-24 10:15:43.344637	2026-08-24 10:15:43.344637
8	\N	Ayomi	ayomi@freshwork.local	\N	$2y$12$8VKdxoEJt2PVhSMXZwldn.qfqjXp63B1p4lOZKXxkjc68PlPfqKcG	4	\N	t	2026-08-24 10:15:43.344637	2026-08-24 10:15:43.344637
9	\N	Indra Lukman	indra@freshwork.local	\N	$2y$12$8VKdxoEJt2PVhSMXZwldn.qfqjXp63B1p4lOZKXxkjc68PlPfqKcG	4	\N	t	2026-08-24 10:15:43.344637	2026-08-24 10:15:43.344637
10	\N	Kaharuddin	kaharuddin@freshwork.local	\N	$2y$12$8VKdxoEJt2PVhSMXZwldn.qfqjXp63B1p4lOZKXxkjc68PlPfqKcG	4	\N	t	2026-08-24 10:15:43.344637	2026-08-24 10:15:43.344637
11	\N	Rafli Ramadhansyah	rafli@freshwork.local	\N	$2y$12$8VKdxoEJt2PVhSMXZwldn.qfqjXp63B1p4lOZKXxkjc68PlPfqKcG	4	\N	t	2026-08-24 10:15:43.344637	2026-08-24 10:15:43.344637
\.


--
-- TOC entry 5184 (class 0 OID 0)
-- Dependencies: 249
-- Name: asset_categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.asset_categories_id_seq', 1, false);


--
-- TOC entry 5185 (class 0 OID 0)
-- Dependencies: 253
-- Name: asset_maintenances_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.asset_maintenances_id_seq', 1, false);


--
-- TOC entry 5186 (class 0 OID 0)
-- Dependencies: 251
-- Name: assets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.assets_id_seq', 1, false);


--
-- TOC entry 5187 (class 0 OID 0)
-- Dependencies: 261
-- Name: audit_logs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.audit_logs_id_seq', 1, false);


--
-- TOC entry 5188 (class 0 OID 0)
-- Dependencies: 270
-- Name: category_fields_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.category_fields_id_seq', 26, true);


--
-- TOC entry 5189 (class 0 OID 0)
-- Dependencies: 219
-- Name: departments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.departments_id_seq', 1, true);


--
-- TOC entry 5190 (class 0 OID 0)
-- Dependencies: 255
-- Name: knowledge_articles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.knowledge_articles_id_seq', 1, false);


--
-- TOC entry 5191 (class 0 OID 0)
-- Dependencies: 266
-- Name: migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.migrations_id_seq', 1, false);


--
-- TOC entry 5192 (class 0 OID 0)
-- Dependencies: 257
-- Name: notifications_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.notifications_id_seq', 1, false);


--
-- TOC entry 5193 (class 0 OID 0)
-- Dependencies: 263
-- Name: permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.permissions_id_seq', 11, true);


--
-- TOC entry 5194 (class 0 OID 0)
-- Dependencies: 268
-- Name: personal_access_tokens_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.personal_access_tokens_id_seq', 41, true);


--
-- TOC entry 5195 (class 0 OID 0)
-- Dependencies: 217
-- Name: roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.roles_id_seq', 5, true);


--
-- TOC entry 5196 (class 0 OID 0)
-- Dependencies: 245
-- Name: slas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.slas_id_seq', 8, true);


--
-- TOC entry 5197 (class 0 OID 0)
-- Dependencies: 225
-- Name: support_group_members_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.support_group_members_id_seq', 8, true);


--
-- TOC entry 5198 (class 0 OID 0)
-- Dependencies: 223
-- Name: support_groups_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.support_groups_id_seq', 4, true);


--
-- TOC entry 5199 (class 0 OID 0)
-- Dependencies: 241
-- Name: ticket_assignment_histories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ticket_assignment_histories_id_seq', 5, true);


--
-- TOC entry 5200 (class 0 OID 0)
-- Dependencies: 237
-- Name: ticket_attachments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ticket_attachments_id_seq', 6, true);


--
-- TOC entry 5201 (class 0 OID 0)
-- Dependencies: 227
-- Name: ticket_categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ticket_categories_id_seq', 27, true);


--
-- TOC entry 5202 (class 0 OID 0)
-- Dependencies: 235
-- Name: ticket_comments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ticket_comments_id_seq', 8, true);


--
-- TOC entry 5203 (class 0 OID 0)
-- Dependencies: 272
-- Name: ticket_field_values_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ticket_field_values_id_seq', 1, false);


--
-- TOC entry 5204 (class 0 OID 0)
-- Dependencies: 229
-- Name: ticket_priorities_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ticket_priorities_id_seq', 8, true);


--
-- TOC entry 5205 (class 0 OID 0)
-- Dependencies: 247
-- Name: ticket_slas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ticket_slas_id_seq', 10, true);


--
-- TOC entry 5206 (class 0 OID 0)
-- Dependencies: 239
-- Name: ticket_status_histories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ticket_status_histories_id_seq', 10, true);


--
-- TOC entry 5207 (class 0 OID 0)
-- Dependencies: 231
-- Name: ticket_statuses_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ticket_statuses_id_seq', 10, true);


--
-- TOC entry 5208 (class 0 OID 0)
-- Dependencies: 259
-- Name: ticket_surveys_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ticket_surveys_id_seq', 1, true);


--
-- TOC entry 5209 (class 0 OID 0)
-- Dependencies: 243
-- Name: ticket_worklogs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ticket_worklogs_id_seq', 2, true);


--
-- TOC entry 5210 (class 0 OID 0)
-- Dependencies: 233
-- Name: tickets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tickets_id_seq', 13, true);


--
-- TOC entry 5211 (class 0 OID 0)
-- Dependencies: 221
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 11, true);


--
-- TOC entry 4877 (class 2606 OID 17529)
-- Name: asset_categories asset_categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.asset_categories
    ADD CONSTRAINT asset_categories_pkey PRIMARY KEY (id);


--
-- TOC entry 4883 (class 2606 OID 17561)
-- Name: asset_maintenances asset_maintenances_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.asset_maintenances
    ADD CONSTRAINT asset_maintenances_pkey PRIMARY KEY (id);


--
-- TOC entry 4879 (class 2606 OID 17542)
-- Name: assets assets_asset_code_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.assets
    ADD CONSTRAINT assets_asset_code_key UNIQUE (asset_code);


--
-- TOC entry 4881 (class 2606 OID 17540)
-- Name: assets assets_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.assets
    ADD CONSTRAINT assets_pkey PRIMARY KEY (id);


--
-- TOC entry 4891 (class 2606 OID 17624)
-- Name: audit_logs audit_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.audit_logs
    ADD CONSTRAINT audit_logs_pkey PRIMARY KEY (id);


--
-- TOC entry 4906 (class 2606 OID 17694)
-- Name: category_fields category_fields_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.category_fields
    ADD CONSTRAINT category_fields_pkey PRIMARY KEY (id);


--
-- TOC entry 4843 (class 2606 OID 17258)
-- Name: departments departments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.departments
    ADD CONSTRAINT departments_pkey PRIMARY KEY (id);


--
-- TOC entry 4885 (class 2606 OID 17577)
-- Name: knowledge_articles knowledge_articles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.knowledge_articles
    ADD CONSTRAINT knowledge_articles_pkey PRIMARY KEY (id);


--
-- TOC entry 4899 (class 2606 OID 17662)
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- TOC entry 4887 (class 2606 OID 17593)
-- Name: notifications notifications_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_pkey PRIMARY KEY (id);


--
-- TOC entry 4893 (class 2606 OID 17640)
-- Name: permissions permissions_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.permissions
    ADD CONSTRAINT permissions_name_key UNIQUE (name);


--
-- TOC entry 4895 (class 2606 OID 17638)
-- Name: permissions permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.permissions
    ADD CONSTRAINT permissions_pkey PRIMARY KEY (id);


--
-- TOC entry 4901 (class 2606 OID 17672)
-- Name: personal_access_tokens personal_access_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_access_tokens
    ADD CONSTRAINT personal_access_tokens_pkey PRIMARY KEY (id);


--
-- TOC entry 4903 (class 2606 OID 17674)
-- Name: personal_access_tokens personal_access_tokens_token_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.personal_access_tokens
    ADD CONSTRAINT personal_access_tokens_token_key UNIQUE (token);


--
-- TOC entry 4897 (class 2606 OID 17645)
-- Name: role_permissions role_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role_permissions
    ADD CONSTRAINT role_permissions_pkey PRIMARY KEY (role_id, permission_id);


--
-- TOC entry 4839 (class 2606 OID 17248)
-- Name: roles roles_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_name_key UNIQUE (name);


--
-- TOC entry 4841 (class 2606 OID 17246)
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (id);


--
-- TOC entry 4873 (class 2606 OID 17501)
-- Name: slas slas_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.slas
    ADD CONSTRAINT slas_pkey PRIMARY KEY (id);


--
-- TOC entry 4851 (class 2606 OID 17300)
-- Name: support_group_members support_group_members_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.support_group_members
    ADD CONSTRAINT support_group_members_pkey PRIMARY KEY (id);


--
-- TOC entry 4849 (class 2606 OID 17292)
-- Name: support_groups support_groups_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.support_groups
    ADD CONSTRAINT support_groups_pkey PRIMARY KEY (id);


--
-- TOC entry 4869 (class 2606 OID 17453)
-- Name: ticket_assignment_histories ticket_assignment_histories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_assignment_histories
    ADD CONSTRAINT ticket_assignment_histories_pkey PRIMARY KEY (id);


--
-- TOC entry 4865 (class 2606 OID 17407)
-- Name: ticket_attachments ticket_attachments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_attachments
    ADD CONSTRAINT ticket_attachments_pkey PRIMARY KEY (id);


--
-- TOC entry 4853 (class 2606 OID 17319)
-- Name: ticket_categories ticket_categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_categories
    ADD CONSTRAINT ticket_categories_pkey PRIMARY KEY (id);


--
-- TOC entry 4863 (class 2606 OID 17387)
-- Name: ticket_comments ticket_comments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_comments
    ADD CONSTRAINT ticket_comments_pkey PRIMARY KEY (id);


--
-- TOC entry 4908 (class 2606 OID 17708)
-- Name: ticket_field_values ticket_field_values_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_field_values
    ADD CONSTRAINT ticket_field_values_pkey PRIMARY KEY (id);


--
-- TOC entry 4855 (class 2606 OID 17326)
-- Name: ticket_priorities ticket_priorities_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_priorities
    ADD CONSTRAINT ticket_priorities_pkey PRIMARY KEY (id);


--
-- TOC entry 4875 (class 2606 OID 17510)
-- Name: ticket_slas ticket_slas_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_slas
    ADD CONSTRAINT ticket_slas_pkey PRIMARY KEY (id);


--
-- TOC entry 4867 (class 2606 OID 17425)
-- Name: ticket_status_histories ticket_status_histories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_status_histories
    ADD CONSTRAINT ticket_status_histories_pkey PRIMARY KEY (id);


--
-- TOC entry 4857 (class 2606 OID 17333)
-- Name: ticket_statuses ticket_statuses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_statuses
    ADD CONSTRAINT ticket_statuses_pkey PRIMARY KEY (id);


--
-- TOC entry 4889 (class 2606 OID 17609)
-- Name: ticket_surveys ticket_surveys_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_surveys
    ADD CONSTRAINT ticket_surveys_pkey PRIMARY KEY (id);


--
-- TOC entry 4871 (class 2606 OID 17483)
-- Name: ticket_worklogs ticket_worklogs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_worklogs
    ADD CONSTRAINT ticket_worklogs_pkey PRIMARY KEY (id);


--
-- TOC entry 4859 (class 2606 OID 17345)
-- Name: tickets tickets_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT tickets_pkey PRIMARY KEY (id);


--
-- TOC entry 4861 (class 2606 OID 17347)
-- Name: tickets tickets_ticket_number_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT tickets_ticket_number_key UNIQUE (ticket_number);


--
-- TOC entry 4845 (class 2606 OID 17272)
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- TOC entry 4847 (class 2606 OID 17270)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 4904 (class 1259 OID 17675)
-- Name: personal_access_tokens_tokenable_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX personal_access_tokens_tokenable_idx ON public.personal_access_tokens USING btree (tokenable_type, tokenable_id);


--
-- TOC entry 4939 (class 2606 OID 17562)
-- Name: asset_maintenances asset_maintenances_asset_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.asset_maintenances
    ADD CONSTRAINT asset_maintenances_asset_id_fkey FOREIGN KEY (asset_id) REFERENCES public.assets(id);


--
-- TOC entry 4937 (class 2606 OID 17548)
-- Name: assets assets_assigned_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.assets
    ADD CONSTRAINT assets_assigned_user_id_fkey FOREIGN KEY (assigned_user_id) REFERENCES public.users(id);


--
-- TOC entry 4938 (class 2606 OID 17543)
-- Name: assets assets_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.assets
    ADD CONSTRAINT assets_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.asset_categories(id);


--
-- TOC entry 4943 (class 2606 OID 17625)
-- Name: audit_logs audit_logs_action_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.audit_logs
    ADD CONSTRAINT audit_logs_action_by_fkey FOREIGN KEY (action_by) REFERENCES public.users(id);


--
-- TOC entry 4946 (class 2606 OID 17695)
-- Name: category_fields category_fields_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.category_fields
    ADD CONSTRAINT category_fields_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.ticket_categories(id) ON DELETE CASCADE;


--
-- TOC entry 4913 (class 2606 OID 24576)
-- Name: ticket_categories fk_ticket_categories_support_group; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_categories
    ADD CONSTRAINT fk_ticket_categories_support_group FOREIGN KEY (support_group_id) REFERENCES public.support_groups(id) ON DELETE SET NULL;


--
-- TOC entry 4940 (class 2606 OID 17578)
-- Name: knowledge_articles knowledge_articles_author_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.knowledge_articles
    ADD CONSTRAINT knowledge_articles_author_id_fkey FOREIGN KEY (author_id) REFERENCES public.users(id);


--
-- TOC entry 4941 (class 2606 OID 17594)
-- Name: notifications notifications_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- TOC entry 4944 (class 2606 OID 17651)
-- Name: role_permissions role_permissions_permission_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role_permissions
    ADD CONSTRAINT role_permissions_permission_id_fkey FOREIGN KEY (permission_id) REFERENCES public.permissions(id) ON DELETE CASCADE;


--
-- TOC entry 4945 (class 2606 OID 17646)
-- Name: role_permissions role_permissions_role_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role_permissions
    ADD CONSTRAINT role_permissions_role_id_fkey FOREIGN KEY (role_id) REFERENCES public.roles(id) ON DELETE CASCADE;


--
-- TOC entry 4911 (class 2606 OID 17301)
-- Name: support_group_members support_group_members_group_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.support_group_members
    ADD CONSTRAINT support_group_members_group_id_fkey FOREIGN KEY (group_id) REFERENCES public.support_groups(id);


--
-- TOC entry 4912 (class 2606 OID 17306)
-- Name: support_group_members support_group_members_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.support_group_members
    ADD CONSTRAINT support_group_members_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- TOC entry 4929 (class 2606 OID 17469)
-- Name: ticket_assignment_histories ticket_assignment_histories_assigned_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_assignment_histories
    ADD CONSTRAINT ticket_assignment_histories_assigned_by_fkey FOREIGN KEY (assigned_by) REFERENCES public.users(id);


--
-- TOC entry 4930 (class 2606 OID 17464)
-- Name: ticket_assignment_histories ticket_assignment_histories_new_assignee_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_assignment_histories
    ADD CONSTRAINT ticket_assignment_histories_new_assignee_fkey FOREIGN KEY (new_assignee) REFERENCES public.users(id);


--
-- TOC entry 4931 (class 2606 OID 17459)
-- Name: ticket_assignment_histories ticket_assignment_histories_old_assignee_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_assignment_histories
    ADD CONSTRAINT ticket_assignment_histories_old_assignee_fkey FOREIGN KEY (old_assignee) REFERENCES public.users(id);


--
-- TOC entry 4932 (class 2606 OID 17454)
-- Name: ticket_assignment_histories ticket_assignment_histories_ticket_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_assignment_histories
    ADD CONSTRAINT ticket_assignment_histories_ticket_id_fkey FOREIGN KEY (ticket_id) REFERENCES public.tickets(id);


--
-- TOC entry 4923 (class 2606 OID 17408)
-- Name: ticket_attachments ticket_attachments_ticket_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_attachments
    ADD CONSTRAINT ticket_attachments_ticket_id_fkey FOREIGN KEY (ticket_id) REFERENCES public.tickets(id);


--
-- TOC entry 4924 (class 2606 OID 17413)
-- Name: ticket_attachments ticket_attachments_uploaded_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_attachments
    ADD CONSTRAINT ticket_attachments_uploaded_by_fkey FOREIGN KEY (uploaded_by) REFERENCES public.users(id);


--
-- TOC entry 4914 (class 2606 OID 17677)
-- Name: ticket_categories ticket_categories_parent_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_categories
    ADD CONSTRAINT ticket_categories_parent_id_fkey FOREIGN KEY (parent_id) REFERENCES public.ticket_categories(id) ON DELETE CASCADE;


--
-- TOC entry 4921 (class 2606 OID 17388)
-- Name: ticket_comments ticket_comments_ticket_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_comments
    ADD CONSTRAINT ticket_comments_ticket_id_fkey FOREIGN KEY (ticket_id) REFERENCES public.tickets(id);


--
-- TOC entry 4922 (class 2606 OID 17393)
-- Name: ticket_comments ticket_comments_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_comments
    ADD CONSTRAINT ticket_comments_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- TOC entry 4947 (class 2606 OID 17714)
-- Name: ticket_field_values ticket_field_values_category_field_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_field_values
    ADD CONSTRAINT ticket_field_values_category_field_id_fkey FOREIGN KEY (category_field_id) REFERENCES public.category_fields(id) ON DELETE CASCADE;


--
-- TOC entry 4948 (class 2606 OID 17709)
-- Name: ticket_field_values ticket_field_values_ticket_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_field_values
    ADD CONSTRAINT ticket_field_values_ticket_id_fkey FOREIGN KEY (ticket_id) REFERENCES public.tickets(id) ON DELETE CASCADE;


--
-- TOC entry 4935 (class 2606 OID 17516)
-- Name: ticket_slas ticket_slas_sla_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_slas
    ADD CONSTRAINT ticket_slas_sla_id_fkey FOREIGN KEY (sla_id) REFERENCES public.slas(id);


--
-- TOC entry 4936 (class 2606 OID 17511)
-- Name: ticket_slas ticket_slas_ticket_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_slas
    ADD CONSTRAINT ticket_slas_ticket_id_fkey FOREIGN KEY (ticket_id) REFERENCES public.tickets(id);


--
-- TOC entry 4925 (class 2606 OID 17441)
-- Name: ticket_status_histories ticket_status_histories_changed_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_status_histories
    ADD CONSTRAINT ticket_status_histories_changed_by_fkey FOREIGN KEY (changed_by) REFERENCES public.users(id);


--
-- TOC entry 4926 (class 2606 OID 17436)
-- Name: ticket_status_histories ticket_status_histories_new_status_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_status_histories
    ADD CONSTRAINT ticket_status_histories_new_status_id_fkey FOREIGN KEY (new_status_id) REFERENCES public.ticket_statuses(id);


--
-- TOC entry 4927 (class 2606 OID 17431)
-- Name: ticket_status_histories ticket_status_histories_old_status_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_status_histories
    ADD CONSTRAINT ticket_status_histories_old_status_id_fkey FOREIGN KEY (old_status_id) REFERENCES public.ticket_statuses(id);


--
-- TOC entry 4928 (class 2606 OID 17426)
-- Name: ticket_status_histories ticket_status_histories_ticket_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_status_histories
    ADD CONSTRAINT ticket_status_histories_ticket_id_fkey FOREIGN KEY (ticket_id) REFERENCES public.tickets(id);


--
-- TOC entry 4942 (class 2606 OID 17610)
-- Name: ticket_surveys ticket_surveys_ticket_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_surveys
    ADD CONSTRAINT ticket_surveys_ticket_id_fkey FOREIGN KEY (ticket_id) REFERENCES public.tickets(id);


--
-- TOC entry 4933 (class 2606 OID 17489)
-- Name: ticket_worklogs ticket_worklogs_engineer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_worklogs
    ADD CONSTRAINT ticket_worklogs_engineer_id_fkey FOREIGN KEY (engineer_id) REFERENCES public.users(id);


--
-- TOC entry 4934 (class 2606 OID 17484)
-- Name: ticket_worklogs ticket_worklogs_ticket_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket_worklogs
    ADD CONSTRAINT ticket_worklogs_ticket_id_fkey FOREIGN KEY (ticket_id) REFERENCES public.tickets(id);


--
-- TOC entry 4915 (class 2606 OID 17353)
-- Name: tickets tickets_assigned_to_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT tickets_assigned_to_fkey FOREIGN KEY (assigned_to) REFERENCES public.users(id);


--
-- TOC entry 4916 (class 2606 OID 17363)
-- Name: tickets tickets_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT tickets_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.ticket_categories(id);


--
-- TOC entry 4917 (class 2606 OID 17358)
-- Name: tickets tickets_group_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT tickets_group_id_fkey FOREIGN KEY (group_id) REFERENCES public.support_groups(id);


--
-- TOC entry 4918 (class 2606 OID 17368)
-- Name: tickets tickets_priority_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT tickets_priority_id_fkey FOREIGN KEY (priority_id) REFERENCES public.ticket_priorities(id);


--
-- TOC entry 4919 (class 2606 OID 17348)
-- Name: tickets tickets_requester_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT tickets_requester_id_fkey FOREIGN KEY (requester_id) REFERENCES public.users(id);


--
-- TOC entry 4920 (class 2606 OID 17373)
-- Name: tickets tickets_status_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tickets
    ADD CONSTRAINT tickets_status_id_fkey FOREIGN KEY (status_id) REFERENCES public.ticket_statuses(id);


--
-- TOC entry 4909 (class 2606 OID 17278)
-- Name: users users_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.departments(id);


--
-- TOC entry 4910 (class 2606 OID 17273)
-- Name: users users_role_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_role_id_fkey FOREIGN KEY (role_id) REFERENCES public.roles(id);


-- Completed on 2026-08-24 18:13:04

--
-- PostgreSQL database dump complete
--

\unrestrict 8iPXTML4MJ45Jrg5zwqbZUWn7tQXLSwMWgpagc0tzYImTbd7cxaFbephf5TTGMu

