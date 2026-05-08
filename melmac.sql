--
-- PostgreSQL database dump
--

\restrict vevToNXJmMTyM0lOXSVivh8zFqiiGARAxs5zxVTZW3uQttl6wIYYugZ7SLRnTRb

-- Dumped from database version 16.11
-- Dumped by pg_dump version 18.1

-- Started on 2026-03-20 11:34:38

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
-- TOC entry 5 (class 2615 OID 2200)
-- Name: public; Type: SCHEMA; Schema: -; Owner: root
--

-- *not* creating schema, since initdb creates it


ALTER SCHEMA public OWNER TO root;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 215 (class 1259 OID 16548)
-- Name: api_address_locality; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_address_locality (
    id bigint NOT NULL,
    name character varying(50) NOT NULL,
    code integer,
    state boolean NOT NULL,
    city_id bigint NOT NULL,
    subzone_id bigint NOT NULL,
    zone_id bigint NOT NULL
);


ALTER TABLE public.api_address_locality OWNER TO root;

--
-- TOC entry 216 (class 1259 OID 16551)
-- Name: api_address_locality_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_address_locality_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_address_locality_id_seq OWNER TO root;

--
-- TOC entry 5976 (class 0 OID 0)
-- Dependencies: 216
-- Name: api_address_locality_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_address_locality_id_seq OWNED BY public.api_address_locality.id;


--
-- TOC entry 217 (class 1259 OID 16552)
-- Name: api_address_neighborhood; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_address_neighborhood (
    id bigint NOT NULL,
    name character varying(100) NOT NULL,
    state boolean NOT NULL,
    upz_id bigint NOT NULL
);


ALTER TABLE public.api_address_neighborhood OWNER TO root;

--
-- TOC entry 218 (class 1259 OID 16555)
-- Name: api_address_neighborhood_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_address_neighborhood_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_address_neighborhood_id_seq OWNER TO root;

--
-- TOC entry 5977 (class 0 OID 0)
-- Dependencies: 218
-- Name: api_address_neighborhood_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_address_neighborhood_id_seq OWNED BY public.api_address_neighborhood.id;


--
-- TOC entry 219 (class 1259 OID 16556)
-- Name: api_address_order; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_address_order (
    id bigint NOT NULL,
    "order" integer NOT NULL,
    state boolean NOT NULL,
    upz_id bigint NOT NULL
);


ALTER TABLE public.api_address_order OWNER TO root;

--
-- TOC entry 220 (class 1259 OID 16559)
-- Name: api_address_order_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_address_order_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_address_order_id_seq OWNER TO root;

--
-- TOC entry 5978 (class 0 OID 0)
-- Dependencies: 220
-- Name: api_address_order_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_address_order_id_seq OWNED BY public.api_address_order.id;


--
-- TOC entry 221 (class 1259 OID 16560)
-- Name: api_address_upz; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_address_upz (
    id bigint NOT NULL,
    name character varying(50) NOT NULL,
    code integer NOT NULL,
    state boolean NOT NULL,
    locality_id bigint NOT NULL
);


ALTER TABLE public.api_address_upz OWNER TO root;

--
-- TOC entry 222 (class 1259 OID 16563)
-- Name: api_address_upz_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_address_upz_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_address_upz_id_seq OWNER TO root;

--
-- TOC entry 5979 (class 0 OID 0)
-- Dependencies: 222
-- Name: api_address_upz_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_address_upz_id_seq OWNED BY public.api_address_upz.id;


--
-- TOC entry 223 (class 1259 OID 16564)
-- Name: api_address_zone; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_address_zone (
    id bigint NOT NULL,
    name character varying(30) NOT NULL,
    state boolean NOT NULL
);


ALTER TABLE public.api_address_zone OWNER TO root;

--
-- TOC entry 224 (class 1259 OID 16567)
-- Name: api_address_zone_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_address_zone_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_address_zone_id_seq OWNER TO root;

--
-- TOC entry 5980 (class 0 OID 0)
-- Dependencies: 224
-- Name: api_address_zone_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_address_zone_id_seq OWNED BY public.api_address_zone.id;


--
-- TOC entry 225 (class 1259 OID 16568)
-- Name: api_ani_lyn_melmac; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_ani_lyn_melmac (
    id bigint NOT NULL,
    first_name character varying(20) NOT NULL,
    middle_name character varying(20),
    first_last_name character varying(20) NOT NULL,
    second_last_name character varying(20),
    identification bigint NOT NULL,
    live character varying(20),
    expedition_date character varying(20) NOT NULL,
    data_form character varying(60000) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    type_identification_id bigint NOT NULL
);


ALTER TABLE public.api_ani_lyn_melmac OWNER TO root;

--
-- TOC entry 226 (class 1259 OID 16573)
-- Name: api_ani_lyn_melmac_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_ani_lyn_melmac_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_ani_lyn_melmac_id_seq OWNER TO root;

--
-- TOC entry 5981 (class 0 OID 0)
-- Dependencies: 226
-- Name: api_ani_lyn_melmac_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_ani_lyn_melmac_id_seq OWNED BY public.api_ani_lyn_melmac.id;


--
-- TOC entry 227 (class 1259 OID 16574)
-- Name: api_answer_consecutive; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_answer_consecutive (
    id bigint NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    created_by_id bigint,
    form_consecutive_id bigint NOT NULL,
    latitude double precision,
    longitude double precision,
    online boolean NOT NULL,
    source integer NOT NULL,
    status integer NOT NULL,
    public boolean NOT NULL,
    serial_number_id bigint,
    form_version integer NOT NULL,
    doc_hash text
);


ALTER TABLE public.api_answer_consecutive OWNER TO root;

--
-- TOC entry 228 (class 1259 OID 16579)
-- Name: api_answer_consecutive_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_answer_consecutive_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_answer_consecutive_id_seq OWNER TO root;

--
-- TOC entry 5982 (class 0 OID 0)
-- Dependencies: 228
-- Name: api_answer_consecutive_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_answer_consecutive_id_seq OWNED BY public.api_answer_consecutive.id;


--
-- TOC entry 229 (class 1259 OID 16580)
-- Name: api_answer_envelope; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_answer_envelope (
    id bigint NOT NULL,
    public boolean NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    doc_hash text,
    state boolean NOT NULL,
    envelope_version_id bigint NOT NULL,
    serial_number_id bigint,
    status integer NOT NULL,
    token_link character varying(100) NOT NULL
);


ALTER TABLE public.api_answer_envelope OWNER TO root;

--
-- TOC entry 230 (class 1259 OID 16585)
-- Name: api_answer_envelope_approve; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_answer_envelope_approve (
    id bigint NOT NULL,
    token_link character varying(100) NOT NULL,
    approve boolean,
    comment text NOT NULL,
    approve_date timestamp with time zone,
    answer_envelope_user_id bigint NOT NULL
);


ALTER TABLE public.api_answer_envelope_approve OWNER TO root;

--
-- TOC entry 231 (class 1259 OID 16590)
-- Name: api_answer_envelope_approve_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_answer_envelope_approve_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_answer_envelope_approve_id_seq OWNER TO root;

--
-- TOC entry 5983 (class 0 OID 0)
-- Dependencies: 231
-- Name: api_answer_envelope_approve_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_answer_envelope_approve_id_seq OWNED BY public.api_answer_envelope_approve.id;


--
-- TOC entry 232 (class 1259 OID 16591)
-- Name: api_answer_envelope_checker; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_answer_envelope_checker (
    id bigint NOT NULL,
    token_link character varying(100) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    answer_envelope_user_id bigint NOT NULL,
    token integer NOT NULL
);


ALTER TABLE public.api_answer_envelope_checker OWNER TO root;

--
-- TOC entry 233 (class 1259 OID 16594)
-- Name: api_answer_envelope_checker_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_answer_envelope_checker_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_answer_envelope_checker_id_seq OWNER TO root;

--
-- TOC entry 5984 (class 0 OID 0)
-- Dependencies: 233
-- Name: api_answer_envelope_checker_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_answer_envelope_checker_id_seq OWNED BY public.api_answer_envelope_checker.id;


--
-- TOC entry 234 (class 1259 OID 16595)
-- Name: api_answer_envelope_extend; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_answer_envelope_extend (
    id bigint NOT NULL,
    answer_envelope_id bigint NOT NULL,
    answer_envelope_child_id bigint NOT NULL,
    external_user_id bigint
);


ALTER TABLE public.api_answer_envelope_extend OWNER TO root;

--
-- TOC entry 235 (class 1259 OID 16598)
-- Name: api_answer_envelope_extend_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_answer_envelope_extend_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_answer_envelope_extend_id_seq OWNER TO root;

--
-- TOC entry 5985 (class 0 OID 0)
-- Dependencies: 235
-- Name: api_answer_envelope_extend_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_answer_envelope_extend_id_seq OWNED BY public.api_answer_envelope_extend.id;


--
-- TOC entry 236 (class 1259 OID 16599)
-- Name: api_answer_envelope_field; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_answer_envelope_field (
    id bigint NOT NULL,
    value text NOT NULL,
    state boolean NOT NULL,
    answer_envelope_user_id bigint,
    field_user_id bigint NOT NULL
);


ALTER TABLE public.api_answer_envelope_field OWNER TO root;

--
-- TOC entry 237 (class 1259 OID 16604)
-- Name: api_answer_envelope_field_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_answer_envelope_field_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_answer_envelope_field_id_seq OWNER TO root;

--
-- TOC entry 5986 (class 0 OID 0)
-- Dependencies: 237
-- Name: api_answer_envelope_field_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_answer_envelope_field_id_seq OWNED BY public.api_answer_envelope_field.id;


--
-- TOC entry 238 (class 1259 OID 16605)
-- Name: api_answer_envelope_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_answer_envelope_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_answer_envelope_id_seq OWNER TO root;

--
-- TOC entry 5987 (class 0 OID 0)
-- Dependencies: 238
-- Name: api_answer_envelope_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_answer_envelope_id_seq OWNED BY public.api_answer_envelope.id;


--
-- TOC entry 239 (class 1259 OID 16606)
-- Name: api_answer_envelope_user; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_answer_envelope_user (
    id bigint NOT NULL,
    source integer NOT NULL,
    online boolean NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    longitude double precision,
    latitude double precision,
    state boolean NOT NULL,
    answer_envelope_id bigint NOT NULL,
    envelope_user_id bigint NOT NULL,
    user_rol_id bigint,
    approver boolean NOT NULL,
    limit_time character varying(10) NOT NULL,
    notification_date timestamp with time zone,
    token_link character varying(100) NOT NULL,
    type_user integer NOT NULL,
    "user" integer,
    limit_public integer NOT NULL
);


ALTER TABLE public.api_answer_envelope_user OWNER TO root;

--
-- TOC entry 240 (class 1259 OID 16609)
-- Name: api_answer_envelope_user_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_answer_envelope_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_answer_envelope_user_id_seq OWNER TO root;

--
-- TOC entry 5988 (class 0 OID 0)
-- Dependencies: 240
-- Name: api_answer_envelope_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_answer_envelope_user_id_seq OWNED BY public.api_answer_envelope_user.id;


--
-- TOC entry 241 (class 1259 OID 16610)
-- Name: api_answer_envelope_verified; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_answer_envelope_verified (
    id bigint NOT NULL,
    identification bigint,
    token_link character varying(100) NOT NULL,
    checker_td boolean,
    checker_hd boolean,
    verified boolean,
    comment text NOT NULL,
    verified_date timestamp with time zone,
    checker_date timestamp with time zone,
    status integer NOT NULL,
    answer_envelope_user_id bigint,
    type_identification_id bigint,
    identification_back character varying(100),
    identification_front character varying(100)
);


ALTER TABLE public.api_answer_envelope_verified OWNER TO root;

--
-- TOC entry 242 (class 1259 OID 16615)
-- Name: api_answer_envelope_verified_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_answer_envelope_verified_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_answer_envelope_verified_id_seq OWNER TO root;

--
-- TOC entry 5989 (class 0 OID 0)
-- Dependencies: 242
-- Name: api_answer_envelope_verified_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_answer_envelope_verified_id_seq OWNED BY public.api_answer_envelope_verified.id;


--
-- TOC entry 243 (class 1259 OID 16616)
-- Name: api_answer_field; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_answer_field (
    id bigint NOT NULL,
    value text NOT NULL,
    answer_form_id bigint NOT NULL,
    form_field_id bigint NOT NULL,
    state boolean NOT NULL
);


ALTER TABLE public.api_answer_field OWNER TO root;

--
-- TOC entry 244 (class 1259 OID 16621)
-- Name: api_answer_field_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_answer_field_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_answer_field_id_seq OWNER TO root;

--
-- TOC entry 5990 (class 0 OID 0)
-- Dependencies: 244
-- Name: api_answer_field_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_answer_field_id_seq OWNED BY public.api_answer_field.id;


--
-- TOC entry 245 (class 1259 OID 16622)
-- Name: api_answer_form; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_answer_form (
    id bigint NOT NULL,
    source integer NOT NULL,
    online boolean NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    created_by_id bigint,
    form_enterprise_id bigint NOT NULL,
    consecutive boolean NOT NULL,
    latitude double precision,
    longitude double precision,
    public boolean NOT NULL,
    serial_number_id bigint,
    form_version integer NOT NULL,
    doc_hash text,
    time_stamp timestamp with time zone,
    fill_out integer NOT NULL
);


ALTER TABLE public.api_answer_form OWNER TO root;

--
-- TOC entry 246 (class 1259 OID 16627)
-- Name: api_answer_form_consecutive; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_answer_form_consecutive (
    id bigint NOT NULL,
    state boolean NOT NULL,
    answer_consecutive_id bigint NOT NULL,
    answer_form_id bigint NOT NULL
);


ALTER TABLE public.api_answer_form_consecutive OWNER TO root;

--
-- TOC entry 247 (class 1259 OID 16630)
-- Name: api_answer_form_consecutive_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_answer_form_consecutive_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_answer_form_consecutive_id_seq OWNER TO root;

--
-- TOC entry 5991 (class 0 OID 0)
-- Dependencies: 247
-- Name: api_answer_form_consecutive_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_answer_form_consecutive_id_seq OWNED BY public.api_answer_form_consecutive.id;


--
-- TOC entry 248 (class 1259 OID 16631)
-- Name: api_answer_form_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_answer_form_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_answer_form_id_seq OWNER TO root;

--
-- TOC entry 5992 (class 0 OID 0)
-- Dependencies: 248
-- Name: api_answer_form_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_answer_form_id_seq OWNED BY public.api_answer_form.id;


--
-- TOC entry 249 (class 1259 OID 16632)
-- Name: api_api_detail; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_api_detail (
    id bigint NOT NULL,
    name character varying(100) NOT NULL,
    description character varying(200) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL
);


ALTER TABLE public.api_api_detail OWNER TO root;

--
-- TOC entry 250 (class 1259 OID 16635)
-- Name: api_api_detail_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_api_detail_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_api_detail_id_seq OWNER TO root;

--
-- TOC entry 5993 (class 0 OID 0)
-- Dependencies: 250
-- Name: api_api_detail_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_api_detail_id_seq OWNED BY public.api_api_detail.id;


--
-- TOC entry 251 (class 1259 OID 16636)
-- Name: api_api_packages; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_api_packages (
    id bigint NOT NULL,
    "limit" integer NOT NULL,
    used integer NOT NULL,
    state boolean NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    api_id bigint NOT NULL,
    enterprise_id bigint
);


ALTER TABLE public.api_api_packages OWNER TO root;

--
-- TOC entry 252 (class 1259 OID 16639)
-- Name: api_api_packages_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_api_packages_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_api_packages_id_seq OWNER TO root;

--
-- TOC entry 5994 (class 0 OID 0)
-- Dependencies: 252
-- Name: api_api_packages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_api_packages_id_seq OWNED BY public.api_api_packages.id;


--
-- TOC entry 253 (class 1259 OID 16640)
-- Name: api_api_registry; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_api_registry (
    id bigint NOT NULL,
    value text NOT NULL,
    date timestamp with time zone NOT NULL,
    api_id bigint NOT NULL,
    status integer NOT NULL,
    enterprise_id bigint NOT NULL,
    type_consume integer NOT NULL,
    consume_pkg_id bigint
);


ALTER TABLE public.api_api_registry OWNER TO root;

--
-- TOC entry 254 (class 1259 OID 16645)
-- Name: api_api_registry_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_api_registry_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_api_registry_id_seq OWNER TO root;

--
-- TOC entry 5995 (class 0 OID 0)
-- Dependencies: 254
-- Name: api_api_registry_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_api_registry_id_seq OWNED BY public.api_api_registry.id;


--
-- TOC entry 255 (class 1259 OID 16646)
-- Name: api_api_usage; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_api_usage (
    id bigint NOT NULL,
    "limit" integer NOT NULL,
    api_id bigint NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    enterprise_id bigint,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL
);


ALTER TABLE public.api_api_usage OWNER TO root;

--
-- TOC entry 256 (class 1259 OID 16649)
-- Name: api_api_usage_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_api_usage_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_api_usage_id_seq OWNER TO root;

--
-- TOC entry 5996 (class 0 OID 0)
-- Dependencies: 256
-- Name: api_api_usage_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_api_usage_id_seq OWNED BY public.api_api_usage.id;


--
-- TOC entry 257 (class 1259 OID 16650)
-- Name: api_authentication; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_authentication (
    id bigint NOT NULL,
    name character varying(40) NOT NULL,
    description character varying(500) NOT NULL,
    state boolean NOT NULL
);


ALTER TABLE public.api_authentication OWNER TO root;

--
-- TOC entry 258 (class 1259 OID 16655)
-- Name: api_authentication_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_authentication_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_authentication_id_seq OWNER TO root;

--
-- TOC entry 5997 (class 0 OID 0)
-- Dependencies: 258
-- Name: api_authentication_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_authentication_id_seq OWNED BY public.api_authentication.id;


--
-- TOC entry 259 (class 1259 OID 16656)
-- Name: api_authentication_user; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_authentication_user (
    id bigint NOT NULL,
    content character varying(500) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    authentication_id bigint NOT NULL,
    user_id bigint NOT NULL
);


ALTER TABLE public.api_authentication_user OWNER TO root;

--
-- TOC entry 260 (class 1259 OID 16661)
-- Name: api_authentication_user_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_authentication_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_authentication_user_id_seq OWNER TO root;

--
-- TOC entry 5998 (class 0 OID 0)
-- Dependencies: 260
-- Name: api_authentication_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_authentication_user_id_seq OWNED BY public.api_authentication_user.id;


--
-- TOC entry 261 (class 1259 OID 16662)
-- Name: api_category_enterprise; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_category_enterprise (
    id bigint NOT NULL,
    name character varying(30) NOT NULL,
    description character varying(200) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    enterprise_id bigint NOT NULL
);


ALTER TABLE public.api_category_enterprise OWNER TO root;

--
-- TOC entry 262 (class 1259 OID 16665)
-- Name: api_category_enterprise_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_category_enterprise_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_category_enterprise_id_seq OWNER TO root;

--
-- TOC entry 5999 (class 0 OID 0)
-- Dependencies: 262
-- Name: api_category_enterprise_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_category_enterprise_id_seq OWNED BY public.api_category_enterprise.id;


--
-- TOC entry 263 (class 1259 OID 16666)
-- Name: api_category_user; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_category_user (
    id bigint NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    category_enterprise_id bigint NOT NULL,
    user_id bigint NOT NULL
);


ALTER TABLE public.api_category_user OWNER TO root;

--
-- TOC entry 264 (class 1259 OID 16669)
-- Name: api_category_user_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_category_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_category_user_id_seq OWNER TO root;

--
-- TOC entry 6000 (class 0 OID 0)
-- Dependencies: 264
-- Name: api_category_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_category_user_id_seq OWNED BY public.api_category_user.id;


--
-- TOC entry 265 (class 1259 OID 16670)
-- Name: api_chat_user; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_chat_user (
    id bigint NOT NULL,
    message character varying(500) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    from_user_id bigint NOT NULL,
    to_user_id bigint NOT NULL
);


ALTER TABLE public.api_chat_user OWNER TO root;

--
-- TOC entry 266 (class 1259 OID 16675)
-- Name: api_chat_user_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_chat_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_chat_user_id_seq OWNER TO root;

--
-- TOC entry 6001 (class 0 OID 0)
-- Dependencies: 266
-- Name: api_chat_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_chat_user_id_seq OWNED BY public.api_chat_user.id;


--
-- TOC entry 267 (class 1259 OID 16676)
-- Name: api_city; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_city (
    id bigint NOT NULL,
    name character varying(50) NOT NULL,
    code integer,
    state boolean NOT NULL,
    country_id bigint NOT NULL,
    region_id bigint
);


ALTER TABLE public.api_city OWNER TO root;

--
-- TOC entry 268 (class 1259 OID 16679)
-- Name: api_city_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_city_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_city_id_seq OWNER TO root;

--
-- TOC entry 6002 (class 0 OID 0)
-- Dependencies: 268
-- Name: api_city_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_city_id_seq OWNED BY public.api_city.id;


--
-- TOC entry 269 (class 1259 OID 16680)
-- Name: api_conference_enterprise; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_conference_enterprise (
    id bigint NOT NULL,
    date date NOT NULL,
    hour time without time zone NOT NULL,
    duration interval NOT NULL,
    token character varying(10) NOT NULL,
    code character varying(10) NOT NULL,
    status integer NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    enterprise_id bigint NOT NULL
);


ALTER TABLE public.api_conference_enterprise OWNER TO root;

--
-- TOC entry 270 (class 1259 OID 16683)
-- Name: api_conference_enterprise_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_conference_enterprise_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_conference_enterprise_id_seq OWNER TO root;

--
-- TOC entry 6003 (class 0 OID 0)
-- Dependencies: 270
-- Name: api_conference_enterprise_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_conference_enterprise_id_seq OWNED BY public.api_conference_enterprise.id;


--
-- TOC entry 271 (class 1259 OID 16684)
-- Name: api_contact_comm; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_contact_comm (
    id bigint NOT NULL,
    type integer NOT NULL,
    info character varying(100) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    contact_enterprise_id bigint NOT NULL
);


ALTER TABLE public.api_contact_comm OWNER TO root;

--
-- TOC entry 272 (class 1259 OID 16687)
-- Name: api_contact_comm_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_contact_comm_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_contact_comm_id_seq OWNER TO root;

--
-- TOC entry 6004 (class 0 OID 0)
-- Dependencies: 272
-- Name: api_contact_comm_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_contact_comm_id_seq OWNED BY public.api_contact_comm.id;


--
-- TOC entry 273 (class 1259 OID 16688)
-- Name: api_contact_enterprise; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_contact_enterprise (
    id bigint NOT NULL,
    name character varying(100) NOT NULL,
    category integer NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    enterprise_id bigint NOT NULL
);


ALTER TABLE public.api_contact_enterprise OWNER TO root;

--
-- TOC entry 274 (class 1259 OID 16691)
-- Name: api_contact_enterprise_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_contact_enterprise_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_contact_enterprise_id_seq OWNER TO root;

--
-- TOC entry 6005 (class 0 OID 0)
-- Dependencies: 274
-- Name: api_contact_enterprise_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_contact_enterprise_id_seq OWNED BY public.api_contact_enterprise.id;


--
-- TOC entry 275 (class 1259 OID 16692)
-- Name: api_country; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_country (
    id bigint NOT NULL,
    name character varying(50) NOT NULL,
    code integer NOT NULL,
    state boolean NOT NULL
);


ALTER TABLE public.api_country OWNER TO root;

--
-- TOC entry 276 (class 1259 OID 16695)
-- Name: api_country_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_country_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_country_id_seq OWNER TO root;

--
-- TOC entry 6006 (class 0 OID 0)
-- Dependencies: 276
-- Name: api_country_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_country_id_seq OWNED BY public.api_country.id;


--
-- TOC entry 277 (class 1259 OID 16696)
-- Name: api_data_column; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_data_column (
    id bigint NOT NULL,
    source character varying(200) NOT NULL,
    name character varying(20) NOT NULL,
    type integer NOT NULL,
    date timestamp with time zone NOT NULL
);


ALTER TABLE public.api_data_column OWNER TO root;

--
-- TOC entry 278 (class 1259 OID 16699)
-- Name: api_data_column_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_data_column_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_data_column_id_seq OWNER TO root;

--
-- TOC entry 6007 (class 0 OID 0)
-- Dependencies: 278
-- Name: api_data_column_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_data_column_id_seq OWNED BY public.api_data_column.id;


--
-- TOC entry 279 (class 1259 OID 16700)
-- Name: api_device_enterprise; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_device_enterprise (
    id bigint NOT NULL,
    name character varying(50) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    enterprise_id bigint NOT NULL,
    type_device_id bigint NOT NULL,
    mac character varying(20) NOT NULL
);


ALTER TABLE public.api_device_enterprise OWNER TO root;

--
-- TOC entry 280 (class 1259 OID 16703)
-- Name: api_device_enterprise_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_device_enterprise_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_device_enterprise_id_seq OWNER TO root;

--
-- TOC entry 6008 (class 0 OID 0)
-- Dependencies: 280
-- Name: api_device_enterprise_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_device_enterprise_id_seq OWNED BY public.api_device_enterprise.id;


--
-- TOC entry 281 (class 1259 OID 16704)
-- Name: api_device_info_movil; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_device_info_movil (
    id bigint NOT NULL,
    product character varying(100) NOT NULL,
    model character varying(100) NOT NULL,
    brand character varying(100) NOT NULL,
    serial character varying(100) NOT NULL,
    version character varying(100) NOT NULL,
    battery integer NOT NULL,
    gps boolean NOT NULL,
    user_id bigint NOT NULL,
    version_app character varying(100) NOT NULL,
    last_update timestamp with time zone NOT NULL,
    last_conection timestamp with time zone NOT NULL,
    permission_location integer NOT NULL
);


ALTER TABLE public.api_device_info_movil OWNER TO root;

--
-- TOC entry 282 (class 1259 OID 16709)
-- Name: api_device_info_movil_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_device_info_movil_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_device_info_movil_id_seq OWNER TO root;

--
-- TOC entry 6009 (class 0 OID 0)
-- Dependencies: 282
-- Name: api_device_info_movil_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_device_info_movil_id_seq OWNED BY public.api_device_info_movil.id;


--
-- TOC entry 283 (class 1259 OID 16710)
-- Name: api_device_registry; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_device_registry (
    id bigint NOT NULL,
    value character varying(200) NOT NULL,
    date timestamp with time zone NOT NULL,
    column_id bigint NOT NULL,
    device_id bigint NOT NULL
);


ALTER TABLE public.api_device_registry OWNER TO root;

--
-- TOC entry 284 (class 1259 OID 16713)
-- Name: api_device_registry_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_device_registry_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_device_registry_id_seq OWNER TO root;

--
-- TOC entry 6010 (class 0 OID 0)
-- Dependencies: 284
-- Name: api_device_registry_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_device_registry_id_seq OWNED BY public.api_device_registry.id;


--
-- TOC entry 285 (class 1259 OID 16714)
-- Name: api_digital_field; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_digital_field (
    id bigint NOT NULL,
    page integer NOT NULL,
    "left" character varying(20) NOT NULL,
    top character varying(20) NOT NULL,
    font character varying(15) NOT NULL,
    size integer NOT NULL,
    color character varying(7) NOT NULL,
    bold boolean NOT NULL,
    italic boolean NOT NULL,
    underline boolean NOT NULL,
    width character varying(5) NOT NULL,
    height character varying(5) NOT NULL,
    option integer NOT NULL,
    option_value integer,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    form_digital_id bigint NOT NULL,
    form_field_id bigint,
    list_field integer,
    row_field integer NOT NULL,
    line_height character varying(5) NOT NULL,
    answer_value integer NOT NULL
);


ALTER TABLE public.api_digital_field OWNER TO root;

--
-- TOC entry 286 (class 1259 OID 16717)
-- Name: api_digital_field_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_digital_field_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_digital_field_id_seq OWNER TO root;

--
-- TOC entry 6011 (class 0 OID 0)
-- Dependencies: 286
-- Name: api_digital_field_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_digital_field_id_seq OWNED BY public.api_digital_field.id;


--
-- TOC entry 287 (class 1259 OID 16718)
-- Name: api_document_identification; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_document_identification (
    id bigint NOT NULL,
    data_form character varying(60000) NOT NULL,
    state boolean NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    answer_form_id bigint NOT NULL,
    form_id bigint NOT NULL,
    form_field_id bigint NOT NULL
);


ALTER TABLE public.api_document_identification OWNER TO root;

--
-- TOC entry 288 (class 1259 OID 16723)
-- Name: api_document_identification_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_document_identification_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_document_identification_id_seq OWNER TO root;

--
-- TOC entry 6012 (class 0 OID 0)
-- Dependencies: 288
-- Name: api_document_identification_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_document_identification_id_seq OWNED BY public.api_document_identification.id;


--
-- TOC entry 289 (class 1259 OID 16724)
-- Name: api_document_without_sing; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_document_without_sing (
    id bigint NOT NULL,
    pdf_path character varying(100) NOT NULL,
    date timestamp with time zone NOT NULL,
    status boolean NOT NULL,
    answer_form_id bigint NOT NULL
);


ALTER TABLE public.api_document_without_sing OWNER TO root;

--
-- TOC entry 290 (class 1259 OID 16727)
-- Name: api_document_without_sing_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_document_without_sing_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_document_without_sing_id_seq OWNER TO root;

--
-- TOC entry 6013 (class 0 OID 0)
-- Dependencies: 290
-- Name: api_document_without_sing_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_document_without_sing_id_seq OWNED BY public.api_document_without_sing.id;


--
-- TOC entry 291 (class 1259 OID 16728)
-- Name: api_element_type_config; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_element_type_config (
    id bigint NOT NULL,
    name character varying(50) NOT NULL,
    description character varying(100) NOT NULL,
    state boolean NOT NULL
);


ALTER TABLE public.api_element_type_config OWNER TO root;

--
-- TOC entry 292 (class 1259 OID 16731)
-- Name: api_element_type_config_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_element_type_config_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_element_type_config_id_seq OWNER TO root;

--
-- TOC entry 6014 (class 0 OID 0)
-- Dependencies: 292
-- Name: api_element_type_config_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_element_type_config_id_seq OWNED BY public.api_element_type_config.id;


--
-- TOC entry 293 (class 1259 OID 16732)
-- Name: api_enterprise; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_enterprise (
    id bigint NOT NULL,
    logo character varying(100),
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    theme_id bigint NOT NULL,
    camara_comercio character varying(100),
    certificado_digital character varying(100),
    confidencialidad character varying(100),
    name character varying(40) NOT NULL,
    nit character varying(20) NOT NULL,
    rut character varying(100),
    tratamiento_datos character varying(100),
    website character varying(50) NOT NULL,
    acronym character varying(20),
    login_page_state boolean,
    max_users integer NOT NULL,
    serial character varying(4),
    api_key character varying(60),
    public_color character varying(60),
    "public_color_Text" character varying(60),
    visit_form integer,
    token_link character varying(100) NOT NULL,
    public_color_text_title character varying(60),
    public_color_header_title character varying(60),
    public_color_footer character varying(60),
    public_color_footer_title character varying(60),
    answer_to character varying(80) NOT NULL,
    email_title character varying(80) NOT NULL,
    main_title character varying(80) NOT NULL,
    logo_login character varying(100),
    footer_view boolean NOT NULL,
    public_color_button character varying(60),
    public_color_button_text character varying(60),
    public_color_text_description character varying(60),
    public_color_text_footer character varying(60),
    logo_wh character varying(100)
);


ALTER TABLE public.api_enterprise OWNER TO root;

--
-- TOC entry 294 (class 1259 OID 16737)
-- Name: api_enterprise_alert; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_enterprise_alert (
    id bigint NOT NULL,
    token character varying(20) NOT NULL,
    code character varying(20) NOT NULL,
    type integer NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    enterprise_id bigint NOT NULL
);


ALTER TABLE public.api_enterprise_alert OWNER TO root;

--
-- TOC entry 295 (class 1259 OID 16740)
-- Name: api_enterprise_alert_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_enterprise_alert_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_enterprise_alert_id_seq OWNER TO root;

--
-- TOC entry 6015 (class 0 OID 0)
-- Dependencies: 295
-- Name: api_enterprise_alert_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_enterprise_alert_id_seq OWNED BY public.api_enterprise_alert.id;


--
-- TOC entry 296 (class 1259 OID 16741)
-- Name: api_enterprise_email_conf; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_enterprise_email_conf (
    id bigint NOT NULL,
    host text NOT NULL,
    port integer NOT NULL,
    username character varying(100) NOT NULL,
    password character varying(100) NOT NULL,
    use_tls boolean NOT NULL,
    state boolean NOT NULL,
    enterprise_id bigint NOT NULL,
    authenticate_domain boolean NOT NULL,
    brand_link boolean NOT NULL,
    create_date timestamp with time zone NOT NULL,
    dns character varying(100),
    domain character varying(100),
    email_config character varying(100),
    verify_sender boolean NOT NULL,
    sender character varying(300) NOT NULL
);


ALTER TABLE public.api_enterprise_email_conf OWNER TO root;

--
-- TOC entry 297 (class 1259 OID 16746)
-- Name: api_enterprise_email_conf_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_enterprise_email_conf_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_enterprise_email_conf_id_seq OWNER TO root;

--
-- TOC entry 6016 (class 0 OID 0)
-- Dependencies: 297
-- Name: api_enterprise_email_conf_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_enterprise_email_conf_id_seq OWNED BY public.api_enterprise_email_conf.id;


--
-- TOC entry 298 (class 1259 OID 16747)
-- Name: api_enterprise_event; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_enterprise_event (
    id bigint NOT NULL,
    name character varying(50) NOT NULL,
    icon integer NOT NULL,
    color character varying(10) NOT NULL,
    priority integer NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    enterprise_id bigint NOT NULL
);


ALTER TABLE public.api_enterprise_event OWNER TO root;

--
-- TOC entry 299 (class 1259 OID 16750)
-- Name: api_enterprise_event_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_enterprise_event_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_enterprise_event_id_seq OWNER TO root;

--
-- TOC entry 6017 (class 0 OID 0)
-- Dependencies: 299
-- Name: api_enterprise_event_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_enterprise_event_id_seq OWNED BY public.api_enterprise_event.id;


--
-- TOC entry 300 (class 1259 OID 16751)
-- Name: api_enterprise_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_enterprise_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_enterprise_id_seq OWNER TO root;

--
-- TOC entry 6018 (class 0 OID 0)
-- Dependencies: 300
-- Name: api_enterprise_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_enterprise_id_seq OWNED BY public.api_enterprise.id;


--
-- TOC entry 301 (class 1259 OID 16752)
-- Name: api_enterprise_plans; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_enterprise_plans (
    id bigint NOT NULL,
    initial_date timestamp with time zone NOT NULL,
    finish_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    enterprise_id bigint NOT NULL
);


ALTER TABLE public.api_enterprise_plans OWNER TO root;

--
-- TOC entry 302 (class 1259 OID 16755)
-- Name: api_enterprise_plans_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_enterprise_plans_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_enterprise_plans_id_seq OWNER TO root;

--
-- TOC entry 6019 (class 0 OID 0)
-- Dependencies: 302
-- Name: api_enterprise_plans_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_enterprise_plans_id_seq OWNED BY public.api_enterprise_plans.id;


--
-- TOC entry 303 (class 1259 OID 16756)
-- Name: api_enterprise_process_state; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_enterprise_process_state (
    id bigint NOT NULL,
    name character varying(50) NOT NULL,
    description character varying(200) NOT NULL,
    "order" integer NOT NULL,
    custom boolean NOT NULL,
    cancel boolean NOT NULL,
    state boolean NOT NULL,
    enterprise_id bigint NOT NULL,
    process_id bigint NOT NULL
);


ALTER TABLE public.api_enterprise_process_state OWNER TO root;

--
-- TOC entry 304 (class 1259 OID 16759)
-- Name: api_enterprise_process_state_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_enterprise_process_state_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_enterprise_process_state_id_seq OWNER TO root;

--
-- TOC entry 6020 (class 0 OID 0)
-- Dependencies: 304
-- Name: api_enterprise_process_state_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_enterprise_process_state_id_seq OWNED BY public.api_enterprise_process_state.id;


--
-- TOC entry 305 (class 1259 OID 16760)
-- Name: api_enterprise_processs; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_enterprise_processs (
    id bigint NOT NULL,
    name character varying(128) NOT NULL,
    description character varying(256) NOT NULL,
    state boolean NOT NULL,
    enterprise_id bigint NOT NULL
);


ALTER TABLE public.api_enterprise_processs OWNER TO root;

--
-- TOC entry 306 (class 1259 OID 16763)
-- Name: api_enterprise_processs_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_enterprise_processs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_enterprise_processs_id_seq OWNER TO root;

--
-- TOC entry 6021 (class 0 OID 0)
-- Dependencies: 306
-- Name: api_enterprise_processs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_enterprise_processs_id_seq OWNED BY public.api_enterprise_processs.id;


--
-- TOC entry 307 (class 1259 OID 16764)
-- Name: api_enterprise_service; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_enterprise_service (
    id bigint NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    enterprise_id bigint NOT NULL,
    route_file_id bigint,
    created_by_id bigint NOT NULL
);


ALTER TABLE public.api_enterprise_service OWNER TO root;

--
-- TOC entry 308 (class 1259 OID 16767)
-- Name: api_enterprise_service_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_enterprise_service_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_enterprise_service_id_seq OWNER TO root;

--
-- TOC entry 6022 (class 0 OID 0)
-- Dependencies: 308
-- Name: api_enterprise_service_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_enterprise_service_id_seq OWNED BY public.api_enterprise_service.id;


--
-- TOC entry 309 (class 1259 OID 16768)
-- Name: api_env_digital_element; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_env_digital_element (
    id bigint NOT NULL,
    label character varying(5000),
    url_src character varying(5000),
    page integer NOT NULL,
    "left" character varying(20) NOT NULL,
    top character varying(20) NOT NULL,
    font character varying(15) NOT NULL,
    size integer NOT NULL,
    color character varying(7) NOT NULL,
    justify character varying(15) NOT NULL,
    bold boolean NOT NULL,
    italic boolean NOT NULL,
    underline boolean NOT NULL,
    width character varying(5) NOT NULL,
    height character varying(5) NOT NULL,
    line_height character varying(5) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    element_type_config_id bigint NOT NULL,
    envelope_version_form_id bigint NOT NULL
);


ALTER TABLE public.api_env_digital_element OWNER TO root;

--
-- TOC entry 310 (class 1259 OID 16773)
-- Name: api_env_digital_element_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_env_digital_element_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_env_digital_element_id_seq OWNER TO root;

--
-- TOC entry 6023 (class 0 OID 0)
-- Dependencies: 310
-- Name: api_env_digital_element_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_env_digital_element_id_seq OWNED BY public.api_env_digital_element.id;


--
-- TOC entry 311 (class 1259 OID 16774)
-- Name: api_env_digital_field; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_env_digital_field (
    id bigint NOT NULL,
    page integer NOT NULL,
    "left" character varying(20) NOT NULL,
    top character varying(20) NOT NULL,
    font character varying(15) NOT NULL,
    size integer NOT NULL,
    color character varying(7) NOT NULL,
    bold boolean NOT NULL,
    italic boolean NOT NULL,
    underline boolean NOT NULL,
    width character varying(5) NOT NULL,
    height character varying(5) NOT NULL,
    line_height character varying(5) NOT NULL,
    option integer NOT NULL,
    option_value integer,
    row_field integer NOT NULL,
    list_field integer,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    env_form_field_id bigint NOT NULL,
    envelope_version_form_id integer,
    assign_name_pdf boolean NOT NULL
);


ALTER TABLE public.api_env_digital_field OWNER TO root;

--
-- TOC entry 312 (class 1259 OID 16777)
-- Name: api_env_digital_field_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_env_digital_field_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_env_digital_field_id_seq OWNER TO root;

--
-- TOC entry 6024 (class 0 OID 0)
-- Dependencies: 312
-- Name: api_env_digital_field_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_env_digital_field_id_seq OWNED BY public.api_env_digital_field.id;


--
-- TOC entry 313 (class 1259 OID 16778)
-- Name: api_env_field_condition; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_env_field_condition (
    id bigint NOT NULL,
    type integer NOT NULL,
    extra character varying(20) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    field_father_id bigint NOT NULL,
    field_son_id bigint NOT NULL
);


ALTER TABLE public.api_env_field_condition OWNER TO root;

--
-- TOC entry 314 (class 1259 OID 16781)
-- Name: api_env_field_condition_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_env_field_condition_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_env_field_condition_id_seq OWNER TO root;

--
-- TOC entry 6025 (class 0 OID 0)
-- Dependencies: 314
-- Name: api_env_field_condition_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_env_field_condition_id_seq OWNED BY public.api_env_field_condition.id;


--
-- TOC entry 315 (class 1259 OID 16782)
-- Name: api_env_form_field; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_env_form_field (
    id bigint NOT NULL,
    "position" integer NOT NULL,
    name character varying(50) NOT NULL,
    help character varying(5000),
    obligatory boolean NOT NULL,
    "row" integer NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    envelope_version_form_id bigint NOT NULL,
    field_type_id bigint NOT NULL
);


ALTER TABLE public.api_env_form_field OWNER TO root;

--
-- TOC entry 316 (class 1259 OID 16787)
-- Name: api_env_form_field_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_env_form_field_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_env_form_field_id_seq OWNER TO root;

--
-- TOC entry 6026 (class 0 OID 0)
-- Dependencies: 316
-- Name: api_env_form_field_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_env_form_field_id_seq OWNED BY public.api_env_form_field.id;


--
-- TOC entry 317 (class 1259 OID 16788)
-- Name: api_env_form_field_parameter; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_env_form_field_parameter (
    id bigint NOT NULL,
    value character varying(1000) NOT NULL,
    state boolean NOT NULL,
    env_form_field_id bigint NOT NULL,
    parameter_validate_id bigint NOT NULL
);


ALTER TABLE public.api_env_form_field_parameter OWNER TO root;

--
-- TOC entry 318 (class 1259 OID 16793)
-- Name: api_env_form_field_parameter_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_env_form_field_parameter_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_env_form_field_parameter_id_seq OWNER TO root;

--
-- TOC entry 6027 (class 0 OID 0)
-- Dependencies: 318
-- Name: api_env_form_field_parameter_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_env_form_field_parameter_id_seq OWNED BY public.api_env_form_field_parameter.id;


--
-- TOC entry 319 (class 1259 OID 16794)
-- Name: api_env_list_field; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_env_list_field (
    id bigint NOT NULL,
    name character varying(50) NOT NULL,
    "position" integer NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    env_form_field_id bigint NOT NULL,
    field_type_id bigint NOT NULL
);


ALTER TABLE public.api_env_list_field OWNER TO root;

--
-- TOC entry 320 (class 1259 OID 16797)
-- Name: api_env_list_field_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_env_list_field_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_env_list_field_id_seq OWNER TO root;

--
-- TOC entry 6028 (class 0 OID 0)
-- Dependencies: 320
-- Name: api_env_list_field_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_env_list_field_id_seq OWNED BY public.api_env_list_field.id;


--
-- TOC entry 321 (class 1259 OID 16798)
-- Name: api_env_option_field; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_env_option_field (
    id bigint NOT NULL,
    "position" integer NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    env_form_field_id bigint NOT NULL,
    option_id bigint NOT NULL
);


ALTER TABLE public.api_env_option_field OWNER TO root;

--
-- TOC entry 322 (class 1259 OID 16801)
-- Name: api_env_option_field_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_env_option_field_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_env_option_field_id_seq OWNER TO root;

--
-- TOC entry 6029 (class 0 OID 0)
-- Dependencies: 322
-- Name: api_env_option_field_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_env_option_field_id_seq OWNED BY public.api_env_option_field.id;


--
-- TOC entry 323 (class 1259 OID 16802)
-- Name: api_env_option_list_field; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_env_option_list_field (
    id bigint NOT NULL,
    "position" integer NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    env_list_field_id bigint NOT NULL,
    option_id bigint NOT NULL
);


ALTER TABLE public.api_env_option_list_field OWNER TO root;

--
-- TOC entry 324 (class 1259 OID 16805)
-- Name: api_env_option_list_field_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_env_option_list_field_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_env_option_list_field_id_seq OWNER TO root;

--
-- TOC entry 6030 (class 0 OID 0)
-- Dependencies: 324
-- Name: api_env_option_list_field_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_env_option_list_field_id_seq OWNED BY public.api_env_option_list_field.id;


--
-- TOC entry 325 (class 1259 OID 16806)
-- Name: api_env_profile_document; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_env_profile_document (
    id bigint NOT NULL,
    name character varying(200) NOT NULL,
    identification bigint NOT NULL,
    email character varying(50) NOT NULL,
    phone bigint NOT NULL,
    lookout_count integer NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    type_user integer NOT NULL,
    "user" integer,
    token_autorization integer NOT NULL,
    restrictive_lists text NOT NULL,
    token_url text NOT NULL,
    hash_info text NOT NULL,
    qr_file character varying(200) NOT NULL,
    answer_id bigint,
    enterprise_id bigint NOT NULL,
    type_identification_id bigint NOT NULL
);


ALTER TABLE public.api_env_profile_document OWNER TO root;

--
-- TOC entry 326 (class 1259 OID 16811)
-- Name: api_env_profile_document_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_env_profile_document_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_env_profile_document_id_seq OWNER TO root;

--
-- TOC entry 6031 (class 0 OID 0)
-- Dependencies: 326
-- Name: api_env_profile_document_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_env_profile_document_id_seq OWNED BY public.api_env_profile_document.id;


--
-- TOC entry 327 (class 1259 OID 16812)
-- Name: api_env_sign_otp_document; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_env_sign_otp_document (
    id bigint NOT NULL,
    email character varying(100) NOT NULL,
    token_url text NOT NULL,
    hash_info text NOT NULL,
    qr_file character varying(200),
    token_registry text NOT NULL,
    date timestamp with time zone,
    answer_id bigint
);


ALTER TABLE public.api_env_sign_otp_document OWNER TO root;

--
-- TOC entry 328 (class 1259 OID 16817)
-- Name: api_env_sign_otp_document_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_env_sign_otp_document_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_env_sign_otp_document_id_seq OWNER TO root;

--
-- TOC entry 6032 (class 0 OID 0)
-- Dependencies: 328
-- Name: api_env_sign_otp_document_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_env_sign_otp_document_id_seq OWNED BY public.api_env_sign_otp_document.id;


--
-- TOC entry 329 (class 1259 OID 16818)
-- Name: api_env_sign_profile_document; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_env_sign_profile_document (
    id bigint NOT NULL,
    token_url text NOT NULL,
    hash_info text NOT NULL,
    qr_file character varying(200),
    restrictive_lists text NOT NULL,
    token_registry text NOT NULL,
    date timestamp with time zone,
    answer_id bigint,
    profile_id bigint NOT NULL
);


ALTER TABLE public.api_env_sign_profile_document OWNER TO root;

--
-- TOC entry 330 (class 1259 OID 16823)
-- Name: api_env_sign_profile_document_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_env_sign_profile_document_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_env_sign_profile_document_id_seq OWNER TO root;

--
-- TOC entry 6033 (class 0 OID 0)
-- Dependencies: 330
-- Name: api_env_sign_profile_document_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_env_sign_profile_document_id_seq OWNED BY public.api_env_sign_profile_document.id;


--
-- TOC entry 331 (class 1259 OID 16824)
-- Name: api_env_signed_document; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_env_signed_document (
    id bigint NOT NULL,
    pdf_path character varying(100) NOT NULL,
    date timestamp with time zone NOT NULL,
    status boolean NOT NULL,
    answer_envelope_id bigint NOT NULL,
    created_by_id bigint,
    envelope_version_form_id bigint NOT NULL
);


ALTER TABLE public.api_env_signed_document OWNER TO root;

--
-- TOC entry 332 (class 1259 OID 16827)
-- Name: api_env_signed_document_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_env_signed_document_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_env_signed_document_id_seq OWNER TO root;

--
-- TOC entry 6034 (class 0 OID 0)
-- Dependencies: 332
-- Name: api_env_signed_document_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_env_signed_document_id_seq OWNED BY public.api_env_signed_document.id;


--
-- TOC entry 333 (class 1259 OID 16828)
-- Name: api_env_traceability_user; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_env_traceability_user (
    id bigint NOT NULL,
    type_user integer NOT NULL,
    "user" integer,
    action integer NOT NULL,
    element integer,
    description text NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    extra text,
    envelope_version_id bigint NOT NULL
);


ALTER TABLE public.api_env_traceability_user OWNER TO root;

--
-- TOC entry 334 (class 1259 OID 16833)
-- Name: api_env_traceability_user_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_env_traceability_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_env_traceability_user_id_seq OWNER TO root;

--
-- TOC entry 6035 (class 0 OID 0)
-- Dependencies: 334
-- Name: api_env_traceability_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_env_traceability_user_id_seq OWNED BY public.api_env_traceability_user.id;


--
-- TOC entry 335 (class 1259 OID 16834)
-- Name: api_envelope_enterprise; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_envelope_enterprise (
    id bigint NOT NULL,
    version integer NOT NULL,
    name character varying(100) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    pin character varying(10) NOT NULL,
    user_id bigint,
    view_option integer NOT NULL
);


ALTER TABLE public.api_envelope_enterprise OWNER TO root;

--
-- TOC entry 336 (class 1259 OID 16837)
-- Name: api_envelope_enterprise_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_envelope_enterprise_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_envelope_enterprise_id_seq OWNER TO root;

--
-- TOC entry 6036 (class 0 OID 0)
-- Dependencies: 336
-- Name: api_envelope_enterprise_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_envelope_enterprise_id_seq OWNED BY public.api_envelope_enterprise.id;


--
-- TOC entry 337 (class 1259 OID 16838)
-- Name: api_envelope_user; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_envelope_user (
    id bigint NOT NULL,
    "position" integer NOT NULL,
    color character varying(7) NOT NULL,
    state boolean NOT NULL,
    envelope_version_id bigint NOT NULL
);


ALTER TABLE public.api_envelope_user OWNER TO root;

--
-- TOC entry 338 (class 1259 OID 16841)
-- Name: api_envelope_user_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_envelope_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_envelope_user_id_seq OWNER TO root;

--
-- TOC entry 6037 (class 0 OID 0)
-- Dependencies: 338
-- Name: api_envelope_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_envelope_user_id_seq OWNED BY public.api_envelope_user.id;


--
-- TOC entry 339 (class 1259 OID 16842)
-- Name: api_envelope_user_verified; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_envelope_user_verified (
    id bigint NOT NULL,
    type_check integer NOT NULL,
    send_time timestamp with time zone,
    state boolean NOT NULL,
    answer_envelope_user_id bigint
);


ALTER TABLE public.api_envelope_user_verified OWNER TO root;

--
-- TOC entry 340 (class 1259 OID 16845)
-- Name: api_envelope_user_verified_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_envelope_user_verified_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_envelope_user_verified_id_seq OWNER TO root;

--
-- TOC entry 6038 (class 0 OID 0)
-- Dependencies: 340
-- Name: api_envelope_user_verified_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_envelope_user_verified_id_seq OWNED BY public.api_envelope_user_verified.id;


--
-- TOC entry 341 (class 1259 OID 16846)
-- Name: api_envelope_version; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_envelope_version (
    id bigint NOT NULL,
    version integer NOT NULL,
    flow_type integer NOT NULL,
    order_important boolean NOT NULL,
    autosave boolean NOT NULL,
    message_type integer NOT NULL,
    subject character varying(100),
    content text,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    status integer NOT NULL,
    state boolean NOT NULL,
    envelope_enterprise_id bigint NOT NULL,
    sms boolean NOT NULL,
    ws boolean NOT NULL,
    checker boolean NOT NULL,
    limit_alert boolean NOT NULL,
    limit_date timestamp with time zone,
    limit_time integer NOT NULL,
    respect_participant boolean NOT NULL,
    alert_send boolean NOT NULL
);


ALTER TABLE public.api_envelope_version OWNER TO root;

--
-- TOC entry 342 (class 1259 OID 16851)
-- Name: api_envelope_version_form; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_envelope_version_form (
    id bigint NOT NULL,
    name character varying(100) NOT NULL,
    template character varying(100),
    "position" integer NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    envelope_version_id bigint NOT NULL
);


ALTER TABLE public.api_envelope_version_form OWNER TO root;

--
-- TOC entry 343 (class 1259 OID 16854)
-- Name: api_envelope_version_form_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_envelope_version_form_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_envelope_version_form_id_seq OWNER TO root;

--
-- TOC entry 6039 (class 0 OID 0)
-- Dependencies: 343
-- Name: api_envelope_version_form_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_envelope_version_form_id_seq OWNED BY public.api_envelope_version_form.id;


--
-- TOC entry 344 (class 1259 OID 16855)
-- Name: api_envelope_version_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_envelope_version_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_envelope_version_id_seq OWNER TO root;

--
-- TOC entry 6040 (class 0 OID 0)
-- Dependencies: 344
-- Name: api_envelope_version_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_envelope_version_id_seq OWNED BY public.api_envelope_version.id;


--
-- TOC entry 345 (class 1259 OID 16856)
-- Name: api_external_user; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_external_user (
    id bigint NOT NULL,
    name character varying(100) NOT NULL,
    email character varying(50) NOT NULL,
    phone character varying(100) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    enterprise_id bigint NOT NULL,
    phone_ind character varying(10) NOT NULL,
    state boolean NOT NULL
);


ALTER TABLE public.api_external_user OWNER TO root;

--
-- TOC entry 346 (class 1259 OID 16859)
-- Name: api_external_user_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_external_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_external_user_id_seq OWNER TO root;

--
-- TOC entry 6041 (class 0 OID 0)
-- Dependencies: 346
-- Name: api_external_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_external_user_id_seq OWNED BY public.api_external_user.id;


--
-- TOC entry 347 (class 1259 OID 16860)
-- Name: api_field_condition; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_field_condition (
    id bigint NOT NULL,
    type integer NOT NULL,
    extra character varying(60) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    field_father_id bigint NOT NULL,
    field_son_id bigint NOT NULL
);


ALTER TABLE public.api_field_condition OWNER TO root;

--
-- TOC entry 348 (class 1259 OID 16863)
-- Name: api_field_condition_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_field_condition_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_field_condition_id_seq OWNER TO root;

--
-- TOC entry 6042 (class 0 OID 0)
-- Dependencies: 348
-- Name: api_field_condition_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_field_condition_id_seq OWNED BY public.api_field_condition.id;


--
-- TOC entry 349 (class 1259 OID 16864)
-- Name: api_field_type; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_field_type (
    id bigint NOT NULL,
    name character varying(30) NOT NULL,
    description character varying(50) NOT NULL,
    state boolean NOT NULL
);


ALTER TABLE public.api_field_type OWNER TO root;

--
-- TOC entry 350 (class 1259 OID 16867)
-- Name: api_field_type_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_field_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_field_type_id_seq OWNER TO root;

--
-- TOC entry 6043 (class 0 OID 0)
-- Dependencies: 350
-- Name: api_field_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_field_type_id_seq OWNED BY public.api_field_type.id;


--
-- TOC entry 351 (class 1259 OID 16868)
-- Name: api_field_user; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_field_user (
    id bigint NOT NULL,
    env_form_field_id bigint NOT NULL,
    envelope_user_id bigint NOT NULL,
    share integer NOT NULL
);


ALTER TABLE public.api_field_user OWNER TO root;

--
-- TOC entry 352 (class 1259 OID 16871)
-- Name: api_field_user_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_field_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_field_user_id_seq OWNER TO root;

--
-- TOC entry 6044 (class 0 OID 0)
-- Dependencies: 352
-- Name: api_field_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_field_user_id_seq OWNED BY public.api_field_user.id;


--
-- TOC entry 353 (class 1259 OID 16872)
-- Name: api_field_verified; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_field_verified (
    id bigint NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    response text NOT NULL,
    answer_verified_id bigint NOT NULL,
    envelope_user_verified_id bigint NOT NULL
);


ALTER TABLE public.api_field_verified OWNER TO root;

--
-- TOC entry 354 (class 1259 OID 16877)
-- Name: api_field_verified_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_field_verified_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_field_verified_id_seq OWNER TO root;

--
-- TOC entry 6045 (class 0 OID 0)
-- Dependencies: 354
-- Name: api_field_verified_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_field_verified_id_seq OWNED BY public.api_field_verified.id;


--
-- TOC entry 355 (class 1259 OID 16878)
-- Name: api_follow_user; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_follow_user (
    id bigint NOT NULL,
    latitude character varying(40) NOT NULL,
    longitude character varying(40) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    user_id bigint NOT NULL
);


ALTER TABLE public.api_follow_user OWNER TO root;

--
-- TOC entry 356 (class 1259 OID 16881)
-- Name: api_follow_user_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_follow_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_follow_user_id_seq OWNER TO root;

--
-- TOC entry 6046 (class 0 OID 0)
-- Dependencies: 356
-- Name: api_follow_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_follow_user_id_seq OWNED BY public.api_follow_user.id;


--
-- TOC entry 357 (class 1259 OID 16882)
-- Name: api_follow_user_offline; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_follow_user_offline (
    id bigint NOT NULL,
    latitude character varying(40) NOT NULL,
    longitude character varying(40) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    user_id bigint NOT NULL
);


ALTER TABLE public.api_follow_user_offline OWNER TO root;

--
-- TOC entry 358 (class 1259 OID 16885)
-- Name: api_follow_user_offline_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_follow_user_offline_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_follow_user_offline_id_seq OWNER TO root;

--
-- TOC entry 6047 (class 0 OID 0)
-- Dependencies: 358
-- Name: api_follow_user_offline_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_follow_user_offline_id_seq OWNED BY public.api_follow_user_offline.id;


--
-- TOC entry 359 (class 1259 OID 16886)
-- Name: api_form_answer_task; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_form_answer_task (
    id bigint NOT NULL,
    description character varying(200) NOT NULL,
    "Answer_Form_id" bigint NOT NULL,
    subproject_id bigint NOT NULL,
    task_id bigint
);


ALTER TABLE public.api_form_answer_task OWNER TO root;

--
-- TOC entry 360 (class 1259 OID 16889)
-- Name: api_form_answer_task_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_form_answer_task_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_form_answer_task_id_seq OWNER TO root;

--
-- TOC entry 6048 (class 0 OID 0)
-- Dependencies: 360
-- Name: api_form_answer_task_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_form_answer_task_id_seq OWNED BY public.api_form_answer_task.id;


--
-- TOC entry 361 (class 1259 OID 16890)
-- Name: api_form_consecutive; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_form_consecutive (
    id bigint NOT NULL,
    "position" integer NOT NULL,
    state boolean NOT NULL,
    form_id bigint NOT NULL,
    form_enterprise_id bigint NOT NULL,
    version integer NOT NULL
);


ALTER TABLE public.api_form_consecutive OWNER TO root;

--
-- TOC entry 362 (class 1259 OID 16893)
-- Name: api_form_consecutive_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_form_consecutive_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_form_consecutive_id_seq OWNER TO root;

--
-- TOC entry 6049 (class 0 OID 0)
-- Dependencies: 362
-- Name: api_form_consecutive_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_form_consecutive_id_seq OWNED BY public.api_form_consecutive.id;


--
-- TOC entry 363 (class 1259 OID 16894)
-- Name: api_form_data_additional; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_form_data_additional (
    id bigint NOT NULL,
    template character varying(100),
    json_data text NOT NULL,
    json_head text NOT NULL,
    state boolean NOT NULL,
    form_enterprise_id bigint NOT NULL
);


ALTER TABLE public.api_form_data_additional OWNER TO root;

--
-- TOC entry 364 (class 1259 OID 16899)
-- Name: api_form_data_additional_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_form_data_additional_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_form_data_additional_id_seq OWNER TO root;

--
-- TOC entry 6050 (class 0 OID 0)
-- Dependencies: 364
-- Name: api_form_data_additional_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_form_data_additional_id_seq OWNED BY public.api_form_data_additional.id;


--
-- TOC entry 365 (class 1259 OID 16900)
-- Name: api_form_digital; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_form_digital (
    id bigint NOT NULL,
    template character varying(100),
    status integer NOT NULL,
    form_enterprise_id bigint NOT NULL
);


ALTER TABLE public.api_form_digital OWNER TO root;

--
-- TOC entry 366 (class 1259 OID 16903)
-- Name: api_form_digital_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_form_digital_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_form_digital_id_seq OWNER TO root;

--
-- TOC entry 6051 (class 0 OID 0)
-- Dependencies: 366
-- Name: api_form_digital_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_form_digital_id_seq OWNED BY public.api_form_digital.id;


--
-- TOC entry 367 (class 1259 OID 16904)
-- Name: api_form_enterprise; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_form_enterprise (
    id bigint NOT NULL,
    name character varying(100) NOT NULL,
    description character varying(1000) NOT NULL,
    visible boolean NOT NULL,
    editable boolean NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    enterprise_id bigint NOT NULL,
    consecutive boolean NOT NULL,
    digital boolean NOT NULL,
    color character varying(10) NOT NULL,
    theme integer NOT NULL,
    logo_path character varying(100),
    pin character varying(10) NOT NULL,
    version integer NOT NULL
);


ALTER TABLE public.api_form_enterprise OWNER TO root;

--
-- TOC entry 368 (class 1259 OID 16909)
-- Name: api_form_enterprise_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_form_enterprise_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_form_enterprise_id_seq OWNER TO root;

--
-- TOC entry 6052 (class 0 OID 0)
-- Dependencies: 368
-- Name: api_form_enterprise_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_form_enterprise_id_seq OWNED BY public.api_form_enterprise.id;


--
-- TOC entry 369 (class 1259 OID 16910)
-- Name: api_form_field; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_form_field (
    id bigint NOT NULL,
    "position" integer NOT NULL,
    name character varying(100) NOT NULL,
    help character varying(5000),
    obligatory boolean NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    field_type_id bigint NOT NULL,
    form_enterprise_id bigint NOT NULL,
    "row" integer NOT NULL,
    obligatory_visit boolean NOT NULL
);


ALTER TABLE public.api_form_field OWNER TO root;

--
-- TOC entry 370 (class 1259 OID 16915)
-- Name: api_form_field_consecutive; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_form_field_consecutive (
    id bigint NOT NULL,
    state boolean NOT NULL,
    form_enterprise_id bigint NOT NULL,
    form_field_get_id bigint NOT NULL,
    form_field_set_id bigint NOT NULL
);


ALTER TABLE public.api_form_field_consecutive OWNER TO root;

--
-- TOC entry 371 (class 1259 OID 16918)
-- Name: api_form_field_consecutive_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_form_field_consecutive_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_form_field_consecutive_id_seq OWNER TO root;

--
-- TOC entry 6053 (class 0 OID 0)
-- Dependencies: 371
-- Name: api_form_field_consecutive_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_form_field_consecutive_id_seq OWNED BY public.api_form_field_consecutive.id;


--
-- TOC entry 372 (class 1259 OID 16919)
-- Name: api_form_field_data; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_form_field_data (
    id bigint NOT NULL,
    template character varying(100),
    json_data text NOT NULL,
    json_head text NOT NULL,
    state boolean NOT NULL,
    form_field_id bigint NOT NULL
);


ALTER TABLE public.api_form_field_data OWNER TO root;

--
-- TOC entry 373 (class 1259 OID 16924)
-- Name: api_form_field_data_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_form_field_data_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_form_field_data_id_seq OWNER TO root;

--
-- TOC entry 6054 (class 0 OID 0)
-- Dependencies: 373
-- Name: api_form_field_data_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_form_field_data_id_seq OWNED BY public.api_form_field_data.id;


--
-- TOC entry 374 (class 1259 OID 16925)
-- Name: api_form_field_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_form_field_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_form_field_id_seq OWNER TO root;

--
-- TOC entry 6055 (class 0 OID 0)
-- Dependencies: 374
-- Name: api_form_field_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_form_field_id_seq OWNED BY public.api_form_field.id;


--
-- TOC entry 375 (class 1259 OID 16926)
-- Name: api_form_field_parameter; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_form_field_parameter (
    id bigint NOT NULL,
    value character varying(1000) NOT NULL,
    state boolean NOT NULL,
    form_field_id bigint NOT NULL,
    parameter_validate_id bigint NOT NULL
);


ALTER TABLE public.api_form_field_parameter OWNER TO root;

--
-- TOC entry 376 (class 1259 OID 16931)
-- Name: api_form_field_parameter_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_form_field_parameter_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_form_field_parameter_id_seq OWNER TO root;

--
-- TOC entry 6056 (class 0 OID 0)
-- Dependencies: 376
-- Name: api_form_field_parameter_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_form_field_parameter_id_seq OWNED BY public.api_form_field_parameter.id;


--
-- TOC entry 377 (class 1259 OID 16932)
-- Name: api_form_link; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_form_link (
    id bigint NOT NULL,
    token_link character varying(100) NOT NULL,
    max_date date,
    date_state boolean NOT NULL,
    max_send integer NOT NULL,
    send_state boolean NOT NULL,
    state boolean NOT NULL,
    form_enterprise_id bigint NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    qr_path character varying(100),
    access integer NOT NULL,
    shared_media character varying(200),
    shared_to character varying(60),
    process_state_id bigint NOT NULL,
    general_shared boolean NOT NULL
);


ALTER TABLE public.api_form_link OWNER TO root;

--
-- TOC entry 378 (class 1259 OID 16935)
-- Name: api_form_link_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_form_link_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_form_link_id_seq OWNER TO root;

--
-- TOC entry 6057 (class 0 OID 0)
-- Dependencies: 378
-- Name: api_form_link_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_form_link_id_seq OWNED BY public.api_form_link.id;


--
-- TOC entry 379 (class 1259 OID 16936)
-- Name: api_form_temporal_digital; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_form_temporal_digital (
    id bigint NOT NULL,
    temporal character varying(7000000) NOT NULL,
    id_form character varying(40) NOT NULL,
    token character varying(70) NOT NULL,
    user_id bigint NOT NULL
);


ALTER TABLE public.api_form_temporal_digital OWNER TO root;

--
-- TOC entry 380 (class 1259 OID 16941)
-- Name: api_form_temporal_digital_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_form_temporal_digital_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_form_temporal_digital_id_seq OWNER TO root;

--
-- TOC entry 6058 (class 0 OID 0)
-- Dependencies: 380
-- Name: api_form_temporal_digital_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_form_temporal_digital_id_seq OWNED BY public.api_form_temporal_digital.id;


--
-- TOC entry 381 (class 1259 OID 16942)
-- Name: api_form_version; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_form_version (
    id bigint NOT NULL,
    version integer NOT NULL,
    json_data text NOT NULL,
    form_enterprise_id bigint NOT NULL
);


ALTER TABLE public.api_form_version OWNER TO root;

--
-- TOC entry 382 (class 1259 OID 16947)
-- Name: api_form_version_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_form_version_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_form_version_id_seq OWNER TO root;

--
-- TOC entry 6059 (class 0 OID 0)
-- Dependencies: 382
-- Name: api_form_version_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_form_version_id_seq OWNED BY public.api_form_version.id;


--
-- TOC entry 383 (class 1259 OID 16948)
-- Name: api_geo_portal; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_geo_portal (
    id bigint NOT NULL,
    name character varying(50) NOT NULL,
    description character varying(300) NOT NULL,
    json_path character varying(300),
    status integer NOT NULL,
    created_by_id bigint NOT NULL,
    massive_file_id bigint NOT NULL,
    state boolean NOT NULL
);


ALTER TABLE public.api_geo_portal OWNER TO root;

--
-- TOC entry 384 (class 1259 OID 16953)
-- Name: api_geo_portal_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_geo_portal_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_geo_portal_id_seq OWNER TO root;

--
-- TOC entry 6060 (class 0 OID 0)
-- Dependencies: 384
-- Name: api_geo_portal_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_geo_portal_id_seq OWNED BY public.api_geo_portal.id;


--
-- TOC entry 385 (class 1259 OID 16954)
-- Name: api_history_create_share_documents; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_history_create_share_documents (
    id bigint NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    token character varying(100) NOT NULL,
    "Share" character varying(150) NOT NULL,
    id_form character varying(40) NOT NULL,
    enterprise_id bigint NOT NULL
);


ALTER TABLE public.api_history_create_share_documents OWNER TO root;

--
-- TOC entry 386 (class 1259 OID 16957)
-- Name: api_history_create_share_documents_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_history_create_share_documents_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_history_create_share_documents_id_seq OWNER TO root;

--
-- TOC entry 6061 (class 0 OID 0)
-- Dependencies: 386
-- Name: api_history_create_share_documents_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_history_create_share_documents_id_seq OWNED BY public.api_history_create_share_documents.id;


--
-- TOC entry 387 (class 1259 OID 16958)
-- Name: api_history_plans; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_history_plans (
    id bigint NOT NULL,
    type_pay integer NOT NULL,
    price integer NOT NULL,
    buy_date timestamp with time zone NOT NULL,
    enterprise_id bigint NOT NULL,
    plan_id bigint NOT NULL
);


ALTER TABLE public.api_history_plans OWNER TO root;

--
-- TOC entry 388 (class 1259 OID 16961)
-- Name: api_history_plans_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_history_plans_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_history_plans_id_seq OWNER TO root;

--
-- TOC entry 6062 (class 0 OID 0)
-- Dependencies: 388
-- Name: api_history_plans_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_history_plans_id_seq OWNED BY public.api_history_plans.id;


--
-- TOC entry 389 (class 1259 OID 16962)
-- Name: api_home_items; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_home_items (
    id bigint NOT NULL,
    name character varying(500) NOT NULL,
    image_name character varying(500) NOT NULL,
    path character varying(500) NOT NULL,
    state boolean NOT NULL
);


ALTER TABLE public.api_home_items OWNER TO root;

--
-- TOC entry 390 (class 1259 OID 16967)
-- Name: api_home_items_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_home_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_home_items_id_seq OWNER TO root;

--
-- TOC entry 6063 (class 0 OID 0)
-- Dependencies: 390
-- Name: api_home_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_home_items_id_seq OWNED BY public.api_home_items.id;


--
-- TOC entry 391 (class 1259 OID 16968)
-- Name: api_home_items_user; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_home_items_user (
    id bigint NOT NULL,
    cant integer NOT NULL,
    home_item_id bigint NOT NULL,
    user_id bigint
);


ALTER TABLE public.api_home_items_user OWNER TO root;

--
-- TOC entry 392 (class 1259 OID 16971)
-- Name: api_home_items_user_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_home_items_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_home_items_user_id_seq OWNER TO root;

--
-- TOC entry 6064 (class 0 OID 0)
-- Dependencies: 392
-- Name: api_home_items_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_home_items_user_id_seq OWNED BY public.api_home_items_user.id;


--
-- TOC entry 393 (class 1259 OID 16972)
-- Name: api_items_plans; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_items_plans (
    id bigint NOT NULL,
    plan_id bigint NOT NULL,
    service_id bigint NOT NULL,
    state boolean NOT NULL
);


ALTER TABLE public.api_items_plans OWNER TO root;

--
-- TOC entry 394 (class 1259 OID 16975)
-- Name: api_items_plans_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_items_plans_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_items_plans_id_seq OWNER TO root;

--
-- TOC entry 6065 (class 0 OID 0)
-- Dependencies: 394
-- Name: api_items_plans_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_items_plans_id_seq OWNED BY public.api_items_plans.id;


--
-- TOC entry 395 (class 1259 OID 16976)
-- Name: api_landing_form; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_landing_form (
    id bigint NOT NULL,
    name character varying(60) NOT NULL,
    last_name character varying(60) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    corporate character varying(60) NOT NULL,
    email character varying(60) NOT NULL,
    phone bigint NOT NULL,
    city character varying(60) NOT NULL,
    ip_address character varying(20) NOT NULL,
    terms boolean NOT NULL,
    newslet boolean NOT NULL
);


ALTER TABLE public.api_landing_form OWNER TO root;

--
-- TOC entry 396 (class 1259 OID 16979)
-- Name: api_landing_form_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_landing_form_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_landing_form_id_seq OWNER TO root;

--
-- TOC entry 6066 (class 0 OID 0)
-- Dependencies: 396
-- Name: api_landing_form_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_landing_form_id_seq OWNED BY public.api_landing_form.id;


--
-- TOC entry 397 (class 1259 OID 16980)
-- Name: api_list_field; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_list_field (
    id bigint NOT NULL,
    name character varying(50) NOT NULL,
    "position" integer NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    field_type_id bigint NOT NULL,
    form_field_id bigint NOT NULL
);


ALTER TABLE public.api_list_field OWNER TO root;

--
-- TOC entry 398 (class 1259 OID 16983)
-- Name: api_list_field_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_list_field_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_list_field_id_seq OWNER TO root;

--
-- TOC entry 6067 (class 0 OID 0)
-- Dependencies: 398
-- Name: api_list_field_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_list_field_id_seq OWNED BY public.api_list_field.id;


--
-- TOC entry 399 (class 1259 OID 16984)
-- Name: api_location_enterprise; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_location_enterprise (
    id bigint NOT NULL,
    name character varying(128) NOT NULL,
    address character varying(128) NOT NULL,
    lat double precision NOT NULL,
    lon double precision NOT NULL,
    created_at timestamp with time zone NOT NULL,
    modified_at timestamp with time zone NOT NULL,
    enterprise_id bigint NOT NULL,
    city_id bigint NOT NULL,
    state boolean NOT NULL,
    is_default boolean NOT NULL,
    country_id bigint NOT NULL
);


ALTER TABLE public.api_location_enterprise OWNER TO root;

--
-- TOC entry 400 (class 1259 OID 16987)
-- Name: api_location_enterprise_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_location_enterprise_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_location_enterprise_id_seq OWNER TO root;

--
-- TOC entry 6068 (class 0 OID 0)
-- Dependencies: 400
-- Name: api_location_enterprise_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_location_enterprise_id_seq OWNED BY public.api_location_enterprise.id;


--
-- TOC entry 401 (class 1259 OID 16988)
-- Name: api_logs_form; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_logs_form (
    id bigint NOT NULL,
    id_form character varying(40) NOT NULL,
    latitude character varying(500) NOT NULL,
    longitude character varying(500) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    date character varying(500) NOT NULL,
    hour character varying(500) NOT NULL,
    platform integer NOT NULL,
    state integer NOT NULL,
    user_id bigint NOT NULL
);


ALTER TABLE public.api_logs_form OWNER TO root;

--
-- TOC entry 402 (class 1259 OID 16993)
-- Name: api_logs_form_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_logs_form_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_logs_form_id_seq OWNER TO root;

--
-- TOC entry 6069 (class 0 OID 0)
-- Dependencies: 402
-- Name: api_logs_form_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_logs_form_id_seq OWNED BY public.api_logs_form.id;


--
-- TOC entry 403 (class 1259 OID 16994)
-- Name: api_map_capture; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_map_capture (
    id bigint NOT NULL,
    image character varying(100),
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    created_by_id bigint NOT NULL
);


ALTER TABLE public.api_map_capture OWNER TO root;

--
-- TOC entry 404 (class 1259 OID 16997)
-- Name: api_map_capture_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_map_capture_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_map_capture_id_seq OWNER TO root;

--
-- TOC entry 6070 (class 0 OID 0)
-- Dependencies: 404
-- Name: api_map_capture_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_map_capture_id_seq OWNED BY public.api_map_capture.id;


--
-- TOC entry 405 (class 1259 OID 16998)
-- Name: api_massive_device; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_massive_device (
    id bigint NOT NULL,
    date timestamp with time zone NOT NULL,
    device_id bigint NOT NULL,
    massive_file_id bigint NOT NULL
);


ALTER TABLE public.api_massive_device OWNER TO root;

--
-- TOC entry 406 (class 1259 OID 17001)
-- Name: api_massive_device_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_massive_device_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_massive_device_id_seq OWNER TO root;

--
-- TOC entry 6071 (class 0 OID 0)
-- Dependencies: 406
-- Name: api_massive_device_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_massive_device_id_seq OWNED BY public.api_massive_device.id;


--
-- TOC entry 407 (class 1259 OID 17002)
-- Name: api_massive_errors; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_massive_errors (
    id bigint NOT NULL,
    "row" integer NOT NULL,
    data text NOT NULL,
    date timestamp with time zone NOT NULL,
    massive_file_id bigint NOT NULL
);


ALTER TABLE public.api_massive_errors OWNER TO root;

--
-- TOC entry 408 (class 1259 OID 17007)
-- Name: api_massive_errors_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_massive_errors_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_massive_errors_id_seq OWNER TO root;

--
-- TOC entry 6072 (class 0 OID 0)
-- Dependencies: 408
-- Name: api_massive_errors_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_massive_errors_id_seq OWNED BY public.api_massive_errors.id;


--
-- TOC entry 409 (class 1259 OID 17008)
-- Name: api_massive_file; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_massive_file (
    id bigint NOT NULL,
    template character varying(100),
    date timestamp with time zone NOT NULL,
    type integer NOT NULL,
    amount integer NOT NULL,
    success integer NOT NULL,
    error integer NOT NULL,
    status integer NOT NULL,
    enterprise_id bigint NOT NULL
);


ALTER TABLE public.api_massive_file OWNER TO root;

--
-- TOC entry 410 (class 1259 OID 17011)
-- Name: api_massive_file_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_massive_file_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_massive_file_id_seq OWNER TO root;

--
-- TOC entry 6073 (class 0 OID 0)
-- Dependencies: 410
-- Name: api_massive_file_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_massive_file_id_seq OWNED BY public.api_massive_file.id;


--
-- TOC entry 411 (class 1259 OID 17012)
-- Name: api_massive_user; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_massive_user (
    id bigint NOT NULL,
    date timestamp with time zone NOT NULL,
    massive_file_id bigint NOT NULL,
    user_id bigint NOT NULL
);


ALTER TABLE public.api_massive_user OWNER TO root;

--
-- TOC entry 412 (class 1259 OID 17015)
-- Name: api_massive_user_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_massive_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_massive_user_id_seq OWNER TO root;

--
-- TOC entry 6074 (class 0 OID 0)
-- Dependencies: 412
-- Name: api_massive_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_massive_user_id_seq OWNED BY public.api_massive_user.id;


--
-- TOC entry 413 (class 1259 OID 17016)
-- Name: api_massive_zip_pdf; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_massive_zip_pdf (
    id bigint NOT NULL,
    filters text NOT NULL,
    template_folder text,
    template_zip character varying(100),
    date timestamp with time zone NOT NULL,
    amount integer NOT NULL,
    success integer NOT NULL,
    error integer NOT NULL,
    status integer NOT NULL,
    state boolean NOT NULL,
    user_id bigint NOT NULL,
    name character varying(100) NOT NULL,
    type character varying(100) NOT NULL,
    automatic_download boolean NOT NULL,
    "sheetExcel" integer NOT NULL
);


ALTER TABLE public.api_massive_zip_pdf OWNER TO root;

--
-- TOC entry 414 (class 1259 OID 17021)
-- Name: api_massive_zip_pdf_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_massive_zip_pdf_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_massive_zip_pdf_id_seq OWNER TO root;

--
-- TOC entry 6075 (class 0 OID 0)
-- Dependencies: 414
-- Name: api_massive_zip_pdf_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_massive_zip_pdf_id_seq OWNED BY public.api_massive_zip_pdf.id;


--
-- TOC entry 415 (class 1259 OID 17022)
-- Name: api_media_record; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_media_record (
    id bigint NOT NULL,
    code_media character varying(30) NOT NULL,
    media_type character varying(10),
    size integer,
    duration integer,
    format character varying(15),
    track_name character varying(45),
    file_media character varying(100),
    url character varying(200),
    status integer NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    record_conference_id bigint NOT NULL
);


ALTER TABLE public.api_media_record OWNER TO root;

--
-- TOC entry 416 (class 1259 OID 17025)
-- Name: api_media_record_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_media_record_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_media_record_id_seq OWNER TO root;

--
-- TOC entry 6076 (class 0 OID 0)
-- Dependencies: 416
-- Name: api_media_record_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_media_record_id_seq OWNED BY public.api_media_record.id;


--
-- TOC entry 417 (class 1259 OID 17026)
-- Name: api_message_user; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_message_user (
    id bigint NOT NULL,
    subject character varying(100) NOT NULL,
    content text NOT NULL,
    state boolean NOT NULL,
    envelope_user_id bigint NOT NULL
);


ALTER TABLE public.api_message_user OWNER TO root;

--
-- TOC entry 418 (class 1259 OID 17031)
-- Name: api_message_user_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_message_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_message_user_id_seq OWNER TO root;

--
-- TOC entry 6077 (class 0 OID 0)
-- Dependencies: 418
-- Name: api_message_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_message_user_id_seq OWNED BY public.api_message_user.id;


--
-- TOC entry 419 (class 1259 OID 17032)
-- Name: api_neural_network; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_neural_network (
    id bigint NOT NULL,
    module text,
    name_button text,
    time_stamp timestamp with time zone,
    user_id bigint
);


ALTER TABLE public.api_neural_network OWNER TO root;

--
-- TOC entry 420 (class 1259 OID 17037)
-- Name: api_neural_network_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_neural_network_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_neural_network_id_seq OWNER TO root;

--
-- TOC entry 6078 (class 0 OID 0)
-- Dependencies: 420
-- Name: api_neural_network_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_neural_network_id_seq OWNED BY public.api_neural_network.id;


--
-- TOC entry 421 (class 1259 OID 17038)
-- Name: api_notification_user; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_notification_user (
    id bigint NOT NULL,
    title character varying(20) NOT NULL,
    type integer NOT NULL,
    description character varying(200) NOT NULL,
    status integer NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    user_id bigint NOT NULL,
    extra text
);


ALTER TABLE public.api_notification_user OWNER TO root;

--
-- TOC entry 422 (class 1259 OID 17043)
-- Name: api_notification_user_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_notification_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_notification_user_id_seq OWNER TO root;

--
-- TOC entry 6079 (class 0 OID 0)
-- Dependencies: 422
-- Name: api_notification_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_notification_user_id_seq OWNED BY public.api_notification_user.id;


--
-- TOC entry 423 (class 1259 OID 17044)
-- Name: api_option; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_option (
    id bigint NOT NULL,
    value character varying(100) NOT NULL
);


ALTER TABLE public.api_option OWNER TO root;

--
-- TOC entry 424 (class 1259 OID 17047)
-- Name: api_option_field; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_option_field (
    id bigint NOT NULL,
    "position" integer NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    form_field_id bigint NOT NULL,
    option_id bigint NOT NULL
);


ALTER TABLE public.api_option_field OWNER TO root;

--
-- TOC entry 425 (class 1259 OID 17050)
-- Name: api_option_field_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_option_field_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_option_field_id_seq OWNER TO root;

--
-- TOC entry 6080 (class 0 OID 0)
-- Dependencies: 425
-- Name: api_option_field_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_option_field_id_seq OWNED BY public.api_option_field.id;


--
-- TOC entry 426 (class 1259 OID 17051)
-- Name: api_option_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_option_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_option_id_seq OWNER TO root;

--
-- TOC entry 6081 (class 0 OID 0)
-- Dependencies: 426
-- Name: api_option_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_option_id_seq OWNED BY public.api_option.id;


--
-- TOC entry 427 (class 1259 OID 17052)
-- Name: api_option_list_field; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_option_list_field (
    id bigint NOT NULL,
    "position" integer NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    list_field_id bigint NOT NULL,
    option_id bigint NOT NULL
);


ALTER TABLE public.api_option_list_field OWNER TO root;

--
-- TOC entry 428 (class 1259 OID 17055)
-- Name: api_option_list_field_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_option_list_field_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_option_list_field_id_seq OWNER TO root;

--
-- TOC entry 6082 (class 0 OID 0)
-- Dependencies: 428
-- Name: api_option_list_field_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_option_list_field_id_seq OWNED BY public.api_option_list_field.id;


--
-- TOC entry 429 (class 1259 OID 17056)
-- Name: api_route; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_route (
    id bigint NOT NULL,
    json_path character varying(100),
    status integer NOT NULL,
    state boolean NOT NULL,
    massive_file_id bigint NOT NULL
);


ALTER TABLE public.api_route OWNER TO root;

--
-- TOC entry 430 (class 1259 OID 17059)
-- Name: api_order_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_order_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_order_id_seq OWNER TO root;

--
-- TOC entry 6083 (class 0 OID 0)
-- Dependencies: 430
-- Name: api_order_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_order_id_seq OWNED BY public.api_route.id;


--
-- TOC entry 431 (class 1259 OID 17060)
-- Name: api_parameter; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_parameter (
    id bigint NOT NULL,
    name character varying(30) NOT NULL,
    state boolean NOT NULL
);


ALTER TABLE public.api_parameter OWNER TO root;

--
-- TOC entry 432 (class 1259 OID 17063)
-- Name: api_parameter_enterprise; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_parameter_enterprise (
    id bigint NOT NULL,
    value character varying(200) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    enterprise_id bigint NOT NULL,
    parameter_id bigint NOT NULL
);


ALTER TABLE public.api_parameter_enterprise OWNER TO root;

--
-- TOC entry 433 (class 1259 OID 17066)
-- Name: api_parameter_enterprise_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_parameter_enterprise_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_parameter_enterprise_id_seq OWNER TO root;

--
-- TOC entry 6084 (class 0 OID 0)
-- Dependencies: 433
-- Name: api_parameter_enterprise_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_parameter_enterprise_id_seq OWNED BY public.api_parameter_enterprise.id;


--
-- TOC entry 434 (class 1259 OID 17067)
-- Name: api_parameter_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_parameter_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_parameter_id_seq OWNER TO root;

--
-- TOC entry 6085 (class 0 OID 0)
-- Dependencies: 434
-- Name: api_parameter_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_parameter_id_seq OWNED BY public.api_parameter.id;


--
-- TOC entry 435 (class 1259 OID 17068)
-- Name: api_parameter_validate; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_parameter_validate (
    id bigint NOT NULL,
    name character varying(20) NOT NULL,
    description character varying(50) NOT NULL,
    state boolean NOT NULL
);


ALTER TABLE public.api_parameter_validate OWNER TO root;

--
-- TOC entry 436 (class 1259 OID 17071)
-- Name: api_parameter_validate_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_parameter_validate_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_parameter_validate_id_seq OWNER TO root;

--
-- TOC entry 6086 (class 0 OID 0)
-- Dependencies: 436
-- Name: api_parameter_validate_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_parameter_validate_id_seq OWNED BY public.api_parameter_validate.id;


--
-- TOC entry 437 (class 1259 OID 17072)
-- Name: api_participant_conference; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_participant_conference (
    id bigint NOT NULL,
    status integer NOT NULL,
    state boolean NOT NULL,
    conference_enterprise_id bigint NOT NULL,
    user_id bigint NOT NULL
);


ALTER TABLE public.api_participant_conference OWNER TO root;

--
-- TOC entry 438 (class 1259 OID 17075)
-- Name: api_participant_conference_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_participant_conference_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_participant_conference_id_seq OWNER TO root;

--
-- TOC entry 6087 (class 0 OID 0)
-- Dependencies: 438
-- Name: api_participant_conference_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_participant_conference_id_seq OWNED BY public.api_participant_conference.id;


--
-- TOC entry 439 (class 1259 OID 17076)
-- Name: api_permit; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_permit (
    id bigint NOT NULL,
    name character varying(30) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    auth_permission_id integer,
    view character varying(50) NOT NULL
);


ALTER TABLE public.api_permit OWNER TO root;

--
-- TOC entry 440 (class 1259 OID 17079)
-- Name: api_permit_enterprise; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_permit_enterprise (
    id bigint NOT NULL,
    name character varying(50) NOT NULL,
    description text NOT NULL,
    enterprise_id bigint NOT NULL,
    permit_type_id bigint NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    status boolean NOT NULL
);


ALTER TABLE public.api_permit_enterprise OWNER TO root;

--
-- TOC entry 441 (class 1259 OID 17084)
-- Name: api_permit_enterprise_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_permit_enterprise_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_permit_enterprise_id_seq OWNER TO root;

--
-- TOC entry 6088 (class 0 OID 0)
-- Dependencies: 441
-- Name: api_permit_enterprise_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_permit_enterprise_id_seq OWNED BY public.api_permit_enterprise.id;


--
-- TOC entry 442 (class 1259 OID 17085)
-- Name: api_permit_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_permit_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_permit_id_seq OWNER TO root;

--
-- TOC entry 6089 (class 0 OID 0)
-- Dependencies: 442
-- Name: api_permit_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_permit_id_seq OWNED BY public.api_permit.id;


--
-- TOC entry 443 (class 1259 OID 17086)
-- Name: api_permit_role; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_permit_role (
    id bigint NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    permit_id bigint NOT NULL,
    role_enterprise_id bigint NOT NULL
);


ALTER TABLE public.api_permit_role OWNER TO root;

--
-- TOC entry 444 (class 1259 OID 17089)
-- Name: api_permit_role_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_permit_role_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_permit_role_id_seq OWNER TO root;

--
-- TOC entry 6090 (class 0 OID 0)
-- Dependencies: 444
-- Name: api_permit_role_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_permit_role_id_seq OWNED BY public.api_permit_role.id;


--
-- TOC entry 445 (class 1259 OID 17090)
-- Name: api_plans; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_plans (
    id bigint NOT NULL,
    name character varying(40) NOT NULL,
    description character varying(500) NOT NULL,
    price character varying(40) NOT NULL,
    image character varying(100),
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    color character varying(40) NOT NULL
);


ALTER TABLE public.api_plans OWNER TO root;

--
-- TOC entry 446 (class 1259 OID 17095)
-- Name: api_plans_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_plans_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_plans_id_seq OWNER TO root;

--
-- TOC entry 6091 (class 0 OID 0)
-- Dependencies: 446
-- Name: api_plans_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_plans_id_seq OWNED BY public.api_plans.id;


--
-- TOC entry 447 (class 1259 OID 17096)
-- Name: api_point_route; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_point_route (
    id bigint NOT NULL,
    "position" integer NOT NULL,
    latitude character varying(40) NOT NULL,
    longitude character varying(40) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    route_enterprise_id bigint NOT NULL
);


ALTER TABLE public.api_point_route OWNER TO root;

--
-- TOC entry 448 (class 1259 OID 17099)
-- Name: api_point_route_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_point_route_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_point_route_id_seq OWNER TO root;

--
-- TOC entry 6092 (class 0 OID 0)
-- Dependencies: 448
-- Name: api_point_route_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_point_route_id_seq OWNED BY public.api_point_route.id;


--
-- TOC entry 449 (class 1259 OID 17100)
-- Name: api_profile; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_profile (
    id bigint NOT NULL,
    name character varying(100) NOT NULL,
    identification bigint NOT NULL,
    lookout_count integer NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    type_identification_id bigint NOT NULL,
    restrictive_lists character varying(60000) NOT NULL,
    token_autorization integer NOT NULL,
    email character varying(50) NOT NULL,
    phone bigint NOT NULL
);


ALTER TABLE public.api_profile OWNER TO root;

--
-- TOC entry 450 (class 1259 OID 17105)
-- Name: api_profile_document; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_profile_document (
    id bigint NOT NULL,
    name character varying(200) NOT NULL,
    identification bigint NOT NULL,
    lookout_count integer NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    token_autorization integer NOT NULL,
    enterprise_id bigint NOT NULL,
    type_identification_id bigint NOT NULL,
    user_id bigint,
    answer_id bigint,
    email character varying(50) NOT NULL,
    hash_info text NOT NULL,
    phone bigint NOT NULL,
    qr_file character varying(200) NOT NULL,
    token_url text NOT NULL,
    restrictive_lists text NOT NULL
);


ALTER TABLE public.api_profile_document OWNER TO root;

--
-- TOC entry 451 (class 1259 OID 17110)
-- Name: api_profile_document_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_profile_document_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_profile_document_id_seq OWNER TO root;

--
-- TOC entry 6093 (class 0 OID 0)
-- Dependencies: 451
-- Name: api_profile_document_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_profile_document_id_seq OWNED BY public.api_profile_document.id;


--
-- TOC entry 452 (class 1259 OID 17111)
-- Name: api_profile_enterprise; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_profile_enterprise (
    id bigint NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    last_searched timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    enterprise_id bigint NOT NULL,
    profile_id bigint NOT NULL,
    user_id bigint
);


ALTER TABLE public.api_profile_enterprise OWNER TO root;

--
-- TOC entry 453 (class 1259 OID 17114)
-- Name: api_profile_enterprise_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_profile_enterprise_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_profile_enterprise_id_seq OWNER TO root;

--
-- TOC entry 6094 (class 0 OID 0)
-- Dependencies: 453
-- Name: api_profile_enterprise_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_profile_enterprise_id_seq OWNED BY public.api_profile_enterprise.id;


--
-- TOC entry 454 (class 1259 OID 17115)
-- Name: api_profile_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_profile_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_profile_id_seq OWNER TO root;

--
-- TOC entry 6095 (class 0 OID 0)
-- Dependencies: 454
-- Name: api_profile_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_profile_id_seq OWNED BY public.api_profile.id;


--
-- TOC entry 455 (class 1259 OID 17116)
-- Name: api_profile_image; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_profile_image (
    id bigint NOT NULL,
    image character varying(100),
    creation_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    profile_id bigint NOT NULL
);


ALTER TABLE public.api_profile_image OWNER TO root;

--
-- TOC entry 456 (class 1259 OID 17119)
-- Name: api_profile_image_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_profile_image_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_profile_image_id_seq OWNER TO root;

--
-- TOC entry 6096 (class 0 OID 0)
-- Dependencies: 456
-- Name: api_profile_image_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_profile_image_id_seq OWNED BY public.api_profile_image.id;


--
-- TOC entry 457 (class 1259 OID 17120)
-- Name: api_profile_record; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_profile_record (
    id bigint NOT NULL,
    date timestamp with time zone NOT NULL,
    type integer NOT NULL,
    description character varying(200) NOT NULL,
    search_date timestamp with time zone NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    profile_id bigint NOT NULL
);


ALTER TABLE public.api_profile_record OWNER TO root;

--
-- TOC entry 458 (class 1259 OID 17123)
-- Name: api_profile_record_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_profile_record_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_profile_record_id_seq OWNER TO root;

--
-- TOC entry 6097 (class 0 OID 0)
-- Dependencies: 458
-- Name: api_profile_record_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_profile_record_id_seq OWNED BY public.api_profile_record.id;


--
-- TOC entry 459 (class 1259 OID 17124)
-- Name: api_programming_visits; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_programming_visits (
    id bigint NOT NULL,
    name character varying(40) NOT NULL,
    description character varying(500) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    subproject_id bigint NOT NULL,
    user_id bigint NOT NULL
);


ALTER TABLE public.api_programming_visits OWNER TO root;

--
-- TOC entry 460 (class 1259 OID 17129)
-- Name: api_programming_visits_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_programming_visits_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_programming_visits_id_seq OWNER TO root;

--
-- TOC entry 6098 (class 0 OID 0)
-- Dependencies: 460
-- Name: api_programming_visits_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_programming_visits_id_seq OWNED BY public.api_programming_visits.id;


--
-- TOC entry 461 (class 1259 OID 17130)
-- Name: api_programming_visits_task; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_programming_visits_task (
    id bigint NOT NULL,
    programming_visits_id bigint NOT NULL,
    task_id bigint NOT NULL
);


ALTER TABLE public.api_programming_visits_task OWNER TO root;

--
-- TOC entry 462 (class 1259 OID 17133)
-- Name: api_programming_visits_task_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_programming_visits_task_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_programming_visits_task_id_seq OWNER TO root;

--
-- TOC entry 6099 (class 0 OID 0)
-- Dependencies: 462
-- Name: api_programming_visits_task_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_programming_visits_task_id_seq OWNED BY public.api_programming_visits_task.id;


--
-- TOC entry 463 (class 1259 OID 17134)
-- Name: api_project_enterprise; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_project_enterprise (
    id bigint NOT NULL,
    identifier character varying(10) NOT NULL,
    name character varying(128) NOT NULL,
    created_at timestamp with time zone NOT NULL,
    modified_at timestamp with time zone NOT NULL,
    enterprise_id bigint NOT NULL,
    state boolean NOT NULL,
    description character varying(300) NOT NULL,
    form_id bigint
);


ALTER TABLE public.api_project_enterprise OWNER TO root;

--
-- TOC entry 464 (class 1259 OID 17137)
-- Name: api_project_enterprise_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_project_enterprise_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_project_enterprise_id_seq OWNER TO root;

--
-- TOC entry 6100 (class 0 OID 0)
-- Dependencies: 464
-- Name: api_project_enterprise_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_project_enterprise_id_seq OWNED BY public.api_project_enterprise.id;


--
-- TOC entry 465 (class 1259 OID 17138)
-- Name: api_project_task; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_project_task (
    id bigint NOT NULL,
    name character varying(40) NOT NULL,
    description character varying(500) NOT NULL,
    image character varying(500) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    identificator character varying(500) NOT NULL,
    state boolean NOT NULL,
    enterprise_id bigint NOT NULL
);


ALTER TABLE public.api_project_task OWNER TO root;

--
-- TOC entry 466 (class 1259 OID 17143)
-- Name: api_project_task_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_project_task_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_project_task_id_seq OWNER TO root;

--
-- TOC entry 6101 (class 0 OID 0)
-- Dependencies: 466
-- Name: api_project_task_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_project_task_id_seq OWNED BY public.api_project_task.id;


--
-- TOC entry 467 (class 1259 OID 17144)
-- Name: api_record_conference; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_record_conference (
    id bigint NOT NULL,
    code_reference character varying(30) NOT NULL,
    state boolean NOT NULL,
    conference_enterprise_id bigint NOT NULL
);


ALTER TABLE public.api_record_conference OWNER TO root;

--
-- TOC entry 468 (class 1259 OID 17147)
-- Name: api_record_conference_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_record_conference_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_record_conference_id_seq OWNER TO root;

--
-- TOC entry 6102 (class 0 OID 0)
-- Dependencies: 468
-- Name: api_record_conference_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_record_conference_id_seq OWNED BY public.api_record_conference.id;


--
-- TOC entry 469 (class 1259 OID 17148)
-- Name: api_region; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_region (
    id bigint NOT NULL,
    name character varying(50) NOT NULL,
    code integer NOT NULL,
    state boolean NOT NULL,
    country_id bigint NOT NULL
);


ALTER TABLE public.api_region OWNER TO root;

--
-- TOC entry 470 (class 1259 OID 17151)
-- Name: api_region_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_region_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_region_id_seq OWNER TO root;

--
-- TOC entry 6103 (class 0 OID 0)
-- Dependencies: 470
-- Name: api_region_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_region_id_seq OWNED BY public.api_region.id;


--
-- TOC entry 471 (class 1259 OID 17152)
-- Name: api_role; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_role (
    id bigint NOT NULL,
    name character varying(30) NOT NULL,
    description character varying(200) NOT NULL,
    state boolean NOT NULL
);


ALTER TABLE public.api_role OWNER TO root;

--
-- TOC entry 472 (class 1259 OID 17155)
-- Name: api_role_enterprise; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_role_enterprise (
    id bigint NOT NULL,
    name character varying(30) NOT NULL,
    description character varying(200) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    enterprise_id bigint NOT NULL,
    is_admin boolean NOT NULL,
    view_all boolean NOT NULL,
    time_zone character varying(100) NOT NULL
);


ALTER TABLE public.api_role_enterprise OWNER TO root;

--
-- TOC entry 473 (class 1259 OID 17158)
-- Name: api_role_enterprise_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_role_enterprise_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_role_enterprise_id_seq OWNER TO root;

--
-- TOC entry 6104 (class 0 OID 0)
-- Dependencies: 473
-- Name: api_role_enterprise_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_role_enterprise_id_seq OWNED BY public.api_role_enterprise.id;


--
-- TOC entry 474 (class 1259 OID 17159)
-- Name: api_role_form; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_role_form (
    id bigint NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    form_enterprise_id bigint NOT NULL,
    role_id bigint NOT NULL
);


ALTER TABLE public.api_role_form OWNER TO root;

--
-- TOC entry 475 (class 1259 OID 17162)
-- Name: api_role_form_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_role_form_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_role_form_id_seq OWNER TO root;

--
-- TOC entry 6105 (class 0 OID 0)
-- Dependencies: 475
-- Name: api_role_form_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_role_form_id_seq OWNED BY public.api_role_form.id;


--
-- TOC entry 476 (class 1259 OID 17163)
-- Name: api_role_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_role_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_role_id_seq OWNER TO root;

--
-- TOC entry 6106 (class 0 OID 0)
-- Dependencies: 476
-- Name: api_role_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_role_id_seq OWNED BY public.api_role.id;


--
-- TOC entry 477 (class 1259 OID 17164)
-- Name: api_route_enterprise; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_route_enterprise (
    id bigint NOT NULL,
    name character varying(50) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    enterprise_id bigint NOT NULL
);


ALTER TABLE public.api_route_enterprise OWNER TO root;

--
-- TOC entry 478 (class 1259 OID 17167)
-- Name: api_route_enterprise_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_route_enterprise_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_route_enterprise_id_seq OWNER TO root;

--
-- TOC entry 6107 (class 0 OID 0)
-- Dependencies: 478
-- Name: api_route_enterprise_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_route_enterprise_id_seq OWNED BY public.api_route_enterprise.id;


--
-- TOC entry 479 (class 1259 OID 17168)
-- Name: api_route_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_route_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_route_id_seq OWNER TO root;

--
-- TOC entry 6108 (class 0 OID 0)
-- Dependencies: 479
-- Name: api_route_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_route_id_seq OWNED BY public.api_route.id;


--
-- TOC entry 480 (class 1259 OID 17169)
-- Name: api_send_email; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_send_email (
    id bigint NOT NULL,
    category character varying(500) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    count_send integer NOT NULL,
    code_response character varying(60) NOT NULL,
    extra text,
    email character varying(500) NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    serial_number_send character varying(40) NOT NULL,
    status character varying(40) NOT NULL,
    time_stamp character varying(40) NOT NULL,
    type_supplier character varying(500) NOT NULL,
    "Answer_Form_id" bigint NOT NULL,
    root_file character varying(100)
);


ALTER TABLE public.api_send_email OWNER TO root;

--
-- TOC entry 481 (class 1259 OID 17174)
-- Name: api_send_email_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_send_email_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_send_email_id_seq OWNER TO root;

--
-- TOC entry 6109 (class 0 OID 0)
-- Dependencies: 481
-- Name: api_send_email_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_send_email_id_seq OWNED BY public.api_send_email.id;


--
-- TOC entry 482 (class 1259 OID 17175)
-- Name: api_serial_number; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_serial_number (
    id bigint NOT NULL,
    serial integer NOT NULL,
    count integer NOT NULL,
    enterprise_id bigint NOT NULL
);


ALTER TABLE public.api_serial_number OWNER TO root;

--
-- TOC entry 483 (class 1259 OID 17178)
-- Name: api_serial_number_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_serial_number_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_serial_number_id_seq OWNER TO root;

--
-- TOC entry 6110 (class 0 OID 0)
-- Dependencies: 483
-- Name: api_serial_number_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_serial_number_id_seq OWNED BY public.api_serial_number.id;


--
-- TOC entry 484 (class 1259 OID 17179)
-- Name: api_service_detail; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_service_detail (
    id bigint NOT NULL,
    location_quantity integer NOT NULL,
    total_distance double precision NOT NULL,
    optimal_capture character varying(100),
    initial_position_id bigint NOT NULL,
    process_state_id bigint NOT NULL,
    service_id bigint NOT NULL,
    description character varying(200) NOT NULL,
    initial_addres character varying(200) NOT NULL,
    name character varying(200) NOT NULL,
    api_route character varying(300)
);


ALTER TABLE public.api_service_detail OWNER TO root;

--
-- TOC entry 485 (class 1259 OID 17184)
-- Name: api_service_detail_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_service_detail_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_service_detail_id_seq OWNER TO root;

--
-- TOC entry 6111 (class 0 OID 0)
-- Dependencies: 485
-- Name: api_service_detail_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_service_detail_id_seq OWNED BY public.api_service_detail.id;


--
-- TOC entry 486 (class 1259 OID 17185)
-- Name: api_service_location; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_service_location (
    id bigint NOT NULL,
    "order" integer NOT NULL,
    address character varying(128) NOT NULL,
    address_normalized character varying(128) NOT NULL,
    comment character varying(200) NOT NULL,
    comment_address character varying(200) NOT NULL,
    user_name character varying(128) NOT NULL,
    user_email character varying(50) NOT NULL,
    user_phone_number character varying(13) NOT NULL,
    guide_number character varying(30) NOT NULL,
    zipcode integer,
    latitude double precision NOT NULL,
    longitude double precision NOT NULL,
    state boolean NOT NULL,
    city_id bigint NOT NULL,
    country_id bigint NOT NULL,
    locality_id bigint,
    neighborhood_id bigint,
    process_state_id bigint NOT NULL,
    region_id bigint,
    service_id bigint NOT NULL,
    upz_id bigint,
    route_file_id bigint,
    user_id_number character varying(20),
    guide_number_internal character varying(30),
    project_id bigint,
    answer_form_id bigint
);


ALTER TABLE public.api_service_location OWNER TO root;

--
-- TOC entry 487 (class 1259 OID 17190)
-- Name: api_service_location_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_service_location_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_service_location_id_seq OWNER TO root;

--
-- TOC entry 6112 (class 0 OID 0)
-- Dependencies: 487
-- Name: api_service_location_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_service_location_id_seq OWNED BY public.api_service_location.id;


--
-- TOC entry 488 (class 1259 OID 17191)
-- Name: api_service_plans; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_service_plans (
    id bigint NOT NULL,
    description character varying(500) NOT NULL,
    cant integer NOT NULL,
    service character varying(500) NOT NULL,
    state boolean NOT NULL
);


ALTER TABLE public.api_service_plans OWNER TO root;

--
-- TOC entry 489 (class 1259 OID 17196)
-- Name: api_service_plans_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_service_plans_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_service_plans_id_seq OWNER TO root;

--
-- TOC entry 6113 (class 0 OID 0)
-- Dependencies: 489
-- Name: api_service_plans_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_service_plans_id_seq OWNED BY public.api_service_plans.id;


--
-- TOC entry 490 (class 1259 OID 17197)
-- Name: api_service_score; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_service_score (
    id bigint NOT NULL,
    token uuid NOT NULL,
    use integer NOT NULL,
    service integer NOT NULL,
    response text NOT NULL,
    score double precision,
    creation_date timestamp with time zone NOT NULL,
    enterprise_id bigint NOT NULL,
    user_id bigint
);


ALTER TABLE public.api_service_score OWNER TO root;

--
-- TOC entry 491 (class 1259 OID 17202)
-- Name: api_service_score_answer_field; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_service_score_answer_field (
    id bigint NOT NULL,
    score double precision,
    answer_field_id bigint NOT NULL,
    token uuid NOT NULL,
    profile_id bigint
);


ALTER TABLE public.api_service_score_answer_field OWNER TO root;

--
-- TOC entry 492 (class 1259 OID 17205)
-- Name: api_service_score_answer_field_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_service_score_answer_field_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_service_score_answer_field_id_seq OWNER TO root;

--
-- TOC entry 6114 (class 0 OID 0)
-- Dependencies: 492
-- Name: api_service_score_answer_field_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_service_score_answer_field_id_seq OWNED BY public.api_service_score_answer_field.id;


--
-- TOC entry 493 (class 1259 OID 17206)
-- Name: api_service_score_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_service_score_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_service_score_id_seq OWNER TO root;

--
-- TOC entry 6115 (class 0 OID 0)
-- Dependencies: 493
-- Name: api_service_score_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_service_score_id_seq OWNED BY public.api_service_score.id;


--
-- TOC entry 494 (class 1259 OID 17207)
-- Name: api_service_trazability; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_service_trazability (
    id bigint NOT NULL,
    reference integer NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    date_trace character varying(50) NOT NULL,
    hour_trace character varying(50) NOT NULL,
    latitude double precision NOT NULL,
    longitude double precision NOT NULL,
    state boolean NOT NULL,
    process_id bigint NOT NULL,
    process_state_id bigint NOT NULL,
    description character varying(300) NOT NULL,
    "group" integer NOT NULL
);


ALTER TABLE public.api_service_trazability OWNER TO root;

--
-- TOC entry 495 (class 1259 OID 17210)
-- Name: api_service_trazability_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_service_trazability_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_service_trazability_id_seq OWNER TO root;

--
-- TOC entry 6116 (class 0 OID 0)
-- Dependencies: 495
-- Name: api_service_trazability_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_service_trazability_id_seq OWNED BY public.api_service_trazability.id;


--
-- TOC entry 496 (class 1259 OID 17211)
-- Name: api_service_user; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_service_user (
    id bigint NOT NULL,
    distance double precision NOT NULL,
    distance_api character varying(300) NOT NULL,
    time_api character varying(300) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    service_id bigint NOT NULL,
    process_state_id bigint NOT NULL,
    user_id bigint NOT NULL
);


ALTER TABLE public.api_service_user OWNER TO root;

--
-- TOC entry 497 (class 1259 OID 17216)
-- Name: api_service_user_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_service_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_service_user_id_seq OWNER TO root;

--
-- TOC entry 6117 (class 0 OID 0)
-- Dependencies: 497
-- Name: api_service_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_service_user_id_seq OWNED BY public.api_service_user.id;


--
-- TOC entry 498 (class 1259 OID 17217)
-- Name: api_sign_attempts; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_sign_attempts (
    id bigint NOT NULL,
    enterprise_id bigint NOT NULL,
    field_type_id bigint NOT NULL,
    attempts integer NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    description character varying(200) NOT NULL
);


ALTER TABLE public.api_sign_attempts OWNER TO root;

--
-- TOC entry 499 (class 1259 OID 17220)
-- Name: api_sign_attempts_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_sign_attempts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_sign_attempts_id_seq OWNER TO root;

--
-- TOC entry 6118 (class 0 OID 0)
-- Dependencies: 499
-- Name: api_sign_attempts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_sign_attempts_id_seq OWNED BY public.api_sign_attempts.id;


--
-- TOC entry 500 (class 1259 OID 17221)
-- Name: api_sign_email; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_sign_email (
    id bigint NOT NULL,
    email character varying(100) NOT NULL,
    answer_field_id bigint,
    creation_date timestamp with time zone NOT NULL
);


ALTER TABLE public.api_sign_email OWNER TO root;

--
-- TOC entry 501 (class 1259 OID 17224)
-- Name: api_sign_email_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_sign_email_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_sign_email_id_seq OWNER TO root;

--
-- TOC entry 6119 (class 0 OID 0)
-- Dependencies: 501
-- Name: api_sign_email_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_sign_email_id_seq OWNED BY public.api_sign_email.id;


--
-- TOC entry 502 (class 1259 OID 17225)
-- Name: api_sign_otp_document; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_sign_otp_document (
    id bigint NOT NULL,
    email character varying(100) NOT NULL,
    token_url text NOT NULL,
    hash_info text NOT NULL,
    qr_file character varying(200),
    token_registry text NOT NULL,
    date timestamp with time zone,
    answer_id bigint
);


ALTER TABLE public.api_sign_otp_document OWNER TO root;

--
-- TOC entry 503 (class 1259 OID 17230)
-- Name: api_sign_otp_document_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_sign_otp_document_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_sign_otp_document_id_seq OWNER TO root;

--
-- TOC entry 6120 (class 0 OID 0)
-- Dependencies: 503
-- Name: api_sign_otp_document_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_sign_otp_document_id_seq OWNED BY public.api_sign_otp_document.id;


--
-- TOC entry 504 (class 1259 OID 17231)
-- Name: api_sign_profile_document; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_sign_profile_document (
    id bigint NOT NULL,
    token_url text NOT NULL,
    hash_info text NOT NULL,
    qr_file character varying(200),
    restrictive_lists text NOT NULL,
    answer_id bigint,
    profile_id bigint NOT NULL,
    date timestamp with time zone,
    token_registry text NOT NULL
);


ALTER TABLE public.api_sign_profile_document OWNER TO root;

--
-- TOC entry 505 (class 1259 OID 17236)
-- Name: api_sign_profile_document_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_sign_profile_document_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_sign_profile_document_id_seq OWNER TO root;

--
-- TOC entry 6121 (class 0 OID 0)
-- Dependencies: 505
-- Name: api_sign_profile_document_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_sign_profile_document_id_seq OWNED BY public.api_sign_profile_document.id;


--
-- TOC entry 506 (class 1259 OID 17237)
-- Name: api_sign_service_api; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_sign_service_api (
    id bigint NOT NULL,
    service_score_token uuid NOT NULL,
    hash_info text NOT NULL,
    state boolean NOT NULL,
    date timestamp with time zone,
    sign_profile_document_id bigint,
    user_id bigint NOT NULL
);


ALTER TABLE public.api_sign_service_api OWNER TO root;

--
-- TOC entry 507 (class 1259 OID 17242)
-- Name: api_sign_service_api_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_sign_service_api_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_sign_service_api_id_seq OWNER TO root;

--
-- TOC entry 6122 (class 0 OID 0)
-- Dependencies: 507
-- Name: api_sign_service_api_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_sign_service_api_id_seq OWNED BY public.api_sign_service_api.id;


--
-- TOC entry 508 (class 1259 OID 17243)
-- Name: api_signed_document; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_signed_document (
    id bigint NOT NULL,
    pdf_path character varying(100) NOT NULL,
    date timestamp with time zone NOT NULL,
    status boolean NOT NULL,
    answer_form_id bigint NOT NULL,
    created_by_id bigint
);


ALTER TABLE public.api_signed_document OWNER TO root;

--
-- TOC entry 509 (class 1259 OID 17246)
-- Name: api_signed_document_consecutive; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_signed_document_consecutive (
    id bigint NOT NULL,
    pdf_path character varying(100) NOT NULL,
    date timestamp with time zone NOT NULL,
    status boolean NOT NULL,
    answer_consecutive_id bigint NOT NULL,
    created_by_id bigint
);


ALTER TABLE public.api_signed_document_consecutive OWNER TO root;

--
-- TOC entry 510 (class 1259 OID 17249)
-- Name: api_signed_document_consecutive_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_signed_document_consecutive_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_signed_document_consecutive_id_seq OWNER TO root;

--
-- TOC entry 6123 (class 0 OID 0)
-- Dependencies: 510
-- Name: api_signed_document_consecutive_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_signed_document_consecutive_id_seq OWNED BY public.api_signed_document_consecutive.id;


--
-- TOC entry 511 (class 1259 OID 17250)
-- Name: api_signed_document_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_signed_document_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_signed_document_id_seq OWNER TO root;

--
-- TOC entry 6124 (class 0 OID 0)
-- Dependencies: 511
-- Name: api_signed_document_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_signed_document_id_seq OWNED BY public.api_signed_document.id;


--
-- TOC entry 512 (class 1259 OID 17251)
-- Name: api_sms_token; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_sms_token (
    id bigint NOT NULL,
    token bigint NOT NULL,
    phone_user bigint NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state integer NOT NULL,
    status boolean NOT NULL,
    phone_ind character varying(10) NOT NULL
);


ALTER TABLE public.api_sms_token OWNER TO root;

--
-- TOC entry 513 (class 1259 OID 17254)
-- Name: api_sms_token_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_sms_token_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_sms_token_id_seq OWNER TO root;

--
-- TOC entry 6125 (class 0 OID 0)
-- Dependencies: 513
-- Name: api_sms_token_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_sms_token_id_seq OWNED BY public.api_sms_token.id;


--
-- TOC entry 514 (class 1259 OID 17255)
-- Name: api_state_answer; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_state_answer (
    id bigint NOT NULL,
    status integer NOT NULL,
    anomaly text NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    answer_field_id bigint NOT NULL
);


ALTER TABLE public.api_state_answer OWNER TO root;

--
-- TOC entry 515 (class 1259 OID 17260)
-- Name: api_state_answer_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_state_answer_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_state_answer_id_seq OWNER TO root;

--
-- TOC entry 6126 (class 0 OID 0)
-- Dependencies: 515
-- Name: api_state_answer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_state_answer_id_seq OWNED BY public.api_state_answer.id;


--
-- TOC entry 516 (class 1259 OID 17261)
-- Name: api_subproject; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_subproject (
    id bigint NOT NULL,
    name character varying(40) NOT NULL,
    description character varying(500) NOT NULL,
    goal character varying(500) NOT NULL,
    id_forms character varying(500) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    initial_date character varying(500) NOT NULL,
    initial_hour character varying(500) NOT NULL,
    finish_date character varying(500) NOT NULL,
    finish_hour character varying(500) NOT NULL,
    state boolean NOT NULL,
    project_id bigint NOT NULL,
    main_form character varying(10) NOT NULL,
    email character varying(500) NOT NULL
);


ALTER TABLE public.api_subproject OWNER TO root;

--
-- TOC entry 517 (class 1259 OID 17266)
-- Name: api_subproject_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_subproject_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_subproject_id_seq OWNER TO root;

--
-- TOC entry 6127 (class 0 OID 0)
-- Dependencies: 517
-- Name: api_subproject_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_subproject_id_seq OWNED BY public.api_subproject.id;


--
-- TOC entry 518 (class 1259 OID 17267)
-- Name: api_subproject_parameters; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_subproject_parameters (
    id bigint NOT NULL,
    days_enabled character varying(500) NOT NULL,
    start_time_enabled character varying(500) NOT NULL,
    end_time_enabled character varying(500) NOT NULL,
    travel_time character varying(500) NOT NULL,
    lunch_time_state boolean NOT NULL,
    lunch_time character varying(500) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    subproject_id bigint NOT NULL
);


ALTER TABLE public.api_subproject_parameters OWNER TO root;

--
-- TOC entry 519 (class 1259 OID 17272)
-- Name: api_subproject_parameters_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_subproject_parameters_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_subproject_parameters_id_seq OWNER TO root;

--
-- TOC entry 6128 (class 0 OID 0)
-- Dependencies: 519
-- Name: api_subproject_parameters_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_subproject_parameters_id_seq OWNED BY public.api_subproject_parameters.id;


--
-- TOC entry 520 (class 1259 OID 17273)
-- Name: api_system_log; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_system_log (
    id bigint NOT NULL,
    action text NOT NULL,
    url text NOT NULL,
    data text NOT NULL,
    type integer NOT NULL,
    response_data text,
    creation_date timestamp with time zone NOT NULL,
    enterprise_id bigint NOT NULL,
    source integer NOT NULL,
    extra text
);


ALTER TABLE public.api_system_log OWNER TO root;

--
-- TOC entry 521 (class 1259 OID 17278)
-- Name: api_system_log_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_system_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_system_log_id_seq OWNER TO root;

--
-- TOC entry 6129 (class 0 OID 0)
-- Dependencies: 521
-- Name: api_system_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_system_log_id_seq OWNED BY public.api_system_log.id;


--
-- TOC entry 522 (class 1259 OID 17279)
-- Name: api_task; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_task (
    id bigint NOT NULL,
    name character varying(40) NOT NULL,
    description character varying(500) NOT NULL,
    address character varying(500) NOT NULL,
    phone character varying(500) NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    initial_date character varying(500) NOT NULL,
    initial_hour character varying(500) NOT NULL,
    finish_date character varying(500) NOT NULL,
    finish_hour character varying(500) NOT NULL,
    state_id bigint NOT NULL,
    user_id bigint NOT NULL,
    subproject_id bigint NOT NULL,
    duration character varying(10) NOT NULL,
    serial_number character varying(40) NOT NULL,
    answer_form_id character varying(50)
);


ALTER TABLE public.api_task OWNER TO root;

--
-- TOC entry 523 (class 1259 OID 17284)
-- Name: api_task_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_task_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_task_id_seq OWNER TO root;

--
-- TOC entry 6130 (class 0 OID 0)
-- Dependencies: 523
-- Name: api_task_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_task_id_seq OWNED BY public.api_task.id;


--
-- TOC entry 524 (class 1259 OID 17285)
-- Name: api_temp_massive_zip_file; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_temp_massive_zip_file (
    id bigint NOT NULL,
    template_folder text,
    template_zip character varying(100),
    date timestamp with time zone NOT NULL,
    amount integer NOT NULL,
    user_id bigint NOT NULL,
    filters text NOT NULL,
    massive_zip_pdf_id bigint,
    name character varying(100) NOT NULL,
    status integer NOT NULL
);


ALTER TABLE public.api_temp_massive_zip_file OWNER TO root;

--
-- TOC entry 525 (class 1259 OID 17291)
-- Name: api_temp_massive_zip_file_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_temp_massive_zip_file_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_temp_massive_zip_file_id_seq OWNER TO root;

--
-- TOC entry 6131 (class 0 OID 0)
-- Dependencies: 525
-- Name: api_temp_massive_zip_file_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_temp_massive_zip_file_id_seq OWNED BY public.api_temp_massive_zip_file.id;


--
-- TOC entry 526 (class 1259 OID 17292)
-- Name: api_theme; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_theme (
    id bigint NOT NULL,
    name character varying(30) NOT NULL
);


ALTER TABLE public.api_theme OWNER TO root;

--
-- TOC entry 527 (class 1259 OID 17295)
-- Name: api_theme_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_theme_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_theme_id_seq OWNER TO root;

--
-- TOC entry 6132 (class 0 OID 0)
-- Dependencies: 527
-- Name: api_theme_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_theme_id_seq OWNED BY public.api_theme.id;


--
-- TOC entry 528 (class 1259 OID 17296)
-- Name: api_traceability_user; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_traceability_user (
    id bigint NOT NULL,
    action integer NOT NULL,
    description text NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    user_id bigint,
    element character varying(100) NOT NULL,
    "group" integer NOT NULL,
    extra text
);


ALTER TABLE public.api_traceability_user OWNER TO root;

--
-- TOC entry 529 (class 1259 OID 17301)
-- Name: api_traceability_user_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_traceability_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_traceability_user_id_seq OWNER TO root;

--
-- TOC entry 6133 (class 0 OID 0)
-- Dependencies: 529
-- Name: api_traceability_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_traceability_user_id_seq OWNED BY public.api_traceability_user.id;


--
-- TOC entry 530 (class 1259 OID 17302)
-- Name: api_trazability_service_api; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_trazability_service_api (
    id bigint NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    code_state_response character varying(50) NOT NULL,
    message_response text NOT NULL,
    extra text,
    api_service_id bigint NOT NULL,
    enterprise_id bigint NOT NULL
);


ALTER TABLE public.api_trazability_service_api OWNER TO root;

--
-- TOC entry 531 (class 1259 OID 17307)
-- Name: api_trazability_service_api_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_trazability_service_api_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_trazability_service_api_id_seq OWNER TO root;

--
-- TOC entry 6134 (class 0 OID 0)
-- Dependencies: 531
-- Name: api_trazability_service_api_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_trazability_service_api_id_seq OWNED BY public.api_trazability_service_api.id;


--
-- TOC entry 532 (class 1259 OID 17308)
-- Name: api_type_device; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_type_device (
    id bigint NOT NULL,
    name character varying(100) NOT NULL,
    description character varying(500),
    state boolean NOT NULL,
    color character varying(7),
    icon character varying(50),
    enterprise_id bigint NOT NULL
);


ALTER TABLE public.api_type_device OWNER TO root;

--
-- TOC entry 533 (class 1259 OID 17313)
-- Name: api_type_device_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_type_device_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_type_device_id_seq OWNER TO root;

--
-- TOC entry 6135 (class 0 OID 0)
-- Dependencies: 533
-- Name: api_type_device_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_type_device_id_seq OWNED BY public.api_type_device.id;


--
-- TOC entry 534 (class 1259 OID 17314)
-- Name: api_type_identification; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_type_identification (
    id bigint NOT NULL,
    name character varying(30) NOT NULL,
    acronym character varying(10) NOT NULL
);


ALTER TABLE public.api_type_identification OWNER TO root;

--
-- TOC entry 535 (class 1259 OID 17317)
-- Name: api_type_identification_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_type_identification_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_type_identification_id_seq OWNER TO root;

--
-- TOC entry 6136 (class 0 OID 0)
-- Dependencies: 535
-- Name: api_type_identification_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_type_identification_id_seq OWNED BY public.api_type_identification.id;


--
-- TOC entry 536 (class 1259 OID 17318)
-- Name: api_unique_answer; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_unique_answer (
    id bigint NOT NULL,
    unique_str character varying(80) NOT NULL,
    answer_form_id bigint
);


ALTER TABLE public.api_unique_answer OWNER TO root;

--
-- TOC entry 537 (class 1259 OID 17321)
-- Name: api_unique_answer_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_unique_answer_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_unique_answer_id_seq OWNER TO root;

--
-- TOC entry 6137 (class 0 OID 0)
-- Dependencies: 537
-- Name: api_unique_answer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_unique_answer_id_seq OWNED BY public.api_unique_answer.id;


--
-- TOC entry 538 (class 1259 OID 17322)
-- Name: api_user_enterprise; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_user_enterprise (
    id bigint NOT NULL,
    first_name character varying(20) NOT NULL,
    middle_name character varying(20),
    first_last_name character varying(20) NOT NULL,
    second_last_name character varying(20),
    identification bigint NOT NULL,
    phone bigint NOT NULL,
    email character varying(100) NOT NULL,
    password character varying(100) NOT NULL,
    image character varying(100),
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    enterprise_id bigint NOT NULL,
    role_id bigint NOT NULL,
    role_enterprise_id bigint,
    type_identification_id bigint NOT NULL,
    user_id integer NOT NULL,
    login_count integer NOT NULL,
    login_state boolean NOT NULL,
    register_platform integer NOT NULL,
    token character varying(40),
    register_state boolean NOT NULL,
    register_admin boolean NOT NULL
);


ALTER TABLE public.api_user_enterprise OWNER TO root;

--
-- TOC entry 539 (class 1259 OID 17325)
-- Name: api_user_enterprise_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_user_enterprise_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_user_enterprise_id_seq OWNER TO root;

--
-- TOC entry 6138 (class 0 OID 0)
-- Dependencies: 539
-- Name: api_user_enterprise_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_user_enterprise_id_seq OWNED BY public.api_user_enterprise.id;


--
-- TOC entry 540 (class 1259 OID 17326)
-- Name: api_user_form; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_user_form (
    id bigint NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    state boolean NOT NULL,
    form_enterprise_id bigint NOT NULL,
    user_id bigint NOT NULL
);


ALTER TABLE public.api_user_form OWNER TO root;

--
-- TOC entry 541 (class 1259 OID 17329)
-- Name: api_user_form_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_user_form_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_user_form_id_seq OWNER TO root;

--
-- TOC entry 6139 (class 0 OID 0)
-- Dependencies: 541
-- Name: api_user_form_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_user_form_id_seq OWNED BY public.api_user_form.id;


--
-- TOC entry 542 (class 1259 OID 17330)
-- Name: api_user_token_factor_double; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_user_token_factor_double (
    id bigint NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    data text NOT NULL,
    state boolean NOT NULL,
    user_id bigint NOT NULL
);


ALTER TABLE public.api_user_token_factor_double OWNER TO root;

--
-- TOC entry 543 (class 1259 OID 17335)
-- Name: api_user_token_factor_double_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_user_token_factor_double_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_user_token_factor_double_id_seq OWNER TO root;

--
-- TOC entry 6140 (class 0 OID 0)
-- Dependencies: 543
-- Name: api_user_token_factor_double_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_user_token_factor_double_id_seq OWNED BY public.api_user_token_factor_double.id;


--
-- TOC entry 544 (class 1259 OID 17336)
-- Name: api_validate_answer_form; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_validate_answer_form (
    id bigint NOT NULL,
    show boolean NOT NULL,
    cause integer NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    answer_form_id bigint NOT NULL
);


ALTER TABLE public.api_validate_answer_form OWNER TO root;

--
-- TOC entry 545 (class 1259 OID 17339)
-- Name: api_validate_answer_form_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_validate_answer_form_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_validate_answer_form_id_seq OWNER TO root;

--
-- TOC entry 6141 (class 0 OID 0)
-- Dependencies: 545
-- Name: api_validate_answer_form_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_validate_answer_form_id_seq OWNED BY public.api_validate_answer_form.id;


--
-- TOC entry 546 (class 1259 OID 17340)
-- Name: api_value_parameter; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_value_parameter (
    id bigint NOT NULL,
    description character varying(30) NOT NULL,
    value character varying(200) NOT NULL,
    parameter_id bigint NOT NULL
);


ALTER TABLE public.api_value_parameter OWNER TO root;

--
-- TOC entry 547 (class 1259 OID 17343)
-- Name: api_value_parameter_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_value_parameter_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_value_parameter_id_seq OWNER TO root;

--
-- TOC entry 6142 (class 0 OID 0)
-- Dependencies: 547
-- Name: api_value_parameter_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_value_parameter_id_seq OWNED BY public.api_value_parameter.id;


--
-- TOC entry 548 (class 1259 OID 17344)
-- Name: api_variable_plataform; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_variable_plataform (
    id bigint NOT NULL,
    name character varying(30) NOT NULL,
    value text NOT NULL
);


ALTER TABLE public.api_variable_plataform OWNER TO root;

--
-- TOC entry 549 (class 1259 OID 17349)
-- Name: api_variable_plataform_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_variable_plataform_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_variable_plataform_id_seq OWNER TO root;

--
-- TOC entry 6143 (class 0 OID 0)
-- Dependencies: 549
-- Name: api_variable_plataform_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_variable_plataform_id_seq OWNED BY public.api_variable_plataform.id;


--
-- TOC entry 550 (class 1259 OID 17350)
-- Name: api_video_sign_profile_doc; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_video_sign_profile_doc (
    id bigint NOT NULL,
    video_file character varying(200),
    action integer NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    sign_profile_doc_id bigint
);


ALTER TABLE public.api_video_sign_profile_doc OWNER TO root;

--
-- TOC entry 551 (class 1259 OID 17353)
-- Name: api_video_sign_profile_doc_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_video_sign_profile_doc_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_video_sign_profile_doc_id_seq OWNER TO root;

--
-- TOC entry 6144 (class 0 OID 0)
-- Dependencies: 551
-- Name: api_video_sign_profile_doc_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_video_sign_profile_doc_id_seq OWNED BY public.api_video_sign_profile_doc.id;


--
-- TOC entry 552 (class 1259 OID 17354)
-- Name: api_visit_task_answer_form; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_visit_task_answer_form (
    id bigint NOT NULL,
    creation_date timestamp with time zone NOT NULL,
    modify_date timestamp with time zone NOT NULL,
    answer_form_id bigint NOT NULL,
    task_id bigint NOT NULL
);


ALTER TABLE public.api_visit_task_answer_form OWNER TO root;

--
-- TOC entry 553 (class 1259 OID 17357)
-- Name: api_visit_task_answer_form_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_visit_task_answer_form_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_visit_task_answer_form_id_seq OWNER TO root;

--
-- TOC entry 6145 (class 0 OID 0)
-- Dependencies: 553
-- Name: api_visit_task_answer_form_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_visit_task_answer_form_id_seq OWNED BY public.api_visit_task_answer_form.id;


--
-- TOC entry 554 (class 1259 OID 17358)
-- Name: api_zip_errors; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.api_zip_errors (
    id bigint NOT NULL,
    pdf integer NOT NULL,
    data text NOT NULL,
    date timestamp with time zone NOT NULL,
    massive_zip_pdf_id bigint NOT NULL
);


ALTER TABLE public.api_zip_errors OWNER TO root;

--
-- TOC entry 555 (class 1259 OID 17363)
-- Name: api_zip_errors_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.api_zip_errors_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.api_zip_errors_id_seq OWNER TO root;

--
-- TOC entry 6146 (class 0 OID 0)
-- Dependencies: 555
-- Name: api_zip_errors_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.api_zip_errors_id_seq OWNED BY public.api_zip_errors.id;


--
-- TOC entry 556 (class 1259 OID 17364)
-- Name: auth_group; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.auth_group (
    id integer NOT NULL,
    name character varying(150) NOT NULL
);


ALTER TABLE public.auth_group OWNER TO root;

--
-- TOC entry 557 (class 1259 OID 17367)
-- Name: auth_group_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.auth_group_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.auth_group_id_seq OWNER TO root;

--
-- TOC entry 6147 (class 0 OID 0)
-- Dependencies: 557
-- Name: auth_group_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.auth_group_id_seq OWNED BY public.auth_group.id;


--
-- TOC entry 558 (class 1259 OID 17368)
-- Name: auth_group_permissions; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.auth_group_permissions (
    id bigint NOT NULL,
    group_id integer NOT NULL,
    permission_id integer NOT NULL
);


ALTER TABLE public.auth_group_permissions OWNER TO root;

--
-- TOC entry 559 (class 1259 OID 17371)
-- Name: auth_group_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.auth_group_permissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.auth_group_permissions_id_seq OWNER TO root;

--
-- TOC entry 6148 (class 0 OID 0)
-- Dependencies: 559
-- Name: auth_group_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.auth_group_permissions_id_seq OWNED BY public.auth_group_permissions.id;


--
-- TOC entry 560 (class 1259 OID 17372)
-- Name: auth_permission; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.auth_permission (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    content_type_id integer NOT NULL,
    codename character varying(100) NOT NULL
);


ALTER TABLE public.auth_permission OWNER TO root;

--
-- TOC entry 561 (class 1259 OID 17375)
-- Name: auth_permission_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.auth_permission_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.auth_permission_id_seq OWNER TO root;

--
-- TOC entry 6149 (class 0 OID 0)
-- Dependencies: 561
-- Name: auth_permission_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.auth_permission_id_seq OWNED BY public.auth_permission.id;


--
-- TOC entry 562 (class 1259 OID 17376)
-- Name: auth_user; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.auth_user (
    id integer NOT NULL,
    password character varying(128) NOT NULL,
    last_login timestamp with time zone,
    is_superuser boolean NOT NULL,
    username character varying(150) NOT NULL,
    first_name character varying(150) NOT NULL,
    last_name character varying(150) NOT NULL,
    email character varying(254) NOT NULL,
    is_staff boolean NOT NULL,
    is_active boolean NOT NULL,
    date_joined timestamp with time zone NOT NULL
);


ALTER TABLE public.auth_user OWNER TO root;

--
-- TOC entry 563 (class 1259 OID 17381)
-- Name: auth_user_groups; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.auth_user_groups (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    group_id integer NOT NULL
);


ALTER TABLE public.auth_user_groups OWNER TO root;

--
-- TOC entry 564 (class 1259 OID 17384)
-- Name: auth_user_groups_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.auth_user_groups_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.auth_user_groups_id_seq OWNER TO root;

--
-- TOC entry 6150 (class 0 OID 0)
-- Dependencies: 564
-- Name: auth_user_groups_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.auth_user_groups_id_seq OWNED BY public.auth_user_groups.id;


--
-- TOC entry 565 (class 1259 OID 17385)
-- Name: auth_user_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.auth_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.auth_user_id_seq OWNER TO root;

--
-- TOC entry 6151 (class 0 OID 0)
-- Dependencies: 565
-- Name: auth_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.auth_user_id_seq OWNED BY public.auth_user.id;


--
-- TOC entry 566 (class 1259 OID 17386)
-- Name: auth_user_user_permissions; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.auth_user_user_permissions (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    permission_id integer NOT NULL
);


ALTER TABLE public.auth_user_user_permissions OWNER TO root;

--
-- TOC entry 567 (class 1259 OID 17389)
-- Name: auth_user_user_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.auth_user_user_permissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.auth_user_user_permissions_id_seq OWNER TO root;

--
-- TOC entry 6152 (class 0 OID 0)
-- Dependencies: 567
-- Name: auth_user_user_permissions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.auth_user_user_permissions_id_seq OWNED BY public.auth_user_user_permissions.id;


--
-- TOC entry 568 (class 1259 OID 17390)
-- Name: authtoken_token; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.authtoken_token (
    key character varying(40) NOT NULL,
    created timestamp with time zone NOT NULL,
    user_id integer NOT NULL
);


ALTER TABLE public.authtoken_token OWNER TO root;

--
-- TOC entry 569 (class 1259 OID 17393)
-- Name: django_admin_log; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.django_admin_log (
    id integer NOT NULL,
    action_time timestamp with time zone NOT NULL,
    object_id text,
    object_repr character varying(200) NOT NULL,
    action_flag smallint NOT NULL,
    change_message text NOT NULL,
    content_type_id integer,
    user_id integer NOT NULL,
    CONSTRAINT django_admin_log_action_flag_check CHECK ((action_flag >= 0))
);


ALTER TABLE public.django_admin_log OWNER TO root;

--
-- TOC entry 570 (class 1259 OID 17399)
-- Name: django_admin_log_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.django_admin_log_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.django_admin_log_id_seq OWNER TO root;

--
-- TOC entry 6153 (class 0 OID 0)
-- Dependencies: 570
-- Name: django_admin_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.django_admin_log_id_seq OWNED BY public.django_admin_log.id;


--
-- TOC entry 571 (class 1259 OID 17400)
-- Name: django_content_type; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.django_content_type (
    id integer NOT NULL,
    app_label character varying(100) NOT NULL,
    model character varying(100) NOT NULL
);


ALTER TABLE public.django_content_type OWNER TO root;

--
-- TOC entry 572 (class 1259 OID 17403)
-- Name: django_content_type_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.django_content_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.django_content_type_id_seq OWNER TO root;

--
-- TOC entry 6154 (class 0 OID 0)
-- Dependencies: 572
-- Name: django_content_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.django_content_type_id_seq OWNED BY public.django_content_type.id;


--
-- TOC entry 573 (class 1259 OID 17404)
-- Name: django_migrations; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.django_migrations (
    id bigint NOT NULL,
    app character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    applied timestamp with time zone NOT NULL
);


ALTER TABLE public.django_migrations OWNER TO root;

--
-- TOC entry 574 (class 1259 OID 17409)
-- Name: django_migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: root
--

CREATE SEQUENCE public.django_migrations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.django_migrations_id_seq OWNER TO root;

--
-- TOC entry 6155 (class 0 OID 0)
-- Dependencies: 574
-- Name: django_migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: root
--

ALTER SEQUENCE public.django_migrations_id_seq OWNED BY public.django_migrations.id;


--
-- TOC entry 575 (class 1259 OID 17410)
-- Name: django_session; Type: TABLE; Schema: public; Owner: root
--

CREATE TABLE public.django_session (
    session_key character varying(40) NOT NULL,
    session_data text NOT NULL,
    expire_date timestamp with time zone NOT NULL
);


ALTER TABLE public.django_session OWNER TO root;

--
-- TOC entry 4691 (class 2604 OID 17415)
-- Name: api_address_locality id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_address_locality ALTER COLUMN id SET DEFAULT nextval('public.api_address_locality_id_seq'::regclass);


--
-- TOC entry 4692 (class 2604 OID 17416)
-- Name: api_address_neighborhood id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_address_neighborhood ALTER COLUMN id SET DEFAULT nextval('public.api_address_neighborhood_id_seq'::regclass);


--
-- TOC entry 4693 (class 2604 OID 17417)
-- Name: api_address_order id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_address_order ALTER COLUMN id SET DEFAULT nextval('public.api_address_order_id_seq'::regclass);


--
-- TOC entry 4694 (class 2604 OID 17418)
-- Name: api_address_upz id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_address_upz ALTER COLUMN id SET DEFAULT nextval('public.api_address_upz_id_seq'::regclass);


--
-- TOC entry 4695 (class 2604 OID 17419)
-- Name: api_address_zone id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_address_zone ALTER COLUMN id SET DEFAULT nextval('public.api_address_zone_id_seq'::regclass);


--
-- TOC entry 4696 (class 2604 OID 17420)
-- Name: api_ani_lyn_melmac id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_ani_lyn_melmac ALTER COLUMN id SET DEFAULT nextval('public.api_ani_lyn_melmac_id_seq'::regclass);


--
-- TOC entry 4697 (class 2604 OID 17421)
-- Name: api_answer_consecutive id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_consecutive ALTER COLUMN id SET DEFAULT nextval('public.api_answer_consecutive_id_seq'::regclass);


--
-- TOC entry 4698 (class 2604 OID 17422)
-- Name: api_answer_envelope id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_envelope ALTER COLUMN id SET DEFAULT nextval('public.api_answer_envelope_id_seq'::regclass);


--
-- TOC entry 4699 (class 2604 OID 17423)
-- Name: api_answer_envelope_approve id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_envelope_approve ALTER COLUMN id SET DEFAULT nextval('public.api_answer_envelope_approve_id_seq'::regclass);


--
-- TOC entry 4700 (class 2604 OID 17424)
-- Name: api_answer_envelope_checker id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_envelope_checker ALTER COLUMN id SET DEFAULT nextval('public.api_answer_envelope_checker_id_seq'::regclass);


--
-- TOC entry 4701 (class 2604 OID 17425)
-- Name: api_answer_envelope_extend id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_envelope_extend ALTER COLUMN id SET DEFAULT nextval('public.api_answer_envelope_extend_id_seq'::regclass);


--
-- TOC entry 4702 (class 2604 OID 17426)
-- Name: api_answer_envelope_field id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_envelope_field ALTER COLUMN id SET DEFAULT nextval('public.api_answer_envelope_field_id_seq'::regclass);


--
-- TOC entry 4703 (class 2604 OID 17427)
-- Name: api_answer_envelope_user id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_envelope_user ALTER COLUMN id SET DEFAULT nextval('public.api_answer_envelope_user_id_seq'::regclass);


--
-- TOC entry 4704 (class 2604 OID 17428)
-- Name: api_answer_envelope_verified id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_envelope_verified ALTER COLUMN id SET DEFAULT nextval('public.api_answer_envelope_verified_id_seq'::regclass);


--
-- TOC entry 4705 (class 2604 OID 17429)
-- Name: api_answer_field id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_field ALTER COLUMN id SET DEFAULT nextval('public.api_answer_field_id_seq'::regclass);


--
-- TOC entry 4706 (class 2604 OID 17430)
-- Name: api_answer_form id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_form ALTER COLUMN id SET DEFAULT nextval('public.api_answer_form_id_seq'::regclass);


--
-- TOC entry 4707 (class 2604 OID 17431)
-- Name: api_answer_form_consecutive id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_form_consecutive ALTER COLUMN id SET DEFAULT nextval('public.api_answer_form_consecutive_id_seq'::regclass);


--
-- TOC entry 4708 (class 2604 OID 17432)
-- Name: api_api_detail id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_api_detail ALTER COLUMN id SET DEFAULT nextval('public.api_api_detail_id_seq'::regclass);


--
-- TOC entry 4709 (class 2604 OID 17433)
-- Name: api_api_packages id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_api_packages ALTER COLUMN id SET DEFAULT nextval('public.api_api_packages_id_seq'::regclass);


--
-- TOC entry 4710 (class 2604 OID 17434)
-- Name: api_api_registry id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_api_registry ALTER COLUMN id SET DEFAULT nextval('public.api_api_registry_id_seq'::regclass);


--
-- TOC entry 4711 (class 2604 OID 17435)
-- Name: api_api_usage id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_api_usage ALTER COLUMN id SET DEFAULT nextval('public.api_api_usage_id_seq'::regclass);


--
-- TOC entry 4712 (class 2604 OID 17436)
-- Name: api_authentication id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_authentication ALTER COLUMN id SET DEFAULT nextval('public.api_authentication_id_seq'::regclass);


--
-- TOC entry 4713 (class 2604 OID 17437)
-- Name: api_authentication_user id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_authentication_user ALTER COLUMN id SET DEFAULT nextval('public.api_authentication_user_id_seq'::regclass);


--
-- TOC entry 4714 (class 2604 OID 17438)
-- Name: api_category_enterprise id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_category_enterprise ALTER COLUMN id SET DEFAULT nextval('public.api_category_enterprise_id_seq'::regclass);


--
-- TOC entry 4715 (class 2604 OID 17439)
-- Name: api_category_user id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_category_user ALTER COLUMN id SET DEFAULT nextval('public.api_category_user_id_seq'::regclass);


--
-- TOC entry 4716 (class 2604 OID 17440)
-- Name: api_chat_user id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_chat_user ALTER COLUMN id SET DEFAULT nextval('public.api_chat_user_id_seq'::regclass);


--
-- TOC entry 4717 (class 2604 OID 17441)
-- Name: api_city id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_city ALTER COLUMN id SET DEFAULT nextval('public.api_city_id_seq'::regclass);


--
-- TOC entry 4718 (class 2604 OID 17442)
-- Name: api_conference_enterprise id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_conference_enterprise ALTER COLUMN id SET DEFAULT nextval('public.api_conference_enterprise_id_seq'::regclass);


--
-- TOC entry 4719 (class 2604 OID 17443)
-- Name: api_contact_comm id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_contact_comm ALTER COLUMN id SET DEFAULT nextval('public.api_contact_comm_id_seq'::regclass);


--
-- TOC entry 4720 (class 2604 OID 17444)
-- Name: api_contact_enterprise id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_contact_enterprise ALTER COLUMN id SET DEFAULT nextval('public.api_contact_enterprise_id_seq'::regclass);


--
-- TOC entry 4721 (class 2604 OID 17445)
-- Name: api_country id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_country ALTER COLUMN id SET DEFAULT nextval('public.api_country_id_seq'::regclass);


--
-- TOC entry 4722 (class 2604 OID 17446)
-- Name: api_data_column id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_data_column ALTER COLUMN id SET DEFAULT nextval('public.api_data_column_id_seq'::regclass);


--
-- TOC entry 4723 (class 2604 OID 17447)
-- Name: api_device_enterprise id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_device_enterprise ALTER COLUMN id SET DEFAULT nextval('public.api_device_enterprise_id_seq'::regclass);


--
-- TOC entry 4724 (class 2604 OID 17448)
-- Name: api_device_info_movil id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_device_info_movil ALTER COLUMN id SET DEFAULT nextval('public.api_device_info_movil_id_seq'::regclass);


--
-- TOC entry 4725 (class 2604 OID 17449)
-- Name: api_device_registry id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_device_registry ALTER COLUMN id SET DEFAULT nextval('public.api_device_registry_id_seq'::regclass);


--
-- TOC entry 4726 (class 2604 OID 17450)
-- Name: api_digital_field id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_digital_field ALTER COLUMN id SET DEFAULT nextval('public.api_digital_field_id_seq'::regclass);


--
-- TOC entry 4727 (class 2604 OID 17451)
-- Name: api_document_identification id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_document_identification ALTER COLUMN id SET DEFAULT nextval('public.api_document_identification_id_seq'::regclass);


--
-- TOC entry 4728 (class 2604 OID 17452)
-- Name: api_document_without_sing id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_document_without_sing ALTER COLUMN id SET DEFAULT nextval('public.api_document_without_sing_id_seq'::regclass);


--
-- TOC entry 4729 (class 2604 OID 17453)
-- Name: api_element_type_config id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_element_type_config ALTER COLUMN id SET DEFAULT nextval('public.api_element_type_config_id_seq'::regclass);


--
-- TOC entry 4730 (class 2604 OID 17454)
-- Name: api_enterprise id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise ALTER COLUMN id SET DEFAULT nextval('public.api_enterprise_id_seq'::regclass);


--
-- TOC entry 4731 (class 2604 OID 17455)
-- Name: api_enterprise_alert id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise_alert ALTER COLUMN id SET DEFAULT nextval('public.api_enterprise_alert_id_seq'::regclass);


--
-- TOC entry 4732 (class 2604 OID 17456)
-- Name: api_enterprise_email_conf id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise_email_conf ALTER COLUMN id SET DEFAULT nextval('public.api_enterprise_email_conf_id_seq'::regclass);


--
-- TOC entry 4733 (class 2604 OID 17457)
-- Name: api_enterprise_event id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise_event ALTER COLUMN id SET DEFAULT nextval('public.api_enterprise_event_id_seq'::regclass);


--
-- TOC entry 4734 (class 2604 OID 17458)
-- Name: api_enterprise_plans id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise_plans ALTER COLUMN id SET DEFAULT nextval('public.api_enterprise_plans_id_seq'::regclass);


--
-- TOC entry 4735 (class 2604 OID 17459)
-- Name: api_enterprise_process_state id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise_process_state ALTER COLUMN id SET DEFAULT nextval('public.api_enterprise_process_state_id_seq'::regclass);


--
-- TOC entry 4736 (class 2604 OID 17460)
-- Name: api_enterprise_processs id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise_processs ALTER COLUMN id SET DEFAULT nextval('public.api_enterprise_processs_id_seq'::regclass);


--
-- TOC entry 4737 (class 2604 OID 17461)
-- Name: api_enterprise_service id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise_service ALTER COLUMN id SET DEFAULT nextval('public.api_enterprise_service_id_seq'::regclass);


--
-- TOC entry 4738 (class 2604 OID 17462)
-- Name: api_env_digital_element id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_digital_element ALTER COLUMN id SET DEFAULT nextval('public.api_env_digital_element_id_seq'::regclass);


--
-- TOC entry 4739 (class 2604 OID 17463)
-- Name: api_env_digital_field id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_digital_field ALTER COLUMN id SET DEFAULT nextval('public.api_env_digital_field_id_seq'::regclass);


--
-- TOC entry 4740 (class 2604 OID 17464)
-- Name: api_env_field_condition id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_field_condition ALTER COLUMN id SET DEFAULT nextval('public.api_env_field_condition_id_seq'::regclass);


--
-- TOC entry 4741 (class 2604 OID 17465)
-- Name: api_env_form_field id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_form_field ALTER COLUMN id SET DEFAULT nextval('public.api_env_form_field_id_seq'::regclass);


--
-- TOC entry 4742 (class 2604 OID 17466)
-- Name: api_env_form_field_parameter id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_form_field_parameter ALTER COLUMN id SET DEFAULT nextval('public.api_env_form_field_parameter_id_seq'::regclass);


--
-- TOC entry 4743 (class 2604 OID 17467)
-- Name: api_env_list_field id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_list_field ALTER COLUMN id SET DEFAULT nextval('public.api_env_list_field_id_seq'::regclass);


--
-- TOC entry 4744 (class 2604 OID 17468)
-- Name: api_env_option_field id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_option_field ALTER COLUMN id SET DEFAULT nextval('public.api_env_option_field_id_seq'::regclass);


--
-- TOC entry 4745 (class 2604 OID 17469)
-- Name: api_env_option_list_field id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_option_list_field ALTER COLUMN id SET DEFAULT nextval('public.api_env_option_list_field_id_seq'::regclass);


--
-- TOC entry 4746 (class 2604 OID 17470)
-- Name: api_env_profile_document id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_profile_document ALTER COLUMN id SET DEFAULT nextval('public.api_env_profile_document_id_seq'::regclass);


--
-- TOC entry 4747 (class 2604 OID 17471)
-- Name: api_env_sign_otp_document id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_sign_otp_document ALTER COLUMN id SET DEFAULT nextval('public.api_env_sign_otp_document_id_seq'::regclass);


--
-- TOC entry 4748 (class 2604 OID 17472)
-- Name: api_env_sign_profile_document id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_sign_profile_document ALTER COLUMN id SET DEFAULT nextval('public.api_env_sign_profile_document_id_seq'::regclass);


--
-- TOC entry 4749 (class 2604 OID 17473)
-- Name: api_env_signed_document id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_signed_document ALTER COLUMN id SET DEFAULT nextval('public.api_env_signed_document_id_seq'::regclass);


--
-- TOC entry 4750 (class 2604 OID 17474)
-- Name: api_env_traceability_user id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_traceability_user ALTER COLUMN id SET DEFAULT nextval('public.api_env_traceability_user_id_seq'::regclass);


--
-- TOC entry 4751 (class 2604 OID 17475)
-- Name: api_envelope_enterprise id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_envelope_enterprise ALTER COLUMN id SET DEFAULT nextval('public.api_envelope_enterprise_id_seq'::regclass);


--
-- TOC entry 4752 (class 2604 OID 17476)
-- Name: api_envelope_user id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_envelope_user ALTER COLUMN id SET DEFAULT nextval('public.api_envelope_user_id_seq'::regclass);


--
-- TOC entry 4753 (class 2604 OID 17477)
-- Name: api_envelope_user_verified id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_envelope_user_verified ALTER COLUMN id SET DEFAULT nextval('public.api_envelope_user_verified_id_seq'::regclass);


--
-- TOC entry 4754 (class 2604 OID 17478)
-- Name: api_envelope_version id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_envelope_version ALTER COLUMN id SET DEFAULT nextval('public.api_envelope_version_id_seq'::regclass);


--
-- TOC entry 4755 (class 2604 OID 17479)
-- Name: api_envelope_version_form id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_envelope_version_form ALTER COLUMN id SET DEFAULT nextval('public.api_envelope_version_form_id_seq'::regclass);


--
-- TOC entry 4756 (class 2604 OID 17480)
-- Name: api_external_user id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_external_user ALTER COLUMN id SET DEFAULT nextval('public.api_external_user_id_seq'::regclass);


--
-- TOC entry 4757 (class 2604 OID 17481)
-- Name: api_field_condition id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_field_condition ALTER COLUMN id SET DEFAULT nextval('public.api_field_condition_id_seq'::regclass);


--
-- TOC entry 4758 (class 2604 OID 17482)
-- Name: api_field_type id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_field_type ALTER COLUMN id SET DEFAULT nextval('public.api_field_type_id_seq'::regclass);


--
-- TOC entry 4759 (class 2604 OID 17483)
-- Name: api_field_user id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_field_user ALTER COLUMN id SET DEFAULT nextval('public.api_field_user_id_seq'::regclass);


--
-- TOC entry 4760 (class 2604 OID 17484)
-- Name: api_field_verified id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_field_verified ALTER COLUMN id SET DEFAULT nextval('public.api_field_verified_id_seq'::regclass);


--
-- TOC entry 4761 (class 2604 OID 17485)
-- Name: api_follow_user id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_follow_user ALTER COLUMN id SET DEFAULT nextval('public.api_follow_user_id_seq'::regclass);


--
-- TOC entry 4762 (class 2604 OID 17486)
-- Name: api_follow_user_offline id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_follow_user_offline ALTER COLUMN id SET DEFAULT nextval('public.api_follow_user_offline_id_seq'::regclass);


--
-- TOC entry 4763 (class 2604 OID 17487)
-- Name: api_form_answer_task id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_answer_task ALTER COLUMN id SET DEFAULT nextval('public.api_form_answer_task_id_seq'::regclass);


--
-- TOC entry 4764 (class 2604 OID 17488)
-- Name: api_form_consecutive id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_consecutive ALTER COLUMN id SET DEFAULT nextval('public.api_form_consecutive_id_seq'::regclass);


--
-- TOC entry 4765 (class 2604 OID 17489)
-- Name: api_form_data_additional id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_data_additional ALTER COLUMN id SET DEFAULT nextval('public.api_form_data_additional_id_seq'::regclass);


--
-- TOC entry 4766 (class 2604 OID 17490)
-- Name: api_form_digital id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_digital ALTER COLUMN id SET DEFAULT nextval('public.api_form_digital_id_seq'::regclass);


--
-- TOC entry 4767 (class 2604 OID 17491)
-- Name: api_form_enterprise id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_enterprise ALTER COLUMN id SET DEFAULT nextval('public.api_form_enterprise_id_seq'::regclass);


--
-- TOC entry 4768 (class 2604 OID 17492)
-- Name: api_form_field id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_field ALTER COLUMN id SET DEFAULT nextval('public.api_form_field_id_seq'::regclass);


--
-- TOC entry 4769 (class 2604 OID 17493)
-- Name: api_form_field_consecutive id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_field_consecutive ALTER COLUMN id SET DEFAULT nextval('public.api_form_field_consecutive_id_seq'::regclass);


--
-- TOC entry 4770 (class 2604 OID 17494)
-- Name: api_form_field_data id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_field_data ALTER COLUMN id SET DEFAULT nextval('public.api_form_field_data_id_seq'::regclass);


--
-- TOC entry 4771 (class 2604 OID 17495)
-- Name: api_form_field_parameter id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_field_parameter ALTER COLUMN id SET DEFAULT nextval('public.api_form_field_parameter_id_seq'::regclass);


--
-- TOC entry 4772 (class 2604 OID 17496)
-- Name: api_form_link id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_link ALTER COLUMN id SET DEFAULT nextval('public.api_form_link_id_seq'::regclass);


--
-- TOC entry 4773 (class 2604 OID 17497)
-- Name: api_form_temporal_digital id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_temporal_digital ALTER COLUMN id SET DEFAULT nextval('public.api_form_temporal_digital_id_seq'::regclass);


--
-- TOC entry 4774 (class 2604 OID 17498)
-- Name: api_form_version id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_version ALTER COLUMN id SET DEFAULT nextval('public.api_form_version_id_seq'::regclass);


--
-- TOC entry 4775 (class 2604 OID 17499)
-- Name: api_geo_portal id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_geo_portal ALTER COLUMN id SET DEFAULT nextval('public.api_geo_portal_id_seq'::regclass);


--
-- TOC entry 4776 (class 2604 OID 17500)
-- Name: api_history_create_share_documents id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_history_create_share_documents ALTER COLUMN id SET DEFAULT nextval('public.api_history_create_share_documents_id_seq'::regclass);


--
-- TOC entry 4777 (class 2604 OID 17501)
-- Name: api_history_plans id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_history_plans ALTER COLUMN id SET DEFAULT nextval('public.api_history_plans_id_seq'::regclass);


--
-- TOC entry 4778 (class 2604 OID 17502)
-- Name: api_home_items id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_home_items ALTER COLUMN id SET DEFAULT nextval('public.api_home_items_id_seq'::regclass);


--
-- TOC entry 4779 (class 2604 OID 17503)
-- Name: api_home_items_user id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_home_items_user ALTER COLUMN id SET DEFAULT nextval('public.api_home_items_user_id_seq'::regclass);


--
-- TOC entry 4780 (class 2604 OID 17504)
-- Name: api_items_plans id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_items_plans ALTER COLUMN id SET DEFAULT nextval('public.api_items_plans_id_seq'::regclass);


--
-- TOC entry 4781 (class 2604 OID 17505)
-- Name: api_landing_form id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_landing_form ALTER COLUMN id SET DEFAULT nextval('public.api_landing_form_id_seq'::regclass);


--
-- TOC entry 4782 (class 2604 OID 17506)
-- Name: api_list_field id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_list_field ALTER COLUMN id SET DEFAULT nextval('public.api_list_field_id_seq'::regclass);


--
-- TOC entry 4783 (class 2604 OID 17507)
-- Name: api_location_enterprise id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_location_enterprise ALTER COLUMN id SET DEFAULT nextval('public.api_location_enterprise_id_seq'::regclass);


--
-- TOC entry 4784 (class 2604 OID 17508)
-- Name: api_logs_form id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_logs_form ALTER COLUMN id SET DEFAULT nextval('public.api_logs_form_id_seq'::regclass);


--
-- TOC entry 4785 (class 2604 OID 17509)
-- Name: api_map_capture id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_map_capture ALTER COLUMN id SET DEFAULT nextval('public.api_map_capture_id_seq'::regclass);


--
-- TOC entry 4786 (class 2604 OID 17510)
-- Name: api_massive_device id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_massive_device ALTER COLUMN id SET DEFAULT nextval('public.api_massive_device_id_seq'::regclass);


--
-- TOC entry 4787 (class 2604 OID 17511)
-- Name: api_massive_errors id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_massive_errors ALTER COLUMN id SET DEFAULT nextval('public.api_massive_errors_id_seq'::regclass);


--
-- TOC entry 4788 (class 2604 OID 17512)
-- Name: api_massive_file id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_massive_file ALTER COLUMN id SET DEFAULT nextval('public.api_massive_file_id_seq'::regclass);


--
-- TOC entry 4789 (class 2604 OID 17513)
-- Name: api_massive_user id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_massive_user ALTER COLUMN id SET DEFAULT nextval('public.api_massive_user_id_seq'::regclass);


--
-- TOC entry 4790 (class 2604 OID 17514)
-- Name: api_massive_zip_pdf id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_massive_zip_pdf ALTER COLUMN id SET DEFAULT nextval('public.api_massive_zip_pdf_id_seq'::regclass);


--
-- TOC entry 4791 (class 2604 OID 17515)
-- Name: api_media_record id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_media_record ALTER COLUMN id SET DEFAULT nextval('public.api_media_record_id_seq'::regclass);


--
-- TOC entry 4792 (class 2604 OID 17516)
-- Name: api_message_user id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_message_user ALTER COLUMN id SET DEFAULT nextval('public.api_message_user_id_seq'::regclass);


--
-- TOC entry 4793 (class 2604 OID 17517)
-- Name: api_neural_network id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_neural_network ALTER COLUMN id SET DEFAULT nextval('public.api_neural_network_id_seq'::regclass);


--
-- TOC entry 4794 (class 2604 OID 17518)
-- Name: api_notification_user id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_notification_user ALTER COLUMN id SET DEFAULT nextval('public.api_notification_user_id_seq'::regclass);


--
-- TOC entry 4795 (class 2604 OID 17519)
-- Name: api_option id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_option ALTER COLUMN id SET DEFAULT nextval('public.api_option_id_seq'::regclass);


--
-- TOC entry 4796 (class 2604 OID 17520)
-- Name: api_option_field id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_option_field ALTER COLUMN id SET DEFAULT nextval('public.api_option_field_id_seq'::regclass);


--
-- TOC entry 4797 (class 2604 OID 17521)
-- Name: api_option_list_field id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_option_list_field ALTER COLUMN id SET DEFAULT nextval('public.api_option_list_field_id_seq'::regclass);


--
-- TOC entry 4799 (class 2604 OID 17522)
-- Name: api_parameter id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_parameter ALTER COLUMN id SET DEFAULT nextval('public.api_parameter_id_seq'::regclass);


--
-- TOC entry 4800 (class 2604 OID 17523)
-- Name: api_parameter_enterprise id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_parameter_enterprise ALTER COLUMN id SET DEFAULT nextval('public.api_parameter_enterprise_id_seq'::regclass);


--
-- TOC entry 4801 (class 2604 OID 17524)
-- Name: api_parameter_validate id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_parameter_validate ALTER COLUMN id SET DEFAULT nextval('public.api_parameter_validate_id_seq'::regclass);


--
-- TOC entry 4802 (class 2604 OID 17525)
-- Name: api_participant_conference id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_participant_conference ALTER COLUMN id SET DEFAULT nextval('public.api_participant_conference_id_seq'::regclass);


--
-- TOC entry 4803 (class 2604 OID 17526)
-- Name: api_permit id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_permit ALTER COLUMN id SET DEFAULT nextval('public.api_permit_id_seq'::regclass);


--
-- TOC entry 4804 (class 2604 OID 17527)
-- Name: api_permit_enterprise id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_permit_enterprise ALTER COLUMN id SET DEFAULT nextval('public.api_permit_enterprise_id_seq'::regclass);


--
-- TOC entry 4805 (class 2604 OID 17528)
-- Name: api_permit_role id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_permit_role ALTER COLUMN id SET DEFAULT nextval('public.api_permit_role_id_seq'::regclass);


--
-- TOC entry 4806 (class 2604 OID 17529)
-- Name: api_plans id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_plans ALTER COLUMN id SET DEFAULT nextval('public.api_plans_id_seq'::regclass);


--
-- TOC entry 4807 (class 2604 OID 17530)
-- Name: api_point_route id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_point_route ALTER COLUMN id SET DEFAULT nextval('public.api_point_route_id_seq'::regclass);


--
-- TOC entry 4808 (class 2604 OID 17531)
-- Name: api_profile id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_profile ALTER COLUMN id SET DEFAULT nextval('public.api_profile_id_seq'::regclass);


--
-- TOC entry 4809 (class 2604 OID 17532)
-- Name: api_profile_document id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_profile_document ALTER COLUMN id SET DEFAULT nextval('public.api_profile_document_id_seq'::regclass);


--
-- TOC entry 4810 (class 2604 OID 17533)
-- Name: api_profile_enterprise id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_profile_enterprise ALTER COLUMN id SET DEFAULT nextval('public.api_profile_enterprise_id_seq'::regclass);


--
-- TOC entry 4811 (class 2604 OID 17534)
-- Name: api_profile_image id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_profile_image ALTER COLUMN id SET DEFAULT nextval('public.api_profile_image_id_seq'::regclass);


--
-- TOC entry 4812 (class 2604 OID 17535)
-- Name: api_profile_record id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_profile_record ALTER COLUMN id SET DEFAULT nextval('public.api_profile_record_id_seq'::regclass);


--
-- TOC entry 4813 (class 2604 OID 17536)
-- Name: api_programming_visits id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_programming_visits ALTER COLUMN id SET DEFAULT nextval('public.api_programming_visits_id_seq'::regclass);


--
-- TOC entry 4814 (class 2604 OID 17537)
-- Name: api_programming_visits_task id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_programming_visits_task ALTER COLUMN id SET DEFAULT nextval('public.api_programming_visits_task_id_seq'::regclass);


--
-- TOC entry 4815 (class 2604 OID 17538)
-- Name: api_project_enterprise id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_project_enterprise ALTER COLUMN id SET DEFAULT nextval('public.api_project_enterprise_id_seq'::regclass);


--
-- TOC entry 4816 (class 2604 OID 17539)
-- Name: api_project_task id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_project_task ALTER COLUMN id SET DEFAULT nextval('public.api_project_task_id_seq'::regclass);


--
-- TOC entry 4817 (class 2604 OID 17540)
-- Name: api_record_conference id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_record_conference ALTER COLUMN id SET DEFAULT nextval('public.api_record_conference_id_seq'::regclass);


--
-- TOC entry 4818 (class 2604 OID 17541)
-- Name: api_region id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_region ALTER COLUMN id SET DEFAULT nextval('public.api_region_id_seq'::regclass);


--
-- TOC entry 4819 (class 2604 OID 17542)
-- Name: api_role id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_role ALTER COLUMN id SET DEFAULT nextval('public.api_role_id_seq'::regclass);


--
-- TOC entry 4820 (class 2604 OID 17543)
-- Name: api_role_enterprise id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_role_enterprise ALTER COLUMN id SET DEFAULT nextval('public.api_role_enterprise_id_seq'::regclass);


--
-- TOC entry 4821 (class 2604 OID 17544)
-- Name: api_role_form id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_role_form ALTER COLUMN id SET DEFAULT nextval('public.api_role_form_id_seq'::regclass);


--
-- TOC entry 4798 (class 2604 OID 17545)
-- Name: api_route id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_route ALTER COLUMN id SET DEFAULT nextval('public.api_route_id_seq'::regclass);


--
-- TOC entry 4822 (class 2604 OID 17546)
-- Name: api_route_enterprise id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_route_enterprise ALTER COLUMN id SET DEFAULT nextval('public.api_route_enterprise_id_seq'::regclass);


--
-- TOC entry 4823 (class 2604 OID 17547)
-- Name: api_send_email id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_send_email ALTER COLUMN id SET DEFAULT nextval('public.api_send_email_id_seq'::regclass);


--
-- TOC entry 4824 (class 2604 OID 17548)
-- Name: api_serial_number id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_serial_number ALTER COLUMN id SET DEFAULT nextval('public.api_serial_number_id_seq'::regclass);


--
-- TOC entry 4825 (class 2604 OID 17549)
-- Name: api_service_detail id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_detail ALTER COLUMN id SET DEFAULT nextval('public.api_service_detail_id_seq'::regclass);


--
-- TOC entry 4826 (class 2604 OID 17550)
-- Name: api_service_location id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_location ALTER COLUMN id SET DEFAULT nextval('public.api_service_location_id_seq'::regclass);


--
-- TOC entry 4827 (class 2604 OID 17551)
-- Name: api_service_plans id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_plans ALTER COLUMN id SET DEFAULT nextval('public.api_service_plans_id_seq'::regclass);


--
-- TOC entry 4828 (class 2604 OID 17552)
-- Name: api_service_score id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_score ALTER COLUMN id SET DEFAULT nextval('public.api_service_score_id_seq'::regclass);


--
-- TOC entry 4829 (class 2604 OID 17553)
-- Name: api_service_score_answer_field id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_score_answer_field ALTER COLUMN id SET DEFAULT nextval('public.api_service_score_answer_field_id_seq'::regclass);


--
-- TOC entry 4830 (class 2604 OID 17554)
-- Name: api_service_trazability id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_trazability ALTER COLUMN id SET DEFAULT nextval('public.api_service_trazability_id_seq'::regclass);


--
-- TOC entry 4831 (class 2604 OID 17555)
-- Name: api_service_user id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_user ALTER COLUMN id SET DEFAULT nextval('public.api_service_user_id_seq'::regclass);


--
-- TOC entry 4832 (class 2604 OID 17556)
-- Name: api_sign_attempts id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_sign_attempts ALTER COLUMN id SET DEFAULT nextval('public.api_sign_attempts_id_seq'::regclass);


--
-- TOC entry 4833 (class 2604 OID 17557)
-- Name: api_sign_email id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_sign_email ALTER COLUMN id SET DEFAULT nextval('public.api_sign_email_id_seq'::regclass);


--
-- TOC entry 4834 (class 2604 OID 17558)
-- Name: api_sign_otp_document id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_sign_otp_document ALTER COLUMN id SET DEFAULT nextval('public.api_sign_otp_document_id_seq'::regclass);


--
-- TOC entry 4835 (class 2604 OID 17559)
-- Name: api_sign_profile_document id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_sign_profile_document ALTER COLUMN id SET DEFAULT nextval('public.api_sign_profile_document_id_seq'::regclass);


--
-- TOC entry 4836 (class 2604 OID 17560)
-- Name: api_sign_service_api id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_sign_service_api ALTER COLUMN id SET DEFAULT nextval('public.api_sign_service_api_id_seq'::regclass);


--
-- TOC entry 4837 (class 2604 OID 17561)
-- Name: api_signed_document id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_signed_document ALTER COLUMN id SET DEFAULT nextval('public.api_signed_document_id_seq'::regclass);


--
-- TOC entry 4838 (class 2604 OID 17562)
-- Name: api_signed_document_consecutive id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_signed_document_consecutive ALTER COLUMN id SET DEFAULT nextval('public.api_signed_document_consecutive_id_seq'::regclass);


--
-- TOC entry 4839 (class 2604 OID 17563)
-- Name: api_sms_token id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_sms_token ALTER COLUMN id SET DEFAULT nextval('public.api_sms_token_id_seq'::regclass);


--
-- TOC entry 4840 (class 2604 OID 17564)
-- Name: api_state_answer id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_state_answer ALTER COLUMN id SET DEFAULT nextval('public.api_state_answer_id_seq'::regclass);


--
-- TOC entry 4841 (class 2604 OID 17565)
-- Name: api_subproject id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_subproject ALTER COLUMN id SET DEFAULT nextval('public.api_subproject_id_seq'::regclass);


--
-- TOC entry 4842 (class 2604 OID 17566)
-- Name: api_subproject_parameters id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_subproject_parameters ALTER COLUMN id SET DEFAULT nextval('public.api_subproject_parameters_id_seq'::regclass);


--
-- TOC entry 4843 (class 2604 OID 17567)
-- Name: api_system_log id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_system_log ALTER COLUMN id SET DEFAULT nextval('public.api_system_log_id_seq'::regclass);


--
-- TOC entry 4844 (class 2604 OID 17568)
-- Name: api_task id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_task ALTER COLUMN id SET DEFAULT nextval('public.api_task_id_seq'::regclass);


--
-- TOC entry 4845 (class 2604 OID 17569)
-- Name: api_temp_massive_zip_file id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_temp_massive_zip_file ALTER COLUMN id SET DEFAULT nextval('public.api_temp_massive_zip_file_id_seq'::regclass);


--
-- TOC entry 4846 (class 2604 OID 17570)
-- Name: api_theme id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_theme ALTER COLUMN id SET DEFAULT nextval('public.api_theme_id_seq'::regclass);


--
-- TOC entry 4847 (class 2604 OID 17571)
-- Name: api_traceability_user id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_traceability_user ALTER COLUMN id SET DEFAULT nextval('public.api_traceability_user_id_seq'::regclass);


--
-- TOC entry 4848 (class 2604 OID 17572)
-- Name: api_trazability_service_api id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_trazability_service_api ALTER COLUMN id SET DEFAULT nextval('public.api_trazability_service_api_id_seq'::regclass);


--
-- TOC entry 4849 (class 2604 OID 17573)
-- Name: api_type_device id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_type_device ALTER COLUMN id SET DEFAULT nextval('public.api_type_device_id_seq'::regclass);


--
-- TOC entry 4850 (class 2604 OID 17574)
-- Name: api_type_identification id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_type_identification ALTER COLUMN id SET DEFAULT nextval('public.api_type_identification_id_seq'::regclass);


--
-- TOC entry 4851 (class 2604 OID 17575)
-- Name: api_unique_answer id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_unique_answer ALTER COLUMN id SET DEFAULT nextval('public.api_unique_answer_id_seq'::regclass);


--
-- TOC entry 4852 (class 2604 OID 17576)
-- Name: api_user_enterprise id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_user_enterprise ALTER COLUMN id SET DEFAULT nextval('public.api_user_enterprise_id_seq'::regclass);


--
-- TOC entry 4853 (class 2604 OID 17577)
-- Name: api_user_form id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_user_form ALTER COLUMN id SET DEFAULT nextval('public.api_user_form_id_seq'::regclass);


--
-- TOC entry 4854 (class 2604 OID 17578)
-- Name: api_user_token_factor_double id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_user_token_factor_double ALTER COLUMN id SET DEFAULT nextval('public.api_user_token_factor_double_id_seq'::regclass);


--
-- TOC entry 4855 (class 2604 OID 17579)
-- Name: api_validate_answer_form id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_validate_answer_form ALTER COLUMN id SET DEFAULT nextval('public.api_validate_answer_form_id_seq'::regclass);


--
-- TOC entry 4856 (class 2604 OID 17580)
-- Name: api_value_parameter id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_value_parameter ALTER COLUMN id SET DEFAULT nextval('public.api_value_parameter_id_seq'::regclass);


--
-- TOC entry 4857 (class 2604 OID 17581)
-- Name: api_variable_plataform id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_variable_plataform ALTER COLUMN id SET DEFAULT nextval('public.api_variable_plataform_id_seq'::regclass);


--
-- TOC entry 4858 (class 2604 OID 17582)
-- Name: api_video_sign_profile_doc id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_video_sign_profile_doc ALTER COLUMN id SET DEFAULT nextval('public.api_video_sign_profile_doc_id_seq'::regclass);


--
-- TOC entry 4859 (class 2604 OID 17583)
-- Name: api_visit_task_answer_form id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_visit_task_answer_form ALTER COLUMN id SET DEFAULT nextval('public.api_visit_task_answer_form_id_seq'::regclass);


--
-- TOC entry 4860 (class 2604 OID 17584)
-- Name: api_zip_errors id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_zip_errors ALTER COLUMN id SET DEFAULT nextval('public.api_zip_errors_id_seq'::regclass);


--
-- TOC entry 4861 (class 2604 OID 17585)
-- Name: auth_group id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.auth_group ALTER COLUMN id SET DEFAULT nextval('public.auth_group_id_seq'::regclass);


--
-- TOC entry 4862 (class 2604 OID 17586)
-- Name: auth_group_permissions id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.auth_group_permissions ALTER COLUMN id SET DEFAULT nextval('public.auth_group_permissions_id_seq'::regclass);


--
-- TOC entry 4863 (class 2604 OID 17587)
-- Name: auth_permission id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.auth_permission ALTER COLUMN id SET DEFAULT nextval('public.auth_permission_id_seq'::regclass);


--
-- TOC entry 4864 (class 2604 OID 17588)
-- Name: auth_user id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.auth_user ALTER COLUMN id SET DEFAULT nextval('public.auth_user_id_seq'::regclass);


--
-- TOC entry 4865 (class 2604 OID 17589)
-- Name: auth_user_groups id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.auth_user_groups ALTER COLUMN id SET DEFAULT nextval('public.auth_user_groups_id_seq'::regclass);


--
-- TOC entry 4866 (class 2604 OID 17590)
-- Name: auth_user_user_permissions id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.auth_user_user_permissions ALTER COLUMN id SET DEFAULT nextval('public.auth_user_user_permissions_id_seq'::regclass);


--
-- TOC entry 4867 (class 2604 OID 17591)
-- Name: django_admin_log id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.django_admin_log ALTER COLUMN id SET DEFAULT nextval('public.django_admin_log_id_seq'::regclass);


--
-- TOC entry 4868 (class 2604 OID 17592)
-- Name: django_content_type id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.django_content_type ALTER COLUMN id SET DEFAULT nextval('public.django_content_type_id_seq'::regclass);


--
-- TOC entry 4869 (class 2604 OID 17593)
-- Name: django_migrations id; Type: DEFAULT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.django_migrations ALTER COLUMN id SET DEFAULT nextval('public.django_migrations_id_seq'::regclass);


--
-- TOC entry 4873 (class 2606 OID 18144)
-- Name: api_address_locality api_address_locality_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_address_locality
    ADD CONSTRAINT api_address_locality_pkey PRIMARY KEY (id);


--
-- TOC entry 4877 (class 2606 OID 18146)
-- Name: api_address_neighborhood api_address_neighborhood_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_address_neighborhood
    ADD CONSTRAINT api_address_neighborhood_pkey PRIMARY KEY (id);


--
-- TOC entry 4880 (class 2606 OID 18148)
-- Name: api_address_order api_address_order_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_address_order
    ADD CONSTRAINT api_address_order_pkey PRIMARY KEY (id);


--
-- TOC entry 4884 (class 2606 OID 18150)
-- Name: api_address_upz api_address_upz_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_address_upz
    ADD CONSTRAINT api_address_upz_pkey PRIMARY KEY (id);


--
-- TOC entry 4886 (class 2606 OID 18152)
-- Name: api_address_zone api_address_zone_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_address_zone
    ADD CONSTRAINT api_address_zone_pkey PRIMARY KEY (id);


--
-- TOC entry 4888 (class 2606 OID 18154)
-- Name: api_ani_lyn_melmac api_ani_lyn_melmac_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_ani_lyn_melmac
    ADD CONSTRAINT api_ani_lyn_melmac_pkey PRIMARY KEY (id);


--
-- TOC entry 4893 (class 2606 OID 18156)
-- Name: api_answer_consecutive api_answer_consecutive_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_consecutive
    ADD CONSTRAINT api_answer_consecutive_pkey PRIMARY KEY (id);


--
-- TOC entry 4901 (class 2606 OID 18158)
-- Name: api_answer_envelope_approve api_answer_envelope_approve_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_envelope_approve
    ADD CONSTRAINT api_answer_envelope_approve_pkey PRIMARY KEY (id);


--
-- TOC entry 4904 (class 2606 OID 18160)
-- Name: api_answer_envelope_checker api_answer_envelope_checker_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_envelope_checker
    ADD CONSTRAINT api_answer_envelope_checker_pkey PRIMARY KEY (id);


--
-- TOC entry 4909 (class 2606 OID 18162)
-- Name: api_answer_envelope_extend api_answer_envelope_extend_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_envelope_extend
    ADD CONSTRAINT api_answer_envelope_extend_pkey PRIMARY KEY (id);


--
-- TOC entry 4913 (class 2606 OID 18164)
-- Name: api_answer_envelope_field api_answer_envelope_field_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_envelope_field
    ADD CONSTRAINT api_answer_envelope_field_pkey PRIMARY KEY (id);


--
-- TOC entry 4897 (class 2606 OID 18166)
-- Name: api_answer_envelope api_answer_envelope_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_envelope
    ADD CONSTRAINT api_answer_envelope_pkey PRIMARY KEY (id);


--
-- TOC entry 4917 (class 2606 OID 18168)
-- Name: api_answer_envelope_user api_answer_envelope_user_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_envelope_user
    ADD CONSTRAINT api_answer_envelope_user_pkey PRIMARY KEY (id);


--
-- TOC entry 4921 (class 2606 OID 18170)
-- Name: api_answer_envelope_verified api_answer_envelope_verified_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_envelope_verified
    ADD CONSTRAINT api_answer_envelope_verified_pkey PRIMARY KEY (id);


--
-- TOC entry 4926 (class 2606 OID 18172)
-- Name: api_answer_field api_answer_field_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_field
    ADD CONSTRAINT api_answer_field_pkey PRIMARY KEY (id);


--
-- TOC entry 4935 (class 2606 OID 18174)
-- Name: api_answer_form_consecutive api_answer_form_consecutive_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_form_consecutive
    ADD CONSTRAINT api_answer_form_consecutive_pkey PRIMARY KEY (id);


--
-- TOC entry 4930 (class 2606 OID 18176)
-- Name: api_answer_form api_answer_form_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_form
    ADD CONSTRAINT api_answer_form_pkey PRIMARY KEY (id);


--
-- TOC entry 4937 (class 2606 OID 18178)
-- Name: api_api_detail api_api_detail_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_api_detail
    ADD CONSTRAINT api_api_detail_pkey PRIMARY KEY (id);


--
-- TOC entry 4941 (class 2606 OID 18180)
-- Name: api_api_packages api_api_packages_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_api_packages
    ADD CONSTRAINT api_api_packages_pkey PRIMARY KEY (id);


--
-- TOC entry 4946 (class 2606 OID 18182)
-- Name: api_api_registry api_api_registry_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_api_registry
    ADD CONSTRAINT api_api_registry_pkey PRIMARY KEY (id);


--
-- TOC entry 4950 (class 2606 OID 18184)
-- Name: api_api_usage api_api_usage_enterprise_id_api_id_936b9d72_uniq; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_api_usage
    ADD CONSTRAINT api_api_usage_enterprise_id_api_id_936b9d72_uniq UNIQUE (enterprise_id, api_id);


--
-- TOC entry 4952 (class 2606 OID 18186)
-- Name: api_api_usage api_api_usage_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_api_usage
    ADD CONSTRAINT api_api_usage_pkey PRIMARY KEY (id);


--
-- TOC entry 4954 (class 2606 OID 18188)
-- Name: api_authentication api_authentication_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_authentication
    ADD CONSTRAINT api_authentication_pkey PRIMARY KEY (id);


--
-- TOC entry 4957 (class 2606 OID 18190)
-- Name: api_authentication_user api_authentication_user_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_authentication_user
    ADD CONSTRAINT api_authentication_user_pkey PRIMARY KEY (id);


--
-- TOC entry 4961 (class 2606 OID 18192)
-- Name: api_category_enterprise api_category_enterprise_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_category_enterprise
    ADD CONSTRAINT api_category_enterprise_pkey PRIMARY KEY (id);


--
-- TOC entry 4964 (class 2606 OID 18194)
-- Name: api_category_user api_category_user_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_category_user
    ADD CONSTRAINT api_category_user_pkey PRIMARY KEY (id);


--
-- TOC entry 4968 (class 2606 OID 18196)
-- Name: api_chat_user api_chat_user_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_chat_user
    ADD CONSTRAINT api_chat_user_pkey PRIMARY KEY (id);


--
-- TOC entry 4972 (class 2606 OID 18198)
-- Name: api_city api_city_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_city
    ADD CONSTRAINT api_city_pkey PRIMARY KEY (id);


--
-- TOC entry 4976 (class 2606 OID 18200)
-- Name: api_conference_enterprise api_conference_enterprise_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_conference_enterprise
    ADD CONSTRAINT api_conference_enterprise_pkey PRIMARY KEY (id);


--
-- TOC entry 4979 (class 2606 OID 18202)
-- Name: api_contact_comm api_contact_comm_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_contact_comm
    ADD CONSTRAINT api_contact_comm_pkey PRIMARY KEY (id);


--
-- TOC entry 4982 (class 2606 OID 18204)
-- Name: api_contact_enterprise api_contact_enterprise_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_contact_enterprise
    ADD CONSTRAINT api_contact_enterprise_pkey PRIMARY KEY (id);


--
-- TOC entry 4984 (class 2606 OID 18206)
-- Name: api_country api_country_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_country
    ADD CONSTRAINT api_country_pkey PRIMARY KEY (id);


--
-- TOC entry 4986 (class 2606 OID 18208)
-- Name: api_data_column api_data_column_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_data_column
    ADD CONSTRAINT api_data_column_pkey PRIMARY KEY (id);


--
-- TOC entry 4989 (class 2606 OID 18210)
-- Name: api_device_enterprise api_device_enterprise_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_device_enterprise
    ADD CONSTRAINT api_device_enterprise_pkey PRIMARY KEY (id);


--
-- TOC entry 4992 (class 2606 OID 18212)
-- Name: api_device_info_movil api_device_info_movil_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_device_info_movil
    ADD CONSTRAINT api_device_info_movil_pkey PRIMARY KEY (id);


--
-- TOC entry 4997 (class 2606 OID 18214)
-- Name: api_device_registry api_device_registry_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_device_registry
    ADD CONSTRAINT api_device_registry_pkey PRIMARY KEY (id);


--
-- TOC entry 5001 (class 2606 OID 18216)
-- Name: api_digital_field api_digital_field_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_digital_field
    ADD CONSTRAINT api_digital_field_pkey PRIMARY KEY (id);


--
-- TOC entry 5006 (class 2606 OID 18218)
-- Name: api_document_identification api_document_identification_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_document_identification
    ADD CONSTRAINT api_document_identification_pkey PRIMARY KEY (id);


--
-- TOC entry 5009 (class 2606 OID 18220)
-- Name: api_document_without_sing api_document_without_sing_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_document_without_sing
    ADD CONSTRAINT api_document_without_sing_pkey PRIMARY KEY (id);


--
-- TOC entry 5011 (class 2606 OID 18222)
-- Name: api_element_type_config api_element_type_config_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_element_type_config
    ADD CONSTRAINT api_element_type_config_pkey PRIMARY KEY (id);


--
-- TOC entry 5020 (class 2606 OID 18224)
-- Name: api_enterprise_alert api_enterprise_alert_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise_alert
    ADD CONSTRAINT api_enterprise_alert_pkey PRIMARY KEY (id);


--
-- TOC entry 5022 (class 2606 OID 18226)
-- Name: api_enterprise_email_conf api_enterprise_email_conf_enterprise_id_key; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise_email_conf
    ADD CONSTRAINT api_enterprise_email_conf_enterprise_id_key UNIQUE (enterprise_id);


--
-- TOC entry 5024 (class 2606 OID 18228)
-- Name: api_enterprise_email_conf api_enterprise_email_conf_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise_email_conf
    ADD CONSTRAINT api_enterprise_email_conf_pkey PRIMARY KEY (id);


--
-- TOC entry 5027 (class 2606 OID 18230)
-- Name: api_enterprise_event api_enterprise_event_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise_event
    ADD CONSTRAINT api_enterprise_event_pkey PRIMARY KEY (id);


--
-- TOC entry 5013 (class 2606 OID 18232)
-- Name: api_enterprise api_enterprise_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise
    ADD CONSTRAINT api_enterprise_pkey PRIMARY KEY (id);


--
-- TOC entry 5030 (class 2606 OID 18234)
-- Name: api_enterprise_plans api_enterprise_plans_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise_plans
    ADD CONSTRAINT api_enterprise_plans_pkey PRIMARY KEY (id);


--
-- TOC entry 5033 (class 2606 OID 18236)
-- Name: api_enterprise_process_state api_enterprise_process_state_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise_process_state
    ADD CONSTRAINT api_enterprise_process_state_pkey PRIMARY KEY (id);


--
-- TOC entry 5037 (class 2606 OID 18238)
-- Name: api_enterprise_processs api_enterprise_processs_enterprise_id_name_bd4e2eaf_uniq; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise_processs
    ADD CONSTRAINT api_enterprise_processs_enterprise_id_name_bd4e2eaf_uniq UNIQUE (enterprise_id, name);


--
-- TOC entry 5039 (class 2606 OID 18240)
-- Name: api_enterprise_processs api_enterprise_processs_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise_processs
    ADD CONSTRAINT api_enterprise_processs_pkey PRIMARY KEY (id);


--
-- TOC entry 5016 (class 2606 OID 18242)
-- Name: api_enterprise api_enterprise_serial_key; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise
    ADD CONSTRAINT api_enterprise_serial_key UNIQUE (serial);


--
-- TOC entry 5043 (class 2606 OID 18244)
-- Name: api_enterprise_service api_enterprise_service_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise_service
    ADD CONSTRAINT api_enterprise_service_pkey PRIMARY KEY (id);


--
-- TOC entry 5048 (class 2606 OID 18246)
-- Name: api_env_digital_element api_env_digital_element_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_digital_element
    ADD CONSTRAINT api_env_digital_element_pkey PRIMARY KEY (id);


--
-- TOC entry 5051 (class 2606 OID 18248)
-- Name: api_env_digital_field api_env_digital_field_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_digital_field
    ADD CONSTRAINT api_env_digital_field_pkey PRIMARY KEY (id);


--
-- TOC entry 5055 (class 2606 OID 18250)
-- Name: api_env_field_condition api_env_field_condition_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_field_condition
    ADD CONSTRAINT api_env_field_condition_pkey PRIMARY KEY (id);


--
-- TOC entry 5063 (class 2606 OID 18252)
-- Name: api_env_form_field_parameter api_env_form_field_parameter_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_form_field_parameter
    ADD CONSTRAINT api_env_form_field_parameter_pkey PRIMARY KEY (id);


--
-- TOC entry 5059 (class 2606 OID 18254)
-- Name: api_env_form_field api_env_form_field_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_form_field
    ADD CONSTRAINT api_env_form_field_pkey PRIMARY KEY (id);


--
-- TOC entry 5067 (class 2606 OID 18256)
-- Name: api_env_list_field api_env_list_field_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_list_field
    ADD CONSTRAINT api_env_list_field_pkey PRIMARY KEY (id);


--
-- TOC entry 5071 (class 2606 OID 18258)
-- Name: api_env_option_field api_env_option_field_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_option_field
    ADD CONSTRAINT api_env_option_field_pkey PRIMARY KEY (id);


--
-- TOC entry 5075 (class 2606 OID 18260)
-- Name: api_env_option_list_field api_env_option_list_field_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_option_list_field
    ADD CONSTRAINT api_env_option_list_field_pkey PRIMARY KEY (id);


--
-- TOC entry 5079 (class 2606 OID 18262)
-- Name: api_env_profile_document api_env_profile_document_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_profile_document
    ADD CONSTRAINT api_env_profile_document_pkey PRIMARY KEY (id);


--
-- TOC entry 5083 (class 2606 OID 18264)
-- Name: api_env_sign_otp_document api_env_sign_otp_document_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_sign_otp_document
    ADD CONSTRAINT api_env_sign_otp_document_pkey PRIMARY KEY (id);


--
-- TOC entry 5086 (class 2606 OID 18266)
-- Name: api_env_sign_profile_document api_env_sign_profile_document_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_sign_profile_document
    ADD CONSTRAINT api_env_sign_profile_document_pkey PRIMARY KEY (id);


--
-- TOC entry 5092 (class 2606 OID 18268)
-- Name: api_env_signed_document api_env_signed_document_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_signed_document
    ADD CONSTRAINT api_env_signed_document_pkey PRIMARY KEY (id);


--
-- TOC entry 5095 (class 2606 OID 18270)
-- Name: api_env_traceability_user api_env_traceability_user_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_traceability_user
    ADD CONSTRAINT api_env_traceability_user_pkey PRIMARY KEY (id);


--
-- TOC entry 5097 (class 2606 OID 18272)
-- Name: api_envelope_enterprise api_envelope_enterprise_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_envelope_enterprise
    ADD CONSTRAINT api_envelope_enterprise_pkey PRIMARY KEY (id);


--
-- TOC entry 5101 (class 2606 OID 18274)
-- Name: api_envelope_user api_envelope_user_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_envelope_user
    ADD CONSTRAINT api_envelope_user_pkey PRIMARY KEY (id);


--
-- TOC entry 5104 (class 2606 OID 18276)
-- Name: api_envelope_user_verified api_envelope_user_verified_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_envelope_user_verified
    ADD CONSTRAINT api_envelope_user_verified_pkey PRIMARY KEY (id);


--
-- TOC entry 5110 (class 2606 OID 18278)
-- Name: api_envelope_version_form api_envelope_version_form_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_envelope_version_form
    ADD CONSTRAINT api_envelope_version_form_pkey PRIMARY KEY (id);


--
-- TOC entry 5107 (class 2606 OID 18280)
-- Name: api_envelope_version api_envelope_version_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_envelope_version
    ADD CONSTRAINT api_envelope_version_pkey PRIMARY KEY (id);


--
-- TOC entry 5112 (class 2606 OID 18282)
-- Name: api_external_user api_external_user_email_phone_ind_phone_en_d0e4785e_uniq; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_external_user
    ADD CONSTRAINT api_external_user_email_phone_ind_phone_en_d0e4785e_uniq UNIQUE (email, phone_ind, phone, enterprise_id);


--
-- TOC entry 5115 (class 2606 OID 18284)
-- Name: api_external_user api_external_user_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_external_user
    ADD CONSTRAINT api_external_user_pkey PRIMARY KEY (id);


--
-- TOC entry 5119 (class 2606 OID 18286)
-- Name: api_field_condition api_field_condition_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_field_condition
    ADD CONSTRAINT api_field_condition_pkey PRIMARY KEY (id);


--
-- TOC entry 5121 (class 2606 OID 18288)
-- Name: api_field_type api_field_type_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_field_type
    ADD CONSTRAINT api_field_type_pkey PRIMARY KEY (id);


--
-- TOC entry 5125 (class 2606 OID 18290)
-- Name: api_field_user api_field_user_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_field_user
    ADD CONSTRAINT api_field_user_pkey PRIMARY KEY (id);


--
-- TOC entry 5129 (class 2606 OID 18292)
-- Name: api_field_verified api_field_verified_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_field_verified
    ADD CONSTRAINT api_field_verified_pkey PRIMARY KEY (id);


--
-- TOC entry 5134 (class 2606 OID 18294)
-- Name: api_follow_user_offline api_follow_user_offline_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_follow_user_offline
    ADD CONSTRAINT api_follow_user_offline_pkey PRIMARY KEY (id);


--
-- TOC entry 5131 (class 2606 OID 18296)
-- Name: api_follow_user api_follow_user_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_follow_user
    ADD CONSTRAINT api_follow_user_pkey PRIMARY KEY (id);


--
-- TOC entry 5138 (class 2606 OID 18298)
-- Name: api_form_answer_task api_form_answer_task_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_answer_task
    ADD CONSTRAINT api_form_answer_task_pkey PRIMARY KEY (id);


--
-- TOC entry 5144 (class 2606 OID 18300)
-- Name: api_form_consecutive api_form_consecutive_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_consecutive
    ADD CONSTRAINT api_form_consecutive_pkey PRIMARY KEY (id);


--
-- TOC entry 5147 (class 2606 OID 18302)
-- Name: api_form_data_additional api_form_data_additional_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_data_additional
    ADD CONSTRAINT api_form_data_additional_pkey PRIMARY KEY (id);


--
-- TOC entry 5150 (class 2606 OID 18304)
-- Name: api_form_digital api_form_digital_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_digital
    ADD CONSTRAINT api_form_digital_pkey PRIMARY KEY (id);


--
-- TOC entry 5153 (class 2606 OID 18306)
-- Name: api_form_enterprise api_form_enterprise_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_enterprise
    ADD CONSTRAINT api_form_enterprise_pkey PRIMARY KEY (id);


--
-- TOC entry 5162 (class 2606 OID 18308)
-- Name: api_form_field_consecutive api_form_field_consecutive_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_field_consecutive
    ADD CONSTRAINT api_form_field_consecutive_pkey PRIMARY KEY (id);


--
-- TOC entry 5165 (class 2606 OID 18310)
-- Name: api_form_field_data api_form_field_data_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_field_data
    ADD CONSTRAINT api_form_field_data_pkey PRIMARY KEY (id);


--
-- TOC entry 5169 (class 2606 OID 18312)
-- Name: api_form_field_parameter api_form_field_parameter_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_field_parameter
    ADD CONSTRAINT api_form_field_parameter_pkey PRIMARY KEY (id);


--
-- TOC entry 5157 (class 2606 OID 18314)
-- Name: api_form_field api_form_field_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_field
    ADD CONSTRAINT api_form_field_pkey PRIMARY KEY (id);


--
-- TOC entry 5172 (class 2606 OID 18316)
-- Name: api_form_link api_form_link_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_link
    ADD CONSTRAINT api_form_link_pkey PRIMARY KEY (id);


--
-- TOC entry 5175 (class 2606 OID 18318)
-- Name: api_form_temporal_digital api_form_temporal_digital_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_temporal_digital
    ADD CONSTRAINT api_form_temporal_digital_pkey PRIMARY KEY (id);


--
-- TOC entry 5179 (class 2606 OID 18320)
-- Name: api_form_version api_form_version_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_version
    ADD CONSTRAINT api_form_version_pkey PRIMARY KEY (id);


--
-- TOC entry 5183 (class 2606 OID 18322)
-- Name: api_geo_portal api_geo_portal_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_geo_portal
    ADD CONSTRAINT api_geo_portal_pkey PRIMARY KEY (id);


--
-- TOC entry 5186 (class 2606 OID 18324)
-- Name: api_history_create_share_documents api_history_create_share_documents_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_history_create_share_documents
    ADD CONSTRAINT api_history_create_share_documents_pkey PRIMARY KEY (id);


--
-- TOC entry 5189 (class 2606 OID 18326)
-- Name: api_history_plans api_history_plans_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_history_plans
    ADD CONSTRAINT api_history_plans_pkey PRIMARY KEY (id);


--
-- TOC entry 5192 (class 2606 OID 18328)
-- Name: api_home_items api_home_items_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_home_items
    ADD CONSTRAINT api_home_items_pkey PRIMARY KEY (id);


--
-- TOC entry 5195 (class 2606 OID 18330)
-- Name: api_home_items_user api_home_items_user_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_home_items_user
    ADD CONSTRAINT api_home_items_user_pkey PRIMARY KEY (id);


--
-- TOC entry 5198 (class 2606 OID 18332)
-- Name: api_items_plans api_items_plans_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_items_plans
    ADD CONSTRAINT api_items_plans_pkey PRIMARY KEY (id);


--
-- TOC entry 5202 (class 2606 OID 18334)
-- Name: api_landing_form api_landing_form_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_landing_form
    ADD CONSTRAINT api_landing_form_pkey PRIMARY KEY (id);


--
-- TOC entry 5206 (class 2606 OID 18336)
-- Name: api_list_field api_list_field_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_list_field
    ADD CONSTRAINT api_list_field_pkey PRIMARY KEY (id);


--
-- TOC entry 5210 (class 2606 OID 18338)
-- Name: api_location_enterprise api_location_enterprise_enterprise_id_address_446636ee_uniq; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_location_enterprise
    ADD CONSTRAINT api_location_enterprise_enterprise_id_address_446636ee_uniq UNIQUE (enterprise_id, address);


--
-- TOC entry 5213 (class 2606 OID 18340)
-- Name: api_location_enterprise api_location_enterprise_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_location_enterprise
    ADD CONSTRAINT api_location_enterprise_pkey PRIMARY KEY (id);


--
-- TOC entry 5215 (class 2606 OID 18342)
-- Name: api_logs_form api_logs_form_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_logs_form
    ADD CONSTRAINT api_logs_form_pkey PRIMARY KEY (id);


--
-- TOC entry 5219 (class 2606 OID 18344)
-- Name: api_map_capture api_map_capture_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_map_capture
    ADD CONSTRAINT api_map_capture_pkey PRIMARY KEY (id);


--
-- TOC entry 5223 (class 2606 OID 18346)
-- Name: api_massive_device api_massive_device_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_massive_device
    ADD CONSTRAINT api_massive_device_pkey PRIMARY KEY (id);


--
-- TOC entry 5226 (class 2606 OID 18348)
-- Name: api_massive_errors api_massive_errors_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_massive_errors
    ADD CONSTRAINT api_massive_errors_pkey PRIMARY KEY (id);


--
-- TOC entry 5229 (class 2606 OID 18350)
-- Name: api_massive_file api_massive_file_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_massive_file
    ADD CONSTRAINT api_massive_file_pkey PRIMARY KEY (id);


--
-- TOC entry 5232 (class 2606 OID 18352)
-- Name: api_massive_user api_massive_user_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_massive_user
    ADD CONSTRAINT api_massive_user_pkey PRIMARY KEY (id);


--
-- TOC entry 5235 (class 2606 OID 18354)
-- Name: api_massive_zip_pdf api_massive_zip_pdf_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_massive_zip_pdf
    ADD CONSTRAINT api_massive_zip_pdf_pkey PRIMARY KEY (id);


--
-- TOC entry 5238 (class 2606 OID 18356)
-- Name: api_media_record api_media_record_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_media_record
    ADD CONSTRAINT api_media_record_pkey PRIMARY KEY (id);


--
-- TOC entry 5242 (class 2606 OID 18358)
-- Name: api_message_user api_message_user_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_message_user
    ADD CONSTRAINT api_message_user_pkey PRIMARY KEY (id);


--
-- TOC entry 5244 (class 2606 OID 18360)
-- Name: api_neural_network api_neural_network_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_neural_network
    ADD CONSTRAINT api_neural_network_pkey PRIMARY KEY (id);


--
-- TOC entry 5247 (class 2606 OID 18362)
-- Name: api_notification_user api_notification_user_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_notification_user
    ADD CONSTRAINT api_notification_user_pkey PRIMARY KEY (id);


--
-- TOC entry 5254 (class 2606 OID 18364)
-- Name: api_option_field api_option_field_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_option_field
    ADD CONSTRAINT api_option_field_pkey PRIMARY KEY (id);


--
-- TOC entry 5258 (class 2606 OID 18366)
-- Name: api_option_list_field api_option_list_field_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_option_list_field
    ADD CONSTRAINT api_option_list_field_pkey PRIMARY KEY (id);


--
-- TOC entry 5250 (class 2606 OID 18368)
-- Name: api_option api_option_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_option
    ADD CONSTRAINT api_option_pkey PRIMARY KEY (id);


--
-- TOC entry 5261 (class 2606 OID 18370)
-- Name: api_route api_order_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_route
    ADD CONSTRAINT api_order_pkey PRIMARY KEY (id);


--
-- TOC entry 5267 (class 2606 OID 18372)
-- Name: api_parameter_enterprise api_parameter_enterprise_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_parameter_enterprise
    ADD CONSTRAINT api_parameter_enterprise_pkey PRIMARY KEY (id);


--
-- TOC entry 5263 (class 2606 OID 18374)
-- Name: api_parameter api_parameter_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_parameter
    ADD CONSTRAINT api_parameter_pkey PRIMARY KEY (id);


--
-- TOC entry 5269 (class 2606 OID 18376)
-- Name: api_parameter_validate api_parameter_validate_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_parameter_validate
    ADD CONSTRAINT api_parameter_validate_pkey PRIMARY KEY (id);


--
-- TOC entry 5272 (class 2606 OID 18378)
-- Name: api_participant_conference api_participant_conference_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_participant_conference
    ADD CONSTRAINT api_participant_conference_pkey PRIMARY KEY (id);


--
-- TOC entry 5279 (class 2606 OID 18380)
-- Name: api_permit_enterprise api_permit_enterprise_enterprise_id_permit_typ_ffda2c3a_uniq; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_permit_enterprise
    ADD CONSTRAINT api_permit_enterprise_enterprise_id_permit_typ_ffda2c3a_uniq UNIQUE (enterprise_id, permit_type_id);


--
-- TOC entry 5282 (class 2606 OID 18382)
-- Name: api_permit_enterprise api_permit_enterprise_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_permit_enterprise
    ADD CONSTRAINT api_permit_enterprise_pkey PRIMARY KEY (id);


--
-- TOC entry 5276 (class 2606 OID 18384)
-- Name: api_permit api_permit_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_permit
    ADD CONSTRAINT api_permit_pkey PRIMARY KEY (id);


--
-- TOC entry 5285 (class 2606 OID 18386)
-- Name: api_permit_role api_permit_role_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_permit_role
    ADD CONSTRAINT api_permit_role_pkey PRIMARY KEY (id);


--
-- TOC entry 5288 (class 2606 OID 18388)
-- Name: api_plans api_plans_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_plans
    ADD CONSTRAINT api_plans_pkey PRIMARY KEY (id);


--
-- TOC entry 5290 (class 2606 OID 18390)
-- Name: api_point_route api_point_route_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_point_route
    ADD CONSTRAINT api_point_route_pkey PRIMARY KEY (id);


--
-- TOC entry 5298 (class 2606 OID 18392)
-- Name: api_profile_document api_profile_document_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_profile_document
    ADD CONSTRAINT api_profile_document_pkey PRIMARY KEY (id);


--
-- TOC entry 5303 (class 2606 OID 18394)
-- Name: api_profile_enterprise api_profile_enterprise_enterprise_id_profile_id_4800bc2a_uniq; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_profile_enterprise
    ADD CONSTRAINT api_profile_enterprise_enterprise_id_profile_id_4800bc2a_uniq UNIQUE (enterprise_id, profile_id);


--
-- TOC entry 5305 (class 2606 OID 18396)
-- Name: api_profile_enterprise api_profile_enterprise_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_profile_enterprise
    ADD CONSTRAINT api_profile_enterprise_pkey PRIMARY KEY (id);


--
-- TOC entry 5309 (class 2606 OID 18398)
-- Name: api_profile_image api_profile_image_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_profile_image
    ADD CONSTRAINT api_profile_image_pkey PRIMARY KEY (id);


--
-- TOC entry 5293 (class 2606 OID 18400)
-- Name: api_profile api_profile_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_profile
    ADD CONSTRAINT api_profile_pkey PRIMARY KEY (id);


--
-- TOC entry 5312 (class 2606 OID 18402)
-- Name: api_profile_record api_profile_record_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_profile_record
    ADD CONSTRAINT api_profile_record_pkey PRIMARY KEY (id);


--
-- TOC entry 5315 (class 2606 OID 18404)
-- Name: api_programming_visits api_programming_visits_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_programming_visits
    ADD CONSTRAINT api_programming_visits_pkey PRIMARY KEY (id);


--
-- TOC entry 5319 (class 2606 OID 18406)
-- Name: api_programming_visits_task api_programming_visits_task_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_programming_visits_task
    ADD CONSTRAINT api_programming_visits_task_pkey PRIMARY KEY (id);


--
-- TOC entry 5324 (class 2606 OID 18408)
-- Name: api_project_enterprise api_project_enterprise_enterprise_id_identifier_3814e915_uniq; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_project_enterprise
    ADD CONSTRAINT api_project_enterprise_enterprise_id_identifier_3814e915_uniq UNIQUE (enterprise_id, identifier);


--
-- TOC entry 5327 (class 2606 OID 18410)
-- Name: api_project_enterprise api_project_enterprise_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_project_enterprise
    ADD CONSTRAINT api_project_enterprise_pkey PRIMARY KEY (id);


--
-- TOC entry 5330 (class 2606 OID 18412)
-- Name: api_project_task api_project_task_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_project_task
    ADD CONSTRAINT api_project_task_pkey PRIMARY KEY (id);


--
-- TOC entry 5333 (class 2606 OID 18414)
-- Name: api_record_conference api_record_conference_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_record_conference
    ADD CONSTRAINT api_record_conference_pkey PRIMARY KEY (id);


--
-- TOC entry 5336 (class 2606 OID 18416)
-- Name: api_region api_region_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_region
    ADD CONSTRAINT api_region_pkey PRIMARY KEY (id);


--
-- TOC entry 5341 (class 2606 OID 18418)
-- Name: api_role_enterprise api_role_enterprise_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_role_enterprise
    ADD CONSTRAINT api_role_enterprise_pkey PRIMARY KEY (id);


--
-- TOC entry 5344 (class 2606 OID 18420)
-- Name: api_role_form api_role_form_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_role_form
    ADD CONSTRAINT api_role_form_pkey PRIMARY KEY (id);


--
-- TOC entry 5338 (class 2606 OID 18422)
-- Name: api_role api_role_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_role
    ADD CONSTRAINT api_role_pkey PRIMARY KEY (id);


--
-- TOC entry 5348 (class 2606 OID 18424)
-- Name: api_route_enterprise api_route_enterprise_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_route_enterprise
    ADD CONSTRAINT api_route_enterprise_pkey PRIMARY KEY (id);


--
-- TOC entry 5351 (class 2606 OID 18426)
-- Name: api_send_email api_send_email_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_send_email
    ADD CONSTRAINT api_send_email_pkey PRIMARY KEY (id);


--
-- TOC entry 5354 (class 2606 OID 18428)
-- Name: api_serial_number api_serial_number_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_serial_number
    ADD CONSTRAINT api_serial_number_pkey PRIMARY KEY (id);


--
-- TOC entry 5357 (class 2606 OID 18430)
-- Name: api_service_detail api_service_detail_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_detail
    ADD CONSTRAINT api_service_detail_pkey PRIMARY KEY (id);


--
-- TOC entry 5366 (class 2606 OID 18432)
-- Name: api_service_location api_service_location_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_location
    ADD CONSTRAINT api_service_location_pkey PRIMARY KEY (id);


--
-- TOC entry 5374 (class 2606 OID 18434)
-- Name: api_service_plans api_service_plans_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_plans
    ADD CONSTRAINT api_service_plans_pkey PRIMARY KEY (id);


--
-- TOC entry 5381 (class 2606 OID 18436)
-- Name: api_service_score_answer_field api_service_score_answer_field_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_score_answer_field
    ADD CONSTRAINT api_service_score_answer_field_pkey PRIMARY KEY (id);


--
-- TOC entry 5377 (class 2606 OID 18438)
-- Name: api_service_score api_service_score_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_score
    ADD CONSTRAINT api_service_score_pkey PRIMARY KEY (id);


--
-- TOC entry 5384 (class 2606 OID 18440)
-- Name: api_service_trazability api_service_trazability_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_trazability
    ADD CONSTRAINT api_service_trazability_pkey PRIMARY KEY (id);


--
-- TOC entry 5389 (class 2606 OID 18442)
-- Name: api_service_user api_service_user_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_user
    ADD CONSTRAINT api_service_user_pkey PRIMARY KEY (id);


--
-- TOC entry 5395 (class 2606 OID 18444)
-- Name: api_sign_attempts api_sign_attempts_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_sign_attempts
    ADD CONSTRAINT api_sign_attempts_pkey PRIMARY KEY (id);


--
-- TOC entry 5398 (class 2606 OID 18446)
-- Name: api_sign_email api_sign_email_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_sign_email
    ADD CONSTRAINT api_sign_email_pkey PRIMARY KEY (id);


--
-- TOC entry 5401 (class 2606 OID 18448)
-- Name: api_sign_otp_document api_sign_otp_document_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_sign_otp_document
    ADD CONSTRAINT api_sign_otp_document_pkey PRIMARY KEY (id);


--
-- TOC entry 5404 (class 2606 OID 18450)
-- Name: api_sign_profile_document api_sign_profile_document_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_sign_profile_document
    ADD CONSTRAINT api_sign_profile_document_pkey PRIMARY KEY (id);


--
-- TOC entry 5407 (class 2606 OID 18452)
-- Name: api_sign_service_api api_sign_service_api_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_sign_service_api
    ADD CONSTRAINT api_sign_service_api_pkey PRIMARY KEY (id);


--
-- TOC entry 5417 (class 2606 OID 18454)
-- Name: api_signed_document_consecutive api_signed_document_consecutive_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_signed_document_consecutive
    ADD CONSTRAINT api_signed_document_consecutive_pkey PRIMARY KEY (id);


--
-- TOC entry 5413 (class 2606 OID 18456)
-- Name: api_signed_document api_signed_document_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_signed_document
    ADD CONSTRAINT api_signed_document_pkey PRIMARY KEY (id);


--
-- TOC entry 5419 (class 2606 OID 18458)
-- Name: api_sms_token api_sms_token_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_sms_token
    ADD CONSTRAINT api_sms_token_pkey PRIMARY KEY (id);


--
-- TOC entry 5422 (class 2606 OID 18460)
-- Name: api_state_answer api_state_answer_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_state_answer
    ADD CONSTRAINT api_state_answer_pkey PRIMARY KEY (id);


--
-- TOC entry 5427 (class 2606 OID 18462)
-- Name: api_subproject_parameters api_subproject_parameters_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_subproject_parameters
    ADD CONSTRAINT api_subproject_parameters_pkey PRIMARY KEY (id);


--
-- TOC entry 5424 (class 2606 OID 18464)
-- Name: api_subproject api_subproject_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_subproject
    ADD CONSTRAINT api_subproject_pkey PRIMARY KEY (id);


--
-- TOC entry 5431 (class 2606 OID 18466)
-- Name: api_system_log api_system_log_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_system_log
    ADD CONSTRAINT api_system_log_pkey PRIMARY KEY (id);


--
-- TOC entry 5433 (class 2606 OID 18468)
-- Name: api_task api_task_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_task
    ADD CONSTRAINT api_task_pkey PRIMARY KEY (id);


--
-- TOC entry 5439 (class 2606 OID 18470)
-- Name: api_temp_massive_zip_file api_temp_massive_zip_file_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_temp_massive_zip_file
    ADD CONSTRAINT api_temp_massive_zip_file_pkey PRIMARY KEY (id);


--
-- TOC entry 5442 (class 2606 OID 18472)
-- Name: api_theme api_theme_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_theme
    ADD CONSTRAINT api_theme_pkey PRIMARY KEY (id);


--
-- TOC entry 5444 (class 2606 OID 18474)
-- Name: api_traceability_user api_traceability_user_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_traceability_user
    ADD CONSTRAINT api_traceability_user_pkey PRIMARY KEY (id);


--
-- TOC entry 5449 (class 2606 OID 18476)
-- Name: api_trazability_service_api api_trazability_service_api_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_trazability_service_api
    ADD CONSTRAINT api_trazability_service_api_pkey PRIMARY KEY (id);


--
-- TOC entry 5452 (class 2606 OID 18478)
-- Name: api_type_device api_type_device_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_type_device
    ADD CONSTRAINT api_type_device_pkey PRIMARY KEY (id);


--
-- TOC entry 5454 (class 2606 OID 18480)
-- Name: api_type_identification api_type_identification_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_type_identification
    ADD CONSTRAINT api_type_identification_pkey PRIMARY KEY (id);


--
-- TOC entry 5457 (class 2606 OID 18482)
-- Name: api_unique_answer api_unique_answer_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_unique_answer
    ADD CONSTRAINT api_unique_answer_pkey PRIMARY KEY (id);


--
-- TOC entry 5460 (class 2606 OID 18484)
-- Name: api_user_enterprise api_user_enterprise_enterprise_id_email_7503ce3c_uniq; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_user_enterprise
    ADD CONSTRAINT api_user_enterprise_enterprise_id_email_7503ce3c_uniq UNIQUE (enterprise_id, email);


--
-- TOC entry 5462 (class 2606 OID 18486)
-- Name: api_user_enterprise api_user_enterprise_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_user_enterprise
    ADD CONSTRAINT api_user_enterprise_pkey PRIMARY KEY (id);


--
-- TOC entry 5469 (class 2606 OID 18488)
-- Name: api_user_form api_user_form_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_user_form
    ADD CONSTRAINT api_user_form_pkey PRIMARY KEY (id);


--
-- TOC entry 5472 (class 2606 OID 18490)
-- Name: api_user_token_factor_double api_user_token_factor_double_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_user_token_factor_double
    ADD CONSTRAINT api_user_token_factor_double_pkey PRIMARY KEY (id);


--
-- TOC entry 5476 (class 2606 OID 18492)
-- Name: api_validate_answer_form api_validate_answer_form_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_validate_answer_form
    ADD CONSTRAINT api_validate_answer_form_pkey PRIMARY KEY (id);


--
-- TOC entry 5479 (class 2606 OID 18494)
-- Name: api_value_parameter api_value_parameter_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_value_parameter
    ADD CONSTRAINT api_value_parameter_pkey PRIMARY KEY (id);


--
-- TOC entry 5481 (class 2606 OID 18496)
-- Name: api_variable_plataform api_variable_plataform_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_variable_plataform
    ADD CONSTRAINT api_variable_plataform_pkey PRIMARY KEY (id);


--
-- TOC entry 5483 (class 2606 OID 18498)
-- Name: api_video_sign_profile_doc api_video_sign_profile_doc_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_video_sign_profile_doc
    ADD CONSTRAINT api_video_sign_profile_doc_pkey PRIMARY KEY (id);


--
-- TOC entry 5487 (class 2606 OID 18500)
-- Name: api_visit_task_answer_form api_visit_task_answer_form_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_visit_task_answer_form
    ADD CONSTRAINT api_visit_task_answer_form_pkey PRIMARY KEY (id);


--
-- TOC entry 5491 (class 2606 OID 18502)
-- Name: api_zip_errors api_zip_errors_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_zip_errors
    ADD CONSTRAINT api_zip_errors_pkey PRIMARY KEY (id);


--
-- TOC entry 5494 (class 2606 OID 18504)
-- Name: auth_group auth_group_name_key; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.auth_group
    ADD CONSTRAINT auth_group_name_key UNIQUE (name);


--
-- TOC entry 5499 (class 2606 OID 18506)
-- Name: auth_group_permissions auth_group_permissions_group_id_permission_id_0cd325b0_uniq; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissions_group_id_permission_id_0cd325b0_uniq UNIQUE (group_id, permission_id);


--
-- TOC entry 5502 (class 2606 OID 18508)
-- Name: auth_group_permissions auth_group_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissions_pkey PRIMARY KEY (id);


--
-- TOC entry 5496 (class 2606 OID 18510)
-- Name: auth_group auth_group_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.auth_group
    ADD CONSTRAINT auth_group_pkey PRIMARY KEY (id);


--
-- TOC entry 5505 (class 2606 OID 18512)
-- Name: auth_permission auth_permission_content_type_id_codename_01ab375a_uniq; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.auth_permission
    ADD CONSTRAINT auth_permission_content_type_id_codename_01ab375a_uniq UNIQUE (content_type_id, codename);


--
-- TOC entry 5507 (class 2606 OID 18514)
-- Name: auth_permission auth_permission_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.auth_permission
    ADD CONSTRAINT auth_permission_pkey PRIMARY KEY (id);


--
-- TOC entry 5515 (class 2606 OID 18516)
-- Name: auth_user_groups auth_user_groups_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.auth_user_groups
    ADD CONSTRAINT auth_user_groups_pkey PRIMARY KEY (id);


--
-- TOC entry 5518 (class 2606 OID 18518)
-- Name: auth_user_groups auth_user_groups_user_id_group_id_94350c0c_uniq; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.auth_user_groups
    ADD CONSTRAINT auth_user_groups_user_id_group_id_94350c0c_uniq UNIQUE (user_id, group_id);


--
-- TOC entry 5509 (class 2606 OID 18520)
-- Name: auth_user auth_user_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.auth_user
    ADD CONSTRAINT auth_user_pkey PRIMARY KEY (id);


--
-- TOC entry 5521 (class 2606 OID 18522)
-- Name: auth_user_user_permissions auth_user_user_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.auth_user_user_permissions
    ADD CONSTRAINT auth_user_user_permissions_pkey PRIMARY KEY (id);


--
-- TOC entry 5524 (class 2606 OID 18524)
-- Name: auth_user_user_permissions auth_user_user_permissions_user_id_permission_id_14a6b632_uniq; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.auth_user_user_permissions
    ADD CONSTRAINT auth_user_user_permissions_user_id_permission_id_14a6b632_uniq UNIQUE (user_id, permission_id);


--
-- TOC entry 5512 (class 2606 OID 18526)
-- Name: auth_user auth_user_username_key; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.auth_user
    ADD CONSTRAINT auth_user_username_key UNIQUE (username);


--
-- TOC entry 5527 (class 2606 OID 18528)
-- Name: authtoken_token authtoken_token_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.authtoken_token
    ADD CONSTRAINT authtoken_token_pkey PRIMARY KEY (key);


--
-- TOC entry 5529 (class 2606 OID 18530)
-- Name: authtoken_token authtoken_token_user_id_key; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.authtoken_token
    ADD CONSTRAINT authtoken_token_user_id_key UNIQUE (user_id);


--
-- TOC entry 5532 (class 2606 OID 18532)
-- Name: django_admin_log django_admin_log_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.django_admin_log
    ADD CONSTRAINT django_admin_log_pkey PRIMARY KEY (id);


--
-- TOC entry 5535 (class 2606 OID 18534)
-- Name: django_content_type django_content_type_app_label_model_76bd3d3b_uniq; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.django_content_type
    ADD CONSTRAINT django_content_type_app_label_model_76bd3d3b_uniq UNIQUE (app_label, model);


--
-- TOC entry 5537 (class 2606 OID 18536)
-- Name: django_content_type django_content_type_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.django_content_type
    ADD CONSTRAINT django_content_type_pkey PRIMARY KEY (id);


--
-- TOC entry 5539 (class 2606 OID 18538)
-- Name: django_migrations django_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.django_migrations
    ADD CONSTRAINT django_migrations_pkey PRIMARY KEY (id);


--
-- TOC entry 5542 (class 2606 OID 18540)
-- Name: django_session django_session_pkey; Type: CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.django_session
    ADD CONSTRAINT django_session_pkey PRIMARY KEY (session_key);


--
-- TOC entry 4871 (class 1259 OID 18541)
-- Name: api_address_locality_city_id_d89ee9e3; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_address_locality_city_id_d89ee9e3 ON public.api_address_locality USING btree (city_id);


--
-- TOC entry 4874 (class 1259 OID 18542)
-- Name: api_address_locality_subzone_id_a3dd7914; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_address_locality_subzone_id_a3dd7914 ON public.api_address_locality USING btree (subzone_id);


--
-- TOC entry 4875 (class 1259 OID 18543)
-- Name: api_address_locality_zone_id_197c9ac1; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_address_locality_zone_id_197c9ac1 ON public.api_address_locality USING btree (zone_id);


--
-- TOC entry 4878 (class 1259 OID 18544)
-- Name: api_address_neighborhood_upz_id_f99d8d43; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_address_neighborhood_upz_id_f99d8d43 ON public.api_address_neighborhood USING btree (upz_id);


--
-- TOC entry 4881 (class 1259 OID 18545)
-- Name: api_address_order_upz_id_bf4163a2; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_address_order_upz_id_bf4163a2 ON public.api_address_order USING btree (upz_id);


--
-- TOC entry 4882 (class 1259 OID 18546)
-- Name: api_address_upz_locality_id_74b48d8e; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_address_upz_locality_id_74b48d8e ON public.api_address_upz USING btree (locality_id);


--
-- TOC entry 4889 (class 1259 OID 18547)
-- Name: api_ani_lyn_melmac_type_identification_id_4290b101; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_ani_lyn_melmac_type_identification_id_4290b101 ON public.api_ani_lyn_melmac USING btree (type_identification_id);


--
-- TOC entry 4890 (class 1259 OID 18548)
-- Name: api_answer_consecutive_created_by_id_58d96a75; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_answer_consecutive_created_by_id_58d96a75 ON public.api_answer_consecutive USING btree (created_by_id);


--
-- TOC entry 4891 (class 1259 OID 18549)
-- Name: api_answer_consecutive_form_consecutive_id_885f572d; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_answer_consecutive_form_consecutive_id_885f572d ON public.api_answer_consecutive USING btree (form_consecutive_id);


--
-- TOC entry 4894 (class 1259 OID 18550)
-- Name: api_answer_consecutive_serial_number_id_9512c06e; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_answer_consecutive_serial_number_id_9512c06e ON public.api_answer_consecutive USING btree (serial_number_id);


--
-- TOC entry 4899 (class 1259 OID 18551)
-- Name: api_answer_envelope_approve_answer_envelope_user_id_7527c67b; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_answer_envelope_approve_answer_envelope_user_id_7527c67b ON public.api_answer_envelope_approve USING btree (answer_envelope_user_id);


--
-- TOC entry 4902 (class 1259 OID 18552)
-- Name: api_answer_envelope_checker_answer_envelope_user_id_19c401cb; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_answer_envelope_checker_answer_envelope_user_id_19c401cb ON public.api_answer_envelope_checker USING btree (answer_envelope_user_id);


--
-- TOC entry 4895 (class 1259 OID 18553)
-- Name: api_answer_envelope_envelope_version_id_e728ebb8; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_answer_envelope_envelope_version_id_e728ebb8 ON public.api_answer_envelope USING btree (envelope_version_id);


--
-- TOC entry 4905 (class 1259 OID 18554)
-- Name: api_answer_envelope_extend_answer_envelope_child_id_fa7de2b8; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_answer_envelope_extend_answer_envelope_child_id_fa7de2b8 ON public.api_answer_envelope_extend USING btree (answer_envelope_child_id);


--
-- TOC entry 4906 (class 1259 OID 18555)
-- Name: api_answer_envelope_extend_answer_envelope_id_bcdecc81; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_answer_envelope_extend_answer_envelope_id_bcdecc81 ON public.api_answer_envelope_extend USING btree (answer_envelope_id);


--
-- TOC entry 4907 (class 1259 OID 18556)
-- Name: api_answer_envelope_extend_external_user_id_85f1c462; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_answer_envelope_extend_external_user_id_85f1c462 ON public.api_answer_envelope_extend USING btree (external_user_id);


--
-- TOC entry 4910 (class 1259 OID 18557)
-- Name: api_answer_envelope_field_answer_envelope_user_id_56b965db; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_answer_envelope_field_answer_envelope_user_id_56b965db ON public.api_answer_envelope_field USING btree (answer_envelope_user_id);


--
-- TOC entry 4911 (class 1259 OID 18558)
-- Name: api_answer_envelope_field_field_user_id_10dd75b7; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_answer_envelope_field_field_user_id_10dd75b7 ON public.api_answer_envelope_field USING btree (field_user_id);


--
-- TOC entry 4898 (class 1259 OID 18559)
-- Name: api_answer_envelope_serial_number_id_cdd9a16c; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_answer_envelope_serial_number_id_cdd9a16c ON public.api_answer_envelope USING btree (serial_number_id);


--
-- TOC entry 4914 (class 1259 OID 18560)
-- Name: api_answer_envelope_user_answer_envelope_id_a09f7e20; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_answer_envelope_user_answer_envelope_id_a09f7e20 ON public.api_answer_envelope_user USING btree (answer_envelope_id);


--
-- TOC entry 4915 (class 1259 OID 18561)
-- Name: api_answer_envelope_user_envelope_user_id_b6cca238; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_answer_envelope_user_envelope_user_id_b6cca238 ON public.api_answer_envelope_user USING btree (envelope_user_id);


--
-- TOC entry 4918 (class 1259 OID 18562)
-- Name: api_answer_envelope_user_user_rol_id_48a73326; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_answer_envelope_user_user_rol_id_48a73326 ON public.api_answer_envelope_user USING btree (user_rol_id);


--
-- TOC entry 4919 (class 1259 OID 18563)
-- Name: api_answer_envelope_verified_answer_envelope_user_id_9ee5fe3b; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_answer_envelope_verified_answer_envelope_user_id_9ee5fe3b ON public.api_answer_envelope_verified USING btree (answer_envelope_user_id);


--
-- TOC entry 4922 (class 1259 OID 18564)
-- Name: api_answer_envelope_verified_type_identification_id_e6ff8924; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_answer_envelope_verified_type_identification_id_e6ff8924 ON public.api_answer_envelope_verified USING btree (type_identification_id);


--
-- TOC entry 4923 (class 1259 OID 18565)
-- Name: api_answer_field_answer_form_id_9d4e4d02; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_answer_field_answer_form_id_9d4e4d02 ON public.api_answer_field USING btree (answer_form_id);


--
-- TOC entry 4924 (class 1259 OID 18566)
-- Name: api_answer_field_form_field_id_ad045504; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_answer_field_form_field_id_ad045504 ON public.api_answer_field USING btree (form_field_id);


--
-- TOC entry 4932 (class 1259 OID 18567)
-- Name: api_answer_form_consecutive_answer_consecutive_id_d915a03b; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_answer_form_consecutive_answer_consecutive_id_d915a03b ON public.api_answer_form_consecutive USING btree (answer_consecutive_id);


--
-- TOC entry 4933 (class 1259 OID 18568)
-- Name: api_answer_form_consecutive_answer_form_id_ea746a54; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_answer_form_consecutive_answer_form_id_ea746a54 ON public.api_answer_form_consecutive USING btree (answer_form_id);


--
-- TOC entry 4927 (class 1259 OID 18569)
-- Name: api_answer_form_created_by_id_a63582e9; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_answer_form_created_by_id_a63582e9 ON public.api_answer_form USING btree (created_by_id);


--
-- TOC entry 4928 (class 1259 OID 18570)
-- Name: api_answer_form_form_enterprise_id_79ce6991; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_answer_form_form_enterprise_id_79ce6991 ON public.api_answer_form USING btree (form_enterprise_id);


--
-- TOC entry 4931 (class 1259 OID 18571)
-- Name: api_answer_form_serial_number_id_301360d1; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_answer_form_serial_number_id_301360d1 ON public.api_answer_form USING btree (serial_number_id);


--
-- TOC entry 4938 (class 1259 OID 18572)
-- Name: api_api_packages_api_id_bad36d65; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_api_packages_api_id_bad36d65 ON public.api_api_packages USING btree (api_id);


--
-- TOC entry 4939 (class 1259 OID 18573)
-- Name: api_api_packages_enterprise_id_d7bd687f; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_api_packages_enterprise_id_d7bd687f ON public.api_api_packages USING btree (enterprise_id);


--
-- TOC entry 4942 (class 1259 OID 18574)
-- Name: api_api_registry_api_id_66a3aaa6; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_api_registry_api_id_66a3aaa6 ON public.api_api_registry USING btree (api_id);


--
-- TOC entry 4943 (class 1259 OID 18575)
-- Name: api_api_registry_consume_pkg_id_16865418; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_api_registry_consume_pkg_id_16865418 ON public.api_api_registry USING btree (consume_pkg_id);


--
-- TOC entry 4944 (class 1259 OID 18576)
-- Name: api_api_registry_enterprise_id_fe4a0e2f; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_api_registry_enterprise_id_fe4a0e2f ON public.api_api_registry USING btree (enterprise_id);


--
-- TOC entry 4947 (class 1259 OID 18577)
-- Name: api_api_usage_api_id_f65b713d; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_api_usage_api_id_f65b713d ON public.api_api_usage USING btree (api_id);


--
-- TOC entry 4948 (class 1259 OID 18578)
-- Name: api_api_usage_enterprise_id_90bcd631; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_api_usage_enterprise_id_90bcd631 ON public.api_api_usage USING btree (enterprise_id);


--
-- TOC entry 4955 (class 1259 OID 18579)
-- Name: api_authentication_user_authentication_id_423a3d50; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_authentication_user_authentication_id_423a3d50 ON public.api_authentication_user USING btree (authentication_id);


--
-- TOC entry 4958 (class 1259 OID 18580)
-- Name: api_authentication_user_user_id_2d9ed714; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_authentication_user_user_id_2d9ed714 ON public.api_authentication_user USING btree (user_id);


--
-- TOC entry 4959 (class 1259 OID 18581)
-- Name: api_category_enterprise_enterprise_id_e9e2bd5b; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_category_enterprise_enterprise_id_e9e2bd5b ON public.api_category_enterprise USING btree (enterprise_id);


--
-- TOC entry 4962 (class 1259 OID 18582)
-- Name: api_category_user_category_enterprise_id_68644823; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_category_user_category_enterprise_id_68644823 ON public.api_category_user USING btree (category_enterprise_id);


--
-- TOC entry 4965 (class 1259 OID 18583)
-- Name: api_category_user_user_id_0af4ad3f; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_category_user_user_id_0af4ad3f ON public.api_category_user USING btree (user_id);


--
-- TOC entry 4966 (class 1259 OID 18584)
-- Name: api_chat_user_from_user_id_c61e3a8a; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_chat_user_from_user_id_c61e3a8a ON public.api_chat_user USING btree (from_user_id);


--
-- TOC entry 4969 (class 1259 OID 18585)
-- Name: api_chat_user_to_user_id_b1f8df85; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_chat_user_to_user_id_b1f8df85 ON public.api_chat_user USING btree (to_user_id);


--
-- TOC entry 4970 (class 1259 OID 18586)
-- Name: api_city_country_id_d6907381; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_city_country_id_d6907381 ON public.api_city USING btree (country_id);


--
-- TOC entry 4973 (class 1259 OID 18587)
-- Name: api_city_region_id_b597829c; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_city_region_id_b597829c ON public.api_city USING btree (region_id);


--
-- TOC entry 4974 (class 1259 OID 18588)
-- Name: api_conference_enterprise_enterprise_id_4a2c075b; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_conference_enterprise_enterprise_id_4a2c075b ON public.api_conference_enterprise USING btree (enterprise_id);


--
-- TOC entry 4977 (class 1259 OID 18589)
-- Name: api_contact_comm_contact_enterprise_id_5067a1db; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_contact_comm_contact_enterprise_id_5067a1db ON public.api_contact_comm USING btree (contact_enterprise_id);


--
-- TOC entry 4980 (class 1259 OID 18590)
-- Name: api_contact_enterprise_enterprise_id_a8dc3905; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_contact_enterprise_enterprise_id_a8dc3905 ON public.api_contact_enterprise USING btree (enterprise_id);


--
-- TOC entry 4987 (class 1259 OID 18591)
-- Name: api_device_enterprise_enterprise_id_bb428d33; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_device_enterprise_enterprise_id_bb428d33 ON public.api_device_enterprise USING btree (enterprise_id);


--
-- TOC entry 4990 (class 1259 OID 18592)
-- Name: api_device_enterprise_type_device_id_dd0c5746; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_device_enterprise_type_device_id_dd0c5746 ON public.api_device_enterprise USING btree (type_device_id);


--
-- TOC entry 4993 (class 1259 OID 18593)
-- Name: api_device_info_movil_user_id_64dbf659; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_device_info_movil_user_id_64dbf659 ON public.api_device_info_movil USING btree (user_id);


--
-- TOC entry 4994 (class 1259 OID 18594)
-- Name: api_device_registry_column_id_14d8fd23; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_device_registry_column_id_14d8fd23 ON public.api_device_registry USING btree (column_id);


--
-- TOC entry 4995 (class 1259 OID 18595)
-- Name: api_device_registry_device_id_b1cc7a22; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_device_registry_device_id_b1cc7a22 ON public.api_device_registry USING btree (device_id);


--
-- TOC entry 4998 (class 1259 OID 18596)
-- Name: api_digital_field_form_digital_id_2c724bce; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_digital_field_form_digital_id_2c724bce ON public.api_digital_field USING btree (form_digital_id);


--
-- TOC entry 4999 (class 1259 OID 18597)
-- Name: api_digital_field_form_field_id_dc71fa48; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_digital_field_form_field_id_dc71fa48 ON public.api_digital_field USING btree (form_field_id);


--
-- TOC entry 5002 (class 1259 OID 18598)
-- Name: api_document_identification_answer_form_id_726ffc88; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_document_identification_answer_form_id_726ffc88 ON public.api_document_identification USING btree (answer_form_id);


--
-- TOC entry 5003 (class 1259 OID 18599)
-- Name: api_document_identification_form_field_id_0ad58e5b; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_document_identification_form_field_id_0ad58e5b ON public.api_document_identification USING btree (form_field_id);


--
-- TOC entry 5004 (class 1259 OID 18600)
-- Name: api_document_identification_form_id_ec91cc3c; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_document_identification_form_id_ec91cc3c ON public.api_document_identification USING btree (form_id);


--
-- TOC entry 5007 (class 1259 OID 18601)
-- Name: api_document_without_sing_answer_form_id_40f92991; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_document_without_sing_answer_form_id_40f92991 ON public.api_document_without_sing USING btree (answer_form_id);


--
-- TOC entry 5018 (class 1259 OID 18602)
-- Name: api_enterprise_alert_enterprise_id_aba50d94; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_enterprise_alert_enterprise_id_aba50d94 ON public.api_enterprise_alert USING btree (enterprise_id);


--
-- TOC entry 5025 (class 1259 OID 18603)
-- Name: api_enterprise_event_enterprise_id_828f6806; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_enterprise_event_enterprise_id_828f6806 ON public.api_enterprise_event USING btree (enterprise_id);


--
-- TOC entry 5028 (class 1259 OID 18604)
-- Name: api_enterprise_plans_enterprise_id_96207113; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_enterprise_plans_enterprise_id_96207113 ON public.api_enterprise_plans USING btree (enterprise_id);


--
-- TOC entry 5031 (class 1259 OID 18605)
-- Name: api_enterprise_process_state_enterprise_id_17c2dc96; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_enterprise_process_state_enterprise_id_17c2dc96 ON public.api_enterprise_process_state USING btree (enterprise_id);


--
-- TOC entry 5034 (class 1259 OID 18606)
-- Name: api_enterprise_process_state_process_id_3df41177; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_enterprise_process_state_process_id_3df41177 ON public.api_enterprise_process_state USING btree (process_id);


--
-- TOC entry 5035 (class 1259 OID 18607)
-- Name: api_enterprise_processs_enterprise_id_66c70f02; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_enterprise_processs_enterprise_id_66c70f02 ON public.api_enterprise_processs USING btree (enterprise_id);


--
-- TOC entry 5014 (class 1259 OID 18608)
-- Name: api_enterprise_serial_babf834c_like; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_enterprise_serial_babf834c_like ON public.api_enterprise USING btree (serial varchar_pattern_ops);


--
-- TOC entry 5040 (class 1259 OID 18609)
-- Name: api_enterprise_service_created_by_id_94e0606b; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_enterprise_service_created_by_id_94e0606b ON public.api_enterprise_service USING btree (created_by_id);


--
-- TOC entry 5041 (class 1259 OID 18610)
-- Name: api_enterprise_service_enterprise_id_f7ce0337; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_enterprise_service_enterprise_id_f7ce0337 ON public.api_enterprise_service USING btree (enterprise_id);


--
-- TOC entry 5044 (class 1259 OID 18611)
-- Name: api_enterprise_service_route_file_id_6c194802; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_enterprise_service_route_file_id_6c194802 ON public.api_enterprise_service USING btree (route_file_id);


--
-- TOC entry 5017 (class 1259 OID 18612)
-- Name: api_enterprise_theme_id_81f43bb6; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_enterprise_theme_id_81f43bb6 ON public.api_enterprise USING btree (theme_id);


--
-- TOC entry 5045 (class 1259 OID 18613)
-- Name: api_env_digital_element_element_type_config_id_d42125f1; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_env_digital_element_element_type_config_id_d42125f1 ON public.api_env_digital_element USING btree (element_type_config_id);


--
-- TOC entry 5046 (class 1259 OID 18614)
-- Name: api_env_digital_element_envelope_version_form_id_c1c4b1a9; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_env_digital_element_envelope_version_form_id_c1c4b1a9 ON public.api_env_digital_element USING btree (envelope_version_form_id);


--
-- TOC entry 5049 (class 1259 OID 18615)
-- Name: api_env_digital_field_env_form_field_id_f470ea40; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_env_digital_field_env_form_field_id_f470ea40 ON public.api_env_digital_field USING btree (env_form_field_id);


--
-- TOC entry 5052 (class 1259 OID 18616)
-- Name: api_env_field_condition_field_father_id_3060f525; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_env_field_condition_field_father_id_3060f525 ON public.api_env_field_condition USING btree (field_father_id);


--
-- TOC entry 5053 (class 1259 OID 18617)
-- Name: api_env_field_condition_field_son_id_0aaeef6d; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_env_field_condition_field_son_id_0aaeef6d ON public.api_env_field_condition USING btree (field_son_id);


--
-- TOC entry 5056 (class 1259 OID 18618)
-- Name: api_env_form_field_envelope_version_form_id_d1b8341e; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_env_form_field_envelope_version_form_id_d1b8341e ON public.api_env_form_field USING btree (envelope_version_form_id);


--
-- TOC entry 5057 (class 1259 OID 18619)
-- Name: api_env_form_field_field_type_id_e5b0fcf6; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_env_form_field_field_type_id_e5b0fcf6 ON public.api_env_form_field USING btree (field_type_id);


--
-- TOC entry 5060 (class 1259 OID 18620)
-- Name: api_env_form_field_parameter_env_form_field_id_87d15774; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_env_form_field_parameter_env_form_field_id_87d15774 ON public.api_env_form_field_parameter USING btree (env_form_field_id);


--
-- TOC entry 5061 (class 1259 OID 18621)
-- Name: api_env_form_field_parameter_parameter_validate_id_826a64aa; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_env_form_field_parameter_parameter_validate_id_826a64aa ON public.api_env_form_field_parameter USING btree (parameter_validate_id);


--
-- TOC entry 5064 (class 1259 OID 18622)
-- Name: api_env_list_field_env_form_field_id_83641dce; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_env_list_field_env_form_field_id_83641dce ON public.api_env_list_field USING btree (env_form_field_id);


--
-- TOC entry 5065 (class 1259 OID 18623)
-- Name: api_env_list_field_field_type_id_5c753dd7; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_env_list_field_field_type_id_5c753dd7 ON public.api_env_list_field USING btree (field_type_id);


--
-- TOC entry 5068 (class 1259 OID 18624)
-- Name: api_env_option_field_env_form_field_id_ec37626b; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_env_option_field_env_form_field_id_ec37626b ON public.api_env_option_field USING btree (env_form_field_id);


--
-- TOC entry 5069 (class 1259 OID 18625)
-- Name: api_env_option_field_option_id_c69f99a7; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_env_option_field_option_id_c69f99a7 ON public.api_env_option_field USING btree (option_id);


--
-- TOC entry 5072 (class 1259 OID 18626)
-- Name: api_env_option_list_field_env_list_field_id_becbb644; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_env_option_list_field_env_list_field_id_becbb644 ON public.api_env_option_list_field USING btree (env_list_field_id);


--
-- TOC entry 5073 (class 1259 OID 18627)
-- Name: api_env_option_list_field_option_id_cbcc87ea; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_env_option_list_field_option_id_cbcc87ea ON public.api_env_option_list_field USING btree (option_id);


--
-- TOC entry 5076 (class 1259 OID 18628)
-- Name: api_env_profile_document_answer_id_dbe7091f; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_env_profile_document_answer_id_dbe7091f ON public.api_env_profile_document USING btree (answer_id);


--
-- TOC entry 5077 (class 1259 OID 18629)
-- Name: api_env_profile_document_enterprise_id_fa2bb68e; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_env_profile_document_enterprise_id_fa2bb68e ON public.api_env_profile_document USING btree (enterprise_id);


--
-- TOC entry 5080 (class 1259 OID 18630)
-- Name: api_env_profile_document_type_identification_id_30cc16eb; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_env_profile_document_type_identification_id_30cc16eb ON public.api_env_profile_document USING btree (type_identification_id);


--
-- TOC entry 5081 (class 1259 OID 18631)
-- Name: api_env_sign_otp_document_answer_id_90f2d073; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_env_sign_otp_document_answer_id_90f2d073 ON public.api_env_sign_otp_document USING btree (answer_id);


--
-- TOC entry 5084 (class 1259 OID 18632)
-- Name: api_env_sign_profile_document_answer_id_d083d1cd; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_env_sign_profile_document_answer_id_d083d1cd ON public.api_env_sign_profile_document USING btree (answer_id);


--
-- TOC entry 5087 (class 1259 OID 18633)
-- Name: api_env_sign_profile_document_profile_id_821f65af; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_env_sign_profile_document_profile_id_821f65af ON public.api_env_sign_profile_document USING btree (profile_id);


--
-- TOC entry 5088 (class 1259 OID 18634)
-- Name: api_env_signed_document_answer_envelope_id_00ab587d; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_env_signed_document_answer_envelope_id_00ab587d ON public.api_env_signed_document USING btree (answer_envelope_id);


--
-- TOC entry 5089 (class 1259 OID 18635)
-- Name: api_env_signed_document_created_by_id_255a3845; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_env_signed_document_created_by_id_255a3845 ON public.api_env_signed_document USING btree (created_by_id);


--
-- TOC entry 5090 (class 1259 OID 18636)
-- Name: api_env_signed_document_envelope_version_form_id_3992f770; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_env_signed_document_envelope_version_form_id_3992f770 ON public.api_env_signed_document USING btree (envelope_version_form_id);


--
-- TOC entry 5093 (class 1259 OID 18637)
-- Name: api_env_traceability_user_envelope_version_id_57bca13e; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_env_traceability_user_envelope_version_id_57bca13e ON public.api_env_traceability_user USING btree (envelope_version_id);


--
-- TOC entry 5098 (class 1259 OID 18638)
-- Name: api_envelope_enterprise_user_id_6aa59dd5; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_envelope_enterprise_user_id_6aa59dd5 ON public.api_envelope_enterprise USING btree (user_id);


--
-- TOC entry 5099 (class 1259 OID 18639)
-- Name: api_envelope_user_envelope_version_id_ecd45916; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_envelope_user_envelope_version_id_ecd45916 ON public.api_envelope_user USING btree (envelope_version_id);


--
-- TOC entry 5102 (class 1259 OID 18640)
-- Name: api_envelope_user_verified_answer_envelope_user_id_74ae09f5; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_envelope_user_verified_answer_envelope_user_id_74ae09f5 ON public.api_envelope_user_verified USING btree (answer_envelope_user_id);


--
-- TOC entry 5105 (class 1259 OID 18641)
-- Name: api_envelope_version_envelope_enterprise_id_4c4d7fb3; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_envelope_version_envelope_enterprise_id_4c4d7fb3 ON public.api_envelope_version USING btree (envelope_enterprise_id);


--
-- TOC entry 5108 (class 1259 OID 18642)
-- Name: api_envelope_version_form_envelope_version_id_56ed7f71; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_envelope_version_form_envelope_version_id_56ed7f71 ON public.api_envelope_version_form USING btree (envelope_version_id);


--
-- TOC entry 5113 (class 1259 OID 18643)
-- Name: api_external_user_enterprise_id_e6585a95; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_external_user_enterprise_id_e6585a95 ON public.api_external_user USING btree (enterprise_id);


--
-- TOC entry 5116 (class 1259 OID 18644)
-- Name: api_field_condition_field_father_id_9bae4343; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_field_condition_field_father_id_9bae4343 ON public.api_field_condition USING btree (field_father_id);


--
-- TOC entry 5117 (class 1259 OID 18645)
-- Name: api_field_condition_field_son_id_0684e87d; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_field_condition_field_son_id_0684e87d ON public.api_field_condition USING btree (field_son_id);


--
-- TOC entry 5122 (class 1259 OID 18646)
-- Name: api_field_user_env_form_field_id_7bc0b72f; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_field_user_env_form_field_id_7bc0b72f ON public.api_field_user USING btree (env_form_field_id);


--
-- TOC entry 5123 (class 1259 OID 18647)
-- Name: api_field_user_envelope_user_id_79b7147a; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_field_user_envelope_user_id_79b7147a ON public.api_field_user USING btree (envelope_user_id);


--
-- TOC entry 5126 (class 1259 OID 18648)
-- Name: api_field_verified_answer_verified_id_a4a357da; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_field_verified_answer_verified_id_a4a357da ON public.api_field_verified USING btree (answer_verified_id);


--
-- TOC entry 5127 (class 1259 OID 18649)
-- Name: api_field_verified_envelope_user_verified_id_2d98f2ab; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_field_verified_envelope_user_verified_id_2d98f2ab ON public.api_field_verified USING btree (envelope_user_verified_id);


--
-- TOC entry 5135 (class 1259 OID 18650)
-- Name: api_follow_user_offline_user_id_351af84b; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_follow_user_offline_user_id_351af84b ON public.api_follow_user_offline USING btree (user_id);


--
-- TOC entry 5132 (class 1259 OID 18651)
-- Name: api_follow_user_user_id_36d5cb8f; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_follow_user_user_id_36d5cb8f ON public.api_follow_user USING btree (user_id);


--
-- TOC entry 5136 (class 1259 OID 18652)
-- Name: api_form_answer_task_Answer_Form_id_8ec4673f; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX "api_form_answer_task_Answer_Form_id_8ec4673f" ON public.api_form_answer_task USING btree ("Answer_Form_id");


--
-- TOC entry 5139 (class 1259 OID 18653)
-- Name: api_form_answer_task_subproject_id_61894018; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_form_answer_task_subproject_id_61894018 ON public.api_form_answer_task USING btree (subproject_id);


--
-- TOC entry 5140 (class 1259 OID 18654)
-- Name: api_form_answer_task_task_id_1727c520; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_form_answer_task_task_id_1727c520 ON public.api_form_answer_task USING btree (task_id);


--
-- TOC entry 5141 (class 1259 OID 18655)
-- Name: api_form_consecutive_form_enterprise_id_20da5ec3; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_form_consecutive_form_enterprise_id_20da5ec3 ON public.api_form_consecutive USING btree (form_enterprise_id);


--
-- TOC entry 5142 (class 1259 OID 18656)
-- Name: api_form_consecutive_form_id_afdad436; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_form_consecutive_form_id_afdad436 ON public.api_form_consecutive USING btree (form_id);


--
-- TOC entry 5145 (class 1259 OID 18657)
-- Name: api_form_data_additional_form_enterprise_id_4d9276fa; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_form_data_additional_form_enterprise_id_4d9276fa ON public.api_form_data_additional USING btree (form_enterprise_id);


--
-- TOC entry 5148 (class 1259 OID 18658)
-- Name: api_form_digital_form_enterprise_id_45c7e3d3; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_form_digital_form_enterprise_id_45c7e3d3 ON public.api_form_digital USING btree (form_enterprise_id);


--
-- TOC entry 5151 (class 1259 OID 18659)
-- Name: api_form_enterprise_enterprise_id_f2bc5581; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_form_enterprise_enterprise_id_f2bc5581 ON public.api_form_enterprise USING btree (enterprise_id);


--
-- TOC entry 5158 (class 1259 OID 18660)
-- Name: api_form_field_consecutive_form_enterprise_id_d5b83083; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_form_field_consecutive_form_enterprise_id_d5b83083 ON public.api_form_field_consecutive USING btree (form_enterprise_id);


--
-- TOC entry 5159 (class 1259 OID 18661)
-- Name: api_form_field_consecutive_form_field_get_id_67a550a7; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_form_field_consecutive_form_field_get_id_67a550a7 ON public.api_form_field_consecutive USING btree (form_field_get_id);


--
-- TOC entry 5160 (class 1259 OID 18662)
-- Name: api_form_field_consecutive_form_field_set_id_87509918; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_form_field_consecutive_form_field_set_id_87509918 ON public.api_form_field_consecutive USING btree (form_field_set_id);


--
-- TOC entry 5163 (class 1259 OID 18663)
-- Name: api_form_field_data_form_field_id_7d595c9b; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_form_field_data_form_field_id_7d595c9b ON public.api_form_field_data USING btree (form_field_id);


--
-- TOC entry 5154 (class 1259 OID 18664)
-- Name: api_form_field_field_type_id_ffc9cd6f; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_form_field_field_type_id_ffc9cd6f ON public.api_form_field USING btree (field_type_id);


--
-- TOC entry 5155 (class 1259 OID 18665)
-- Name: api_form_field_form_enterprise_id_f1d7b49b; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_form_field_form_enterprise_id_f1d7b49b ON public.api_form_field USING btree (form_enterprise_id);


--
-- TOC entry 5166 (class 1259 OID 18666)
-- Name: api_form_field_parameter_form_field_id_65b59f41; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_form_field_parameter_form_field_id_65b59f41 ON public.api_form_field_parameter USING btree (form_field_id);


--
-- TOC entry 5167 (class 1259 OID 18667)
-- Name: api_form_field_parameter_parameter_validate_id_83d5e835; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_form_field_parameter_parameter_validate_id_83d5e835 ON public.api_form_field_parameter USING btree (parameter_validate_id);


--
-- TOC entry 5170 (class 1259 OID 18668)
-- Name: api_form_link_form_enterprise_id_00b70158; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_form_link_form_enterprise_id_00b70158 ON public.api_form_link USING btree (form_enterprise_id);


--
-- TOC entry 5173 (class 1259 OID 18669)
-- Name: api_form_link_process_state_id_d7c1c2e3; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_form_link_process_state_id_d7c1c2e3 ON public.api_form_link USING btree (process_state_id);


--
-- TOC entry 5176 (class 1259 OID 18670)
-- Name: api_form_temporal_digital_user_id_9cc2484e; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_form_temporal_digital_user_id_9cc2484e ON public.api_form_temporal_digital USING btree (user_id);


--
-- TOC entry 5177 (class 1259 OID 18671)
-- Name: api_form_version_form_enterprise_id_4ed2c673; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_form_version_form_enterprise_id_4ed2c673 ON public.api_form_version USING btree (form_enterprise_id);


--
-- TOC entry 5180 (class 1259 OID 18672)
-- Name: api_geo_portal_created_by_id_6932969a; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_geo_portal_created_by_id_6932969a ON public.api_geo_portal USING btree (created_by_id);


--
-- TOC entry 5181 (class 1259 OID 18673)
-- Name: api_geo_portal_massive_file_id_8d37d180; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_geo_portal_massive_file_id_8d37d180 ON public.api_geo_portal USING btree (massive_file_id);


--
-- TOC entry 5184 (class 1259 OID 18674)
-- Name: api_history_create_share_documents_enterprise_id_995de021; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_history_create_share_documents_enterprise_id_995de021 ON public.api_history_create_share_documents USING btree (enterprise_id);


--
-- TOC entry 5187 (class 1259 OID 18675)
-- Name: api_history_plans_enterprise_id_37770f10; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_history_plans_enterprise_id_37770f10 ON public.api_history_plans USING btree (enterprise_id);


--
-- TOC entry 5190 (class 1259 OID 18676)
-- Name: api_history_plans_plan_id_4070c493; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_history_plans_plan_id_4070c493 ON public.api_history_plans USING btree (plan_id);


--
-- TOC entry 5193 (class 1259 OID 18677)
-- Name: api_home_items_user_home_item_id_08f59c09; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_home_items_user_home_item_id_08f59c09 ON public.api_home_items_user USING btree (home_item_id);


--
-- TOC entry 5196 (class 1259 OID 18678)
-- Name: api_home_items_user_user_id_8c117a67; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_home_items_user_user_id_8c117a67 ON public.api_home_items_user USING btree (user_id);


--
-- TOC entry 5199 (class 1259 OID 18679)
-- Name: api_items_plans_plan_id_f0cfa745; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_items_plans_plan_id_f0cfa745 ON public.api_items_plans USING btree (plan_id);


--
-- TOC entry 5200 (class 1259 OID 18680)
-- Name: api_items_plans_service_id_04ecbc8c; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_items_plans_service_id_04ecbc8c ON public.api_items_plans USING btree (service_id);


--
-- TOC entry 5203 (class 1259 OID 18681)
-- Name: api_list_field_field_type_id_f45233a2; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_list_field_field_type_id_f45233a2 ON public.api_list_field USING btree (field_type_id);


--
-- TOC entry 5204 (class 1259 OID 18682)
-- Name: api_list_field_form_field_id_b0f9a4dd; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_list_field_form_field_id_b0f9a4dd ON public.api_list_field USING btree (form_field_id);


--
-- TOC entry 5207 (class 1259 OID 18683)
-- Name: api_location_enterprise_city_id_386baf16; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_location_enterprise_city_id_386baf16 ON public.api_location_enterprise USING btree (city_id);


--
-- TOC entry 5208 (class 1259 OID 18684)
-- Name: api_location_enterprise_country_id_50a0f7cd; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_location_enterprise_country_id_50a0f7cd ON public.api_location_enterprise USING btree (country_id);


--
-- TOC entry 5211 (class 1259 OID 18685)
-- Name: api_location_enterprise_enterprise_id_e4b3474a; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_location_enterprise_enterprise_id_e4b3474a ON public.api_location_enterprise USING btree (enterprise_id);


--
-- TOC entry 5216 (class 1259 OID 18686)
-- Name: api_logs_form_user_id_b976e5c1; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_logs_form_user_id_b976e5c1 ON public.api_logs_form USING btree (user_id);


--
-- TOC entry 5217 (class 1259 OID 18687)
-- Name: api_map_capture_created_by_id_7f81e912; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_map_capture_created_by_id_7f81e912 ON public.api_map_capture USING btree (created_by_id);


--
-- TOC entry 5220 (class 1259 OID 18688)
-- Name: api_massive_device_device_id_2b5f9d5c; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_massive_device_device_id_2b5f9d5c ON public.api_massive_device USING btree (device_id);


--
-- TOC entry 5221 (class 1259 OID 18689)
-- Name: api_massive_device_massive_file_id_0f0d0f01; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_massive_device_massive_file_id_0f0d0f01 ON public.api_massive_device USING btree (massive_file_id);


--
-- TOC entry 5224 (class 1259 OID 18690)
-- Name: api_massive_errors_massive_user_file_id_e954fd14; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_massive_errors_massive_user_file_id_e954fd14 ON public.api_massive_errors USING btree (massive_file_id);


--
-- TOC entry 5227 (class 1259 OID 18691)
-- Name: api_massive_file_enterprise_id_df3114bc; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_massive_file_enterprise_id_df3114bc ON public.api_massive_file USING btree (enterprise_id);


--
-- TOC entry 5230 (class 1259 OID 18692)
-- Name: api_massive_user_massive_file_id_809b28e1; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_massive_user_massive_file_id_809b28e1 ON public.api_massive_user USING btree (massive_file_id);


--
-- TOC entry 5233 (class 1259 OID 18693)
-- Name: api_massive_user_user_id_9055afd8; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_massive_user_user_id_9055afd8 ON public.api_massive_user USING btree (user_id);


--
-- TOC entry 5236 (class 1259 OID 18694)
-- Name: api_massive_zip_pdf_user_id_62287922; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_massive_zip_pdf_user_id_62287922 ON public.api_massive_zip_pdf USING btree (user_id);


--
-- TOC entry 5239 (class 1259 OID 18695)
-- Name: api_media_record_record_conference_id_a686e711; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_media_record_record_conference_id_a686e711 ON public.api_media_record USING btree (record_conference_id);


--
-- TOC entry 5240 (class 1259 OID 18696)
-- Name: api_message_user_envelope_user_id_1e1acecc; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_message_user_envelope_user_id_1e1acecc ON public.api_message_user USING btree (envelope_user_id);


--
-- TOC entry 5245 (class 1259 OID 18697)
-- Name: api_neural_network_user_id_b15f73d9; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_neural_network_user_id_b15f73d9 ON public.api_neural_network USING btree (user_id);


--
-- TOC entry 5248 (class 1259 OID 18698)
-- Name: api_notification_user_user_id_f2e73e00; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_notification_user_user_id_f2e73e00 ON public.api_notification_user USING btree (user_id);


--
-- TOC entry 5251 (class 1259 OID 18699)
-- Name: api_option_field_form_field_id_51392cfa; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_option_field_form_field_id_51392cfa ON public.api_option_field USING btree (form_field_id);


--
-- TOC entry 5252 (class 1259 OID 18700)
-- Name: api_option_field_option_id_edfb87f4; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_option_field_option_id_edfb87f4 ON public.api_option_field USING btree (option_id);


--
-- TOC entry 5255 (class 1259 OID 18701)
-- Name: api_option_list_field_list_field_id_2f8517b5; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_option_list_field_list_field_id_2f8517b5 ON public.api_option_list_field USING btree (list_field_id);


--
-- TOC entry 5256 (class 1259 OID 18702)
-- Name: api_option_list_field_option_id_f8234291; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_option_list_field_option_id_f8234291 ON public.api_option_list_field USING btree (option_id);


--
-- TOC entry 5259 (class 1259 OID 18703)
-- Name: api_order_massive_file_id_c6b5a6d4; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_order_massive_file_id_c6b5a6d4 ON public.api_route USING btree (massive_file_id);


--
-- TOC entry 5264 (class 1259 OID 18704)
-- Name: api_parameter_enterprise_enterprise_id_ae94c3da; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_parameter_enterprise_enterprise_id_ae94c3da ON public.api_parameter_enterprise USING btree (enterprise_id);


--
-- TOC entry 5265 (class 1259 OID 18705)
-- Name: api_parameter_enterprise_parameter_id_5518d183; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_parameter_enterprise_parameter_id_5518d183 ON public.api_parameter_enterprise USING btree (parameter_id);


--
-- TOC entry 5270 (class 1259 OID 18706)
-- Name: api_participant_conference_conference_enterprise_id_4616b7eb; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_participant_conference_conference_enterprise_id_4616b7eb ON public.api_participant_conference USING btree (conference_enterprise_id);


--
-- TOC entry 5273 (class 1259 OID 18707)
-- Name: api_participant_conference_user_id_c5a8aa06; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_participant_conference_user_id_c5a8aa06 ON public.api_participant_conference USING btree (user_id);


--
-- TOC entry 5274 (class 1259 OID 18708)
-- Name: api_permit_auth_permission_id_213dd6d3; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_permit_auth_permission_id_213dd6d3 ON public.api_permit USING btree (auth_permission_id);


--
-- TOC entry 5277 (class 1259 OID 18709)
-- Name: api_permit_enterprise_enterprise_id_d9df4a08; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_permit_enterprise_enterprise_id_d9df4a08 ON public.api_permit_enterprise USING btree (enterprise_id);


--
-- TOC entry 5280 (class 1259 OID 18710)
-- Name: api_permit_enterprise_permit_type_id_07298220; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_permit_enterprise_permit_type_id_07298220 ON public.api_permit_enterprise USING btree (permit_type_id);


--
-- TOC entry 5283 (class 1259 OID 18711)
-- Name: api_permit_role_permit_id_f9e9543f; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_permit_role_permit_id_f9e9543f ON public.api_permit_role USING btree (permit_id);


--
-- TOC entry 5286 (class 1259 OID 18712)
-- Name: api_permit_role_role_enterprise_id_a1615c47; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_permit_role_role_enterprise_id_a1615c47 ON public.api_permit_role USING btree (role_enterprise_id);


--
-- TOC entry 5291 (class 1259 OID 18713)
-- Name: api_point_route_route_enterprise_id_72fa04d4; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_point_route_route_enterprise_id_72fa04d4 ON public.api_point_route USING btree (route_enterprise_id);


--
-- TOC entry 5295 (class 1259 OID 18714)
-- Name: api_profile_document_answer_id_id_20f2c88f; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_profile_document_answer_id_id_20f2c88f ON public.api_profile_document USING btree (answer_id);


--
-- TOC entry 5296 (class 1259 OID 18715)
-- Name: api_profile_document_enterprise_id_4237044e; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_profile_document_enterprise_id_4237044e ON public.api_profile_document USING btree (enterprise_id);


--
-- TOC entry 5299 (class 1259 OID 18716)
-- Name: api_profile_document_type_identification_id_a2b1b8d7; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_profile_document_type_identification_id_a2b1b8d7 ON public.api_profile_document USING btree (type_identification_id);


--
-- TOC entry 5300 (class 1259 OID 18717)
-- Name: api_profile_document_user_id_3d1ff5bb; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_profile_document_user_id_3d1ff5bb ON public.api_profile_document USING btree (user_id);


--
-- TOC entry 5301 (class 1259 OID 18718)
-- Name: api_profile_enterprise_enterprise_id_6e12e1fe; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_profile_enterprise_enterprise_id_6e12e1fe ON public.api_profile_enterprise USING btree (enterprise_id);


--
-- TOC entry 5306 (class 1259 OID 18719)
-- Name: api_profile_enterprise_profile_id_5ad7b852; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_profile_enterprise_profile_id_5ad7b852 ON public.api_profile_enterprise USING btree (profile_id);


--
-- TOC entry 5307 (class 1259 OID 18720)
-- Name: api_profile_enterprise_user_id_2980a9db; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_profile_enterprise_user_id_2980a9db ON public.api_profile_enterprise USING btree (user_id);


--
-- TOC entry 5310 (class 1259 OID 18721)
-- Name: api_profile_image_profile_id_6eefa3e3; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_profile_image_profile_id_6eefa3e3 ON public.api_profile_image USING btree (profile_id);


--
-- TOC entry 5313 (class 1259 OID 18722)
-- Name: api_profile_record_profile_id_f468f516; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_profile_record_profile_id_f468f516 ON public.api_profile_record USING btree (profile_id);


--
-- TOC entry 5294 (class 1259 OID 18723)
-- Name: api_profile_type_identification_id_da759f6f; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_profile_type_identification_id_da759f6f ON public.api_profile USING btree (type_identification_id);


--
-- TOC entry 5316 (class 1259 OID 18724)
-- Name: api_programming_visits_subproject_id_0411f4ac; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_programming_visits_subproject_id_0411f4ac ON public.api_programming_visits USING btree (subproject_id);


--
-- TOC entry 5320 (class 1259 OID 18725)
-- Name: api_programming_visits_task_programming_visits_id_1509f27c; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_programming_visits_task_programming_visits_id_1509f27c ON public.api_programming_visits_task USING btree (programming_visits_id);


--
-- TOC entry 5321 (class 1259 OID 18726)
-- Name: api_programming_visits_task_task_id_859f4eb6; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_programming_visits_task_task_id_859f4eb6 ON public.api_programming_visits_task USING btree (task_id);


--
-- TOC entry 5317 (class 1259 OID 18727)
-- Name: api_programming_visits_user_id_4a3416c4; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_programming_visits_user_id_4a3416c4 ON public.api_programming_visits USING btree (user_id);


--
-- TOC entry 5322 (class 1259 OID 18728)
-- Name: api_project_enterprise_enterprise_id_afda2cb1; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_project_enterprise_enterprise_id_afda2cb1 ON public.api_project_enterprise USING btree (enterprise_id);


--
-- TOC entry 5325 (class 1259 OID 18729)
-- Name: api_project_enterprise_form_id_2678213e; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_project_enterprise_form_id_2678213e ON public.api_project_enterprise USING btree (form_id);


--
-- TOC entry 5328 (class 1259 OID 18730)
-- Name: api_project_task_enterprise_id_82ea6ac1; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_project_task_enterprise_id_82ea6ac1 ON public.api_project_task USING btree (enterprise_id);


--
-- TOC entry 5331 (class 1259 OID 18731)
-- Name: api_record_conference_conference_enterprise_id_a1f04dcc; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_record_conference_conference_enterprise_id_a1f04dcc ON public.api_record_conference USING btree (conference_enterprise_id);


--
-- TOC entry 5334 (class 1259 OID 18732)
-- Name: api_region_country_id_c6fafc9b; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_region_country_id_c6fafc9b ON public.api_region USING btree (country_id);


--
-- TOC entry 5339 (class 1259 OID 18733)
-- Name: api_role_enterprise_enterprise_id_5001a4a3; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_role_enterprise_enterprise_id_5001a4a3 ON public.api_role_enterprise USING btree (enterprise_id);


--
-- TOC entry 5342 (class 1259 OID 18734)
-- Name: api_role_form_form_enterprise_id_5a8239d4; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_role_form_form_enterprise_id_5a8239d4 ON public.api_role_form USING btree (form_enterprise_id);


--
-- TOC entry 5345 (class 1259 OID 18735)
-- Name: api_role_form_role_id_65c1c29c; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_role_form_role_id_65c1c29c ON public.api_role_form USING btree (role_id);


--
-- TOC entry 5346 (class 1259 OID 18736)
-- Name: api_route_enterprise_enterprise_id_59d3323e; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_route_enterprise_enterprise_id_59d3323e ON public.api_route_enterprise USING btree (enterprise_id);


--
-- TOC entry 5349 (class 1259 OID 18737)
-- Name: api_send_email_Answer_Form_id_103eeb70; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX "api_send_email_Answer_Form_id_103eeb70" ON public.api_send_email USING btree ("Answer_Form_id");


--
-- TOC entry 5352 (class 1259 OID 18738)
-- Name: api_serial_number_enterprise_id_f88bb065; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_serial_number_enterprise_id_f88bb065 ON public.api_serial_number USING btree (enterprise_id);


--
-- TOC entry 5355 (class 1259 OID 18739)
-- Name: api_service_detail_initial_position_id_70b7b3fa; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_service_detail_initial_position_id_70b7b3fa ON public.api_service_detail USING btree (initial_position_id);


--
-- TOC entry 5358 (class 1259 OID 18742)
-- Name: api_service_detail_process_state_id_096f4614; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_service_detail_process_state_id_096f4614 ON public.api_service_detail USING btree (process_state_id);


--
-- TOC entry 5359 (class 1259 OID 18743)
-- Name: api_service_detail_service_id_2ca7c7d5; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_service_detail_service_id_2ca7c7d5 ON public.api_service_detail USING btree (service_id);


--
-- TOC entry 5360 (class 1259 OID 18744)
-- Name: api_service_location_answer_form_id_0b8aba41; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_service_location_answer_form_id_0b8aba41 ON public.api_service_location USING btree (answer_form_id);


--
-- TOC entry 5361 (class 1259 OID 18745)
-- Name: api_service_location_city_id_4adb5111; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_service_location_city_id_4adb5111 ON public.api_service_location USING btree (city_id);


--
-- TOC entry 5362 (class 1259 OID 18746)
-- Name: api_service_location_country_id_1d928003; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_service_location_country_id_1d928003 ON public.api_service_location USING btree (country_id);


--
-- TOC entry 5363 (class 1259 OID 18747)
-- Name: api_service_location_locality_id_2f008f5e; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_service_location_locality_id_2f008f5e ON public.api_service_location USING btree (locality_id);


--
-- TOC entry 5364 (class 1259 OID 18750)
-- Name: api_service_location_neighborhood_id_4e88e6d2; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_service_location_neighborhood_id_4e88e6d2 ON public.api_service_location USING btree (neighborhood_id);


--
-- TOC entry 5367 (class 1259 OID 18751)
-- Name: api_service_location_process_state_id_542c2fe9; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_service_location_process_state_id_542c2fe9 ON public.api_service_location USING btree (process_state_id);


--
-- TOC entry 5368 (class 1259 OID 18756)
-- Name: api_service_location_project_id_49b58b46; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_service_location_project_id_49b58b46 ON public.api_service_location USING btree (project_id);


--
-- TOC entry 5369 (class 1259 OID 18757)
-- Name: api_service_location_region_id_88fd1c29; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_service_location_region_id_88fd1c29 ON public.api_service_location USING btree (region_id);


--
-- TOC entry 5370 (class 1259 OID 18758)
-- Name: api_service_location_route_file_id_84e5c386; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_service_location_route_file_id_84e5c386 ON public.api_service_location USING btree (route_file_id);


--
-- TOC entry 5371 (class 1259 OID 18759)
-- Name: api_service_location_service_id_20bed50d; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_service_location_service_id_20bed50d ON public.api_service_location USING btree (service_id);


--
-- TOC entry 5372 (class 1259 OID 18760)
-- Name: api_service_location_upz_id_03004105; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_service_location_upz_id_03004105 ON public.api_service_location USING btree (upz_id);


--
-- TOC entry 5379 (class 1259 OID 18761)
-- Name: api_service_score_answer_field_answer_field_id_9798ce50; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_service_score_answer_field_answer_field_id_9798ce50 ON public.api_service_score_answer_field USING btree (answer_field_id);


--
-- TOC entry 5382 (class 1259 OID 18762)
-- Name: api_service_score_answer_field_profile_id_ae3bc13d; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_service_score_answer_field_profile_id_ae3bc13d ON public.api_service_score_answer_field USING btree (profile_id);


--
-- TOC entry 5375 (class 1259 OID 18763)
-- Name: api_service_score_enterprise_id_97651df1; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_service_score_enterprise_id_97651df1 ON public.api_service_score USING btree (enterprise_id);


--
-- TOC entry 5378 (class 1259 OID 18764)
-- Name: api_service_score_user_id_b010d7a6; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_service_score_user_id_b010d7a6 ON public.api_service_score USING btree (user_id);


--
-- TOC entry 5385 (class 1259 OID 18765)
-- Name: api_service_trazability_process_id_75ede4e2; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_service_trazability_process_id_75ede4e2 ON public.api_service_trazability USING btree (process_id);


--
-- TOC entry 5386 (class 1259 OID 18766)
-- Name: api_service_trazability_process_state_id_ff71004c; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_service_trazability_process_state_id_ff71004c ON public.api_service_trazability USING btree (process_state_id);


--
-- TOC entry 5387 (class 1259 OID 18767)
-- Name: api_service_user_initial_address_id_21e3273c; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_service_user_initial_address_id_21e3273c ON public.api_service_user USING btree (service_id);


--
-- TOC entry 5390 (class 1259 OID 18768)
-- Name: api_service_user_process_state_id_12fa0720; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_service_user_process_state_id_12fa0720 ON public.api_service_user USING btree (process_state_id);


--
-- TOC entry 5391 (class 1259 OID 18769)
-- Name: api_service_user_user_id_a0d18d09; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_service_user_user_id_a0d18d09 ON public.api_service_user USING btree (user_id);


--
-- TOC entry 5392 (class 1259 OID 18770)
-- Name: api_sign_attempts_enterprise_id_46661e16; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_sign_attempts_enterprise_id_46661e16 ON public.api_sign_attempts USING btree (enterprise_id);


--
-- TOC entry 5393 (class 1259 OID 18771)
-- Name: api_sign_attempts_field_type_id_b06f5f1d; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_sign_attempts_field_type_id_b06f5f1d ON public.api_sign_attempts USING btree (field_type_id);


--
-- TOC entry 5396 (class 1259 OID 18772)
-- Name: api_sign_email_answer_field_id_252e34af; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_sign_email_answer_field_id_252e34af ON public.api_sign_email USING btree (answer_field_id);


--
-- TOC entry 5399 (class 1259 OID 18773)
-- Name: api_sign_otp_document_answer_id_d0c50fc3; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_sign_otp_document_answer_id_d0c50fc3 ON public.api_sign_otp_document USING btree (answer_id);


--
-- TOC entry 5402 (class 1259 OID 18774)
-- Name: api_sign_profile_document_answer_id_ae54f3ed; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_sign_profile_document_answer_id_ae54f3ed ON public.api_sign_profile_document USING btree (answer_id);


--
-- TOC entry 5405 (class 1259 OID 18775)
-- Name: api_sign_profile_document_profile_id_d6aa2737; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_sign_profile_document_profile_id_d6aa2737 ON public.api_sign_profile_document USING btree (profile_id);


--
-- TOC entry 5408 (class 1259 OID 18776)
-- Name: api_sign_service_api_sign_profile_document_id_2098d464; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_sign_service_api_sign_profile_document_id_2098d464 ON public.api_sign_service_api USING btree (sign_profile_document_id);


--
-- TOC entry 5409 (class 1259 OID 18777)
-- Name: api_sign_service_api_user_id_6221c6cf; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_sign_service_api_user_id_6221c6cf ON public.api_sign_service_api USING btree (user_id);


--
-- TOC entry 5410 (class 1259 OID 18778)
-- Name: api_signed_document_answer_form_id_6f20b259; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_signed_document_answer_form_id_6f20b259 ON public.api_signed_document USING btree (answer_form_id);


--
-- TOC entry 5414 (class 1259 OID 18779)
-- Name: api_signed_document_consecutive_answer_consecutive_id_de824464; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_signed_document_consecutive_answer_consecutive_id_de824464 ON public.api_signed_document_consecutive USING btree (answer_consecutive_id);


--
-- TOC entry 5415 (class 1259 OID 18780)
-- Name: api_signed_document_consecutive_created_by_id_acb804bc; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_signed_document_consecutive_created_by_id_acb804bc ON public.api_signed_document_consecutive USING btree (created_by_id);


--
-- TOC entry 5411 (class 1259 OID 18781)
-- Name: api_signed_document_created_by_id_37cdb125; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_signed_document_created_by_id_37cdb125 ON public.api_signed_document USING btree (created_by_id);


--
-- TOC entry 5420 (class 1259 OID 18782)
-- Name: api_state_answer_answer_field_id_d4d871bb; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_state_answer_answer_field_id_d4d871bb ON public.api_state_answer USING btree (answer_field_id);


--
-- TOC entry 5428 (class 1259 OID 18783)
-- Name: api_subproject_parameters_subproject_id_7ac25d35; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_subproject_parameters_subproject_id_7ac25d35 ON public.api_subproject_parameters USING btree (subproject_id);


--
-- TOC entry 5425 (class 1259 OID 18784)
-- Name: api_subproject_project_id_dbfd17b2; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_subproject_project_id_dbfd17b2 ON public.api_subproject USING btree (project_id);


--
-- TOC entry 5429 (class 1259 OID 18785)
-- Name: api_system_log_enterprise_id_8ede5842; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_system_log_enterprise_id_8ede5842 ON public.api_system_log USING btree (enterprise_id);


--
-- TOC entry 5434 (class 1259 OID 18786)
-- Name: api_task_state_id_a30e0e3f; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_task_state_id_a30e0e3f ON public.api_task USING btree (state_id);


--
-- TOC entry 5435 (class 1259 OID 18787)
-- Name: api_task_subproject_id_ce1ca01c; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_task_subproject_id_ce1ca01c ON public.api_task USING btree (subproject_id);


--
-- TOC entry 5436 (class 1259 OID 18788)
-- Name: api_task_user_id_86e750a1; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_task_user_id_86e750a1 ON public.api_task USING btree (user_id);


--
-- TOC entry 5437 (class 1259 OID 18789)
-- Name: api_temp_massive_zip_file_massive_zip_pdf_id_71205514; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_temp_massive_zip_file_massive_zip_pdf_id_71205514 ON public.api_temp_massive_zip_file USING btree (massive_zip_pdf_id);


--
-- TOC entry 5440 (class 1259 OID 18790)
-- Name: api_temp_massive_zip_file_user_id_9bc6416a; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_temp_massive_zip_file_user_id_9bc6416a ON public.api_temp_massive_zip_file USING btree (user_id);


--
-- TOC entry 5445 (class 1259 OID 18791)
-- Name: api_traceability_user_user_id_28bdd372; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_traceability_user_user_id_28bdd372 ON public.api_traceability_user USING btree (user_id);


--
-- TOC entry 5446 (class 1259 OID 18792)
-- Name: api_trazability_service_api_api_service_id_1a0e875b; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_trazability_service_api_api_service_id_1a0e875b ON public.api_trazability_service_api USING btree (api_service_id);


--
-- TOC entry 5447 (class 1259 OID 18793)
-- Name: api_trazability_service_api_enterprise_id_3eed9106; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_trazability_service_api_enterprise_id_3eed9106 ON public.api_trazability_service_api USING btree (enterprise_id);


--
-- TOC entry 5450 (class 1259 OID 18794)
-- Name: api_type_device_enterprise_id_ef05bc11; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_type_device_enterprise_id_ef05bc11 ON public.api_type_device USING btree (enterprise_id);


--
-- TOC entry 5455 (class 1259 OID 18795)
-- Name: api_unique_answer_answer_form_id_96dcaf5b; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_unique_answer_answer_form_id_96dcaf5b ON public.api_unique_answer USING btree (answer_form_id);


--
-- TOC entry 5458 (class 1259 OID 18796)
-- Name: api_user_enterprise_enterprise_id_a0eb3be1; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_user_enterprise_enterprise_id_a0eb3be1 ON public.api_user_enterprise USING btree (enterprise_id);


--
-- TOC entry 5463 (class 1259 OID 18797)
-- Name: api_user_enterprise_role_enterprise_id_f5c45b94; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_user_enterprise_role_enterprise_id_f5c45b94 ON public.api_user_enterprise USING btree (role_enterprise_id);


--
-- TOC entry 5464 (class 1259 OID 18798)
-- Name: api_user_enterprise_role_id_aad657fd; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_user_enterprise_role_id_aad657fd ON public.api_user_enterprise USING btree (role_id);


--
-- TOC entry 5465 (class 1259 OID 18799)
-- Name: api_user_enterprise_type_identification_id_3417a11a; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_user_enterprise_type_identification_id_3417a11a ON public.api_user_enterprise USING btree (type_identification_id);


--
-- TOC entry 5466 (class 1259 OID 18800)
-- Name: api_user_enterprise_user_id_c1eeccd9; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_user_enterprise_user_id_c1eeccd9 ON public.api_user_enterprise USING btree (user_id);


--
-- TOC entry 5467 (class 1259 OID 18801)
-- Name: api_user_form_form_enterprise_id_dda7071f; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_user_form_form_enterprise_id_dda7071f ON public.api_user_form USING btree (form_enterprise_id);


--
-- TOC entry 5470 (class 1259 OID 18802)
-- Name: api_user_form_user_id_c0a216dd; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_user_form_user_id_c0a216dd ON public.api_user_form USING btree (user_id);


--
-- TOC entry 5473 (class 1259 OID 18803)
-- Name: api_user_token_factor_double_user_id_31c70900; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_user_token_factor_double_user_id_31c70900 ON public.api_user_token_factor_double USING btree (user_id);


--
-- TOC entry 5474 (class 1259 OID 18804)
-- Name: api_validate_answer_form_answer_form_id_4b8816d9; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_validate_answer_form_answer_form_id_4b8816d9 ON public.api_validate_answer_form USING btree (answer_form_id);


--
-- TOC entry 5477 (class 1259 OID 18805)
-- Name: api_value_parameter_parameter_id_4ed88076; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_value_parameter_parameter_id_4ed88076 ON public.api_value_parameter USING btree (parameter_id);


--
-- TOC entry 5484 (class 1259 OID 18806)
-- Name: api_video_sign_profile_doc_sign_profile_doc_id_c692e78b; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_video_sign_profile_doc_sign_profile_doc_id_c692e78b ON public.api_video_sign_profile_doc USING btree (sign_profile_doc_id);


--
-- TOC entry 5485 (class 1259 OID 18807)
-- Name: api_visit_task_answer_form_answer_form_id_9254e990; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_visit_task_answer_form_answer_form_id_9254e990 ON public.api_visit_task_answer_form USING btree (answer_form_id);


--
-- TOC entry 5488 (class 1259 OID 18808)
-- Name: api_visit_task_answer_form_task_id_b070187b; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_visit_task_answer_form_task_id_b070187b ON public.api_visit_task_answer_form USING btree (task_id);


--
-- TOC entry 5489 (class 1259 OID 18809)
-- Name: api_zip_errors_massive_zip_pdf_id_b93f5316; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX api_zip_errors_massive_zip_pdf_id_b93f5316 ON public.api_zip_errors USING btree (massive_zip_pdf_id);


--
-- TOC entry 5492 (class 1259 OID 18810)
-- Name: auth_group_name_a6ea08ec_like; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX auth_group_name_a6ea08ec_like ON public.auth_group USING btree (name varchar_pattern_ops);


--
-- TOC entry 5497 (class 1259 OID 18811)
-- Name: auth_group_permissions_group_id_b120cbf9; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX auth_group_permissions_group_id_b120cbf9 ON public.auth_group_permissions USING btree (group_id);


--
-- TOC entry 5500 (class 1259 OID 18812)
-- Name: auth_group_permissions_permission_id_84c5c92e; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX auth_group_permissions_permission_id_84c5c92e ON public.auth_group_permissions USING btree (permission_id);


--
-- TOC entry 5503 (class 1259 OID 18813)
-- Name: auth_permission_content_type_id_2f476e4b; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX auth_permission_content_type_id_2f476e4b ON public.auth_permission USING btree (content_type_id);


--
-- TOC entry 5513 (class 1259 OID 18814)
-- Name: auth_user_groups_group_id_97559544; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX auth_user_groups_group_id_97559544 ON public.auth_user_groups USING btree (group_id);


--
-- TOC entry 5516 (class 1259 OID 18815)
-- Name: auth_user_groups_user_id_6a12ed8b; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX auth_user_groups_user_id_6a12ed8b ON public.auth_user_groups USING btree (user_id);


--
-- TOC entry 5519 (class 1259 OID 18816)
-- Name: auth_user_user_permissions_permission_id_1fbb5f2c; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX auth_user_user_permissions_permission_id_1fbb5f2c ON public.auth_user_user_permissions USING btree (permission_id);


--
-- TOC entry 5522 (class 1259 OID 18817)
-- Name: auth_user_user_permissions_user_id_a95ead1b; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX auth_user_user_permissions_user_id_a95ead1b ON public.auth_user_user_permissions USING btree (user_id);


--
-- TOC entry 5510 (class 1259 OID 18818)
-- Name: auth_user_username_6821ab7c_like; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX auth_user_username_6821ab7c_like ON public.auth_user USING btree (username varchar_pattern_ops);


--
-- TOC entry 5525 (class 1259 OID 18819)
-- Name: authtoken_token_key_10f0b77e_like; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX authtoken_token_key_10f0b77e_like ON public.authtoken_token USING btree (key varchar_pattern_ops);


--
-- TOC entry 5530 (class 1259 OID 18820)
-- Name: django_admin_log_content_type_id_c4bce8eb; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX django_admin_log_content_type_id_c4bce8eb ON public.django_admin_log USING btree (content_type_id);


--
-- TOC entry 5533 (class 1259 OID 18821)
-- Name: django_admin_log_user_id_c564eba6; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX django_admin_log_user_id_c564eba6 ON public.django_admin_log USING btree (user_id);


--
-- TOC entry 5540 (class 1259 OID 18822)
-- Name: django_session_expire_date_a5c62663; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX django_session_expire_date_a5c62663 ON public.django_session USING btree (expire_date);


--
-- TOC entry 5543 (class 1259 OID 18823)
-- Name: django_session_session_key_c0390e0f_like; Type: INDEX; Schema: public; Owner: root
--

CREATE INDEX django_session_session_key_c0390e0f_like ON public.django_session USING btree (session_key varchar_pattern_ops);


--
-- TOC entry 5544 (class 2606 OID 18824)
-- Name: api_address_locality api_address_locality_city_id_d89ee9e3_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_address_locality
    ADD CONSTRAINT api_address_locality_city_id_d89ee9e3_fk FOREIGN KEY (city_id) REFERENCES public.api_city(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5545 (class 2606 OID 18829)
-- Name: api_address_locality api_address_locality_subzone_id_a3dd7914_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_address_locality
    ADD CONSTRAINT api_address_locality_subzone_id_a3dd7914_fk FOREIGN KEY (subzone_id) REFERENCES public.api_address_zone(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5546 (class 2606 OID 18834)
-- Name: api_address_locality api_address_locality_zone_id_197c9ac1_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_address_locality
    ADD CONSTRAINT api_address_locality_zone_id_197c9ac1_fk FOREIGN KEY (zone_id) REFERENCES public.api_address_zone(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5547 (class 2606 OID 18839)
-- Name: api_address_neighborhood api_address_neighborhood_upz_id_f99d8d43_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_address_neighborhood
    ADD CONSTRAINT api_address_neighborhood_upz_id_f99d8d43_fk FOREIGN KEY (upz_id) REFERENCES public.api_address_upz(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5548 (class 2606 OID 18844)
-- Name: api_address_order api_address_order_upz_id_bf4163a2_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_address_order
    ADD CONSTRAINT api_address_order_upz_id_bf4163a2_fk FOREIGN KEY (upz_id) REFERENCES public.api_address_upz(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5549 (class 2606 OID 18849)
-- Name: api_address_upz api_address_upz_locality_id_74b48d8e_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_address_upz
    ADD CONSTRAINT api_address_upz_locality_id_74b48d8e_fk FOREIGN KEY (locality_id) REFERENCES public.api_address_locality(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5550 (class 2606 OID 18854)
-- Name: api_ani_lyn_melmac api_ani_lyn_melmac_type_identification__4290b101_fk_api_type_; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_ani_lyn_melmac
    ADD CONSTRAINT api_ani_lyn_melmac_type_identification__4290b101_fk_api_type_ FOREIGN KEY (type_identification_id) REFERENCES public.api_type_identification(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5551 (class 2606 OID 18859)
-- Name: api_answer_consecutive api_answer_consecuti_created_by_id_58d96a75_fk_api_user_; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_consecutive
    ADD CONSTRAINT api_answer_consecuti_created_by_id_58d96a75_fk_api_user_ FOREIGN KEY (created_by_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5552 (class 2606 OID 18864)
-- Name: api_answer_consecutive api_answer_consecuti_serial_number_id_9512c06e_fk_api_seria; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_consecutive
    ADD CONSTRAINT api_answer_consecuti_serial_number_id_9512c06e_fk_api_seria FOREIGN KEY (serial_number_id) REFERENCES public.api_serial_number(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5553 (class 2606 OID 18869)
-- Name: api_answer_consecutive api_answer_consecutive_form_consecutive_id_885f572d_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_consecutive
    ADD CONSTRAINT api_answer_consecutive_form_consecutive_id_885f572d_fk FOREIGN KEY (form_consecutive_id) REFERENCES public.api_form_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5558 (class 2606 OID 18874)
-- Name: api_answer_envelope_extend api_answer_envelope__answer_envelope_chil_fa7de2b8_fk_api_answe; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_envelope_extend
    ADD CONSTRAINT api_answer_envelope__answer_envelope_chil_fa7de2b8_fk_api_answe FOREIGN KEY (answer_envelope_child_id) REFERENCES public.api_answer_envelope(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5563 (class 2606 OID 18879)
-- Name: api_answer_envelope_user api_answer_envelope__answer_envelope_id_a09f7e20_fk_api_answe; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_envelope_user
    ADD CONSTRAINT api_answer_envelope__answer_envelope_id_a09f7e20_fk_api_answe FOREIGN KEY (answer_envelope_id) REFERENCES public.api_answer_envelope(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5559 (class 2606 OID 18884)
-- Name: api_answer_envelope_extend api_answer_envelope__answer_envelope_id_bcdecc81_fk_api_answe; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_envelope_extend
    ADD CONSTRAINT api_answer_envelope__answer_envelope_id_bcdecc81_fk_api_answe FOREIGN KEY (answer_envelope_id) REFERENCES public.api_answer_envelope(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5557 (class 2606 OID 18889)
-- Name: api_answer_envelope_checker api_answer_envelope__answer_envelope_user_19c401cb_fk_api_answe; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_envelope_checker
    ADD CONSTRAINT api_answer_envelope__answer_envelope_user_19c401cb_fk_api_answe FOREIGN KEY (answer_envelope_user_id) REFERENCES public.api_answer_envelope_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5561 (class 2606 OID 18894)
-- Name: api_answer_envelope_field api_answer_envelope__answer_envelope_user_56b965db_fk_api_answe; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_envelope_field
    ADD CONSTRAINT api_answer_envelope__answer_envelope_user_56b965db_fk_api_answe FOREIGN KEY (answer_envelope_user_id) REFERENCES public.api_answer_envelope_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5556 (class 2606 OID 18899)
-- Name: api_answer_envelope_approve api_answer_envelope__answer_envelope_user_7527c67b_fk_api_answe; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_envelope_approve
    ADD CONSTRAINT api_answer_envelope__answer_envelope_user_7527c67b_fk_api_answe FOREIGN KEY (answer_envelope_user_id) REFERENCES public.api_answer_envelope_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5566 (class 2606 OID 18904)
-- Name: api_answer_envelope_verified api_answer_envelope__answer_envelope_user_9ee5fe3b_fk_api_answe; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_envelope_verified
    ADD CONSTRAINT api_answer_envelope__answer_envelope_user_9ee5fe3b_fk_api_answe FOREIGN KEY (answer_envelope_user_id) REFERENCES public.api_answer_envelope_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5564 (class 2606 OID 18909)
-- Name: api_answer_envelope_user api_answer_envelope__envelope_user_id_b6cca238_fk_api_envel; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_envelope_user
    ADD CONSTRAINT api_answer_envelope__envelope_user_id_b6cca238_fk_api_envel FOREIGN KEY (envelope_user_id) REFERENCES public.api_envelope_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5560 (class 2606 OID 18914)
-- Name: api_answer_envelope_extend api_answer_envelope__external_user_id_85f1c462_fk_api_exter; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_envelope_extend
    ADD CONSTRAINT api_answer_envelope__external_user_id_85f1c462_fk_api_exter FOREIGN KEY (external_user_id) REFERENCES public.api_external_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5562 (class 2606 OID 18919)
-- Name: api_answer_envelope_field api_answer_envelope__field_user_id_10dd75b7_fk_api_field; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_envelope_field
    ADD CONSTRAINT api_answer_envelope__field_user_id_10dd75b7_fk_api_field FOREIGN KEY (field_user_id) REFERENCES public.api_field_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5567 (class 2606 OID 18924)
-- Name: api_answer_envelope_verified api_answer_envelope__type_identification__e6ff8924_fk_api_type_; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_envelope_verified
    ADD CONSTRAINT api_answer_envelope__type_identification__e6ff8924_fk_api_type_ FOREIGN KEY (type_identification_id) REFERENCES public.api_type_identification(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5565 (class 2606 OID 18929)
-- Name: api_answer_envelope_user api_answer_envelope__user_rol_id_48a73326_fk_api_user_; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_envelope_user
    ADD CONSTRAINT api_answer_envelope__user_rol_id_48a73326_fk_api_user_ FOREIGN KEY (user_rol_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5554 (class 2606 OID 18934)
-- Name: api_answer_envelope api_answer_envelope_envelope_version_id_e728ebb8_fk_api_envel; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_envelope
    ADD CONSTRAINT api_answer_envelope_envelope_version_id_e728ebb8_fk_api_envel FOREIGN KEY (envelope_version_id) REFERENCES public.api_envelope_version(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5555 (class 2606 OID 18939)
-- Name: api_answer_envelope api_answer_envelope_serial_number_id_cdd9a16c_fk_api_seria; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_envelope
    ADD CONSTRAINT api_answer_envelope_serial_number_id_cdd9a16c_fk_api_seria FOREIGN KEY (serial_number_id) REFERENCES public.api_serial_number(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5568 (class 2606 OID 18944)
-- Name: api_answer_field api_answer_field_answer_form_id_9d4e4d02_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_field
    ADD CONSTRAINT api_answer_field_answer_form_id_9d4e4d02_fk FOREIGN KEY (answer_form_id) REFERENCES public.api_answer_form(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5569 (class 2606 OID 18949)
-- Name: api_answer_field api_answer_field_form_field_id_ad045504_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_field
    ADD CONSTRAINT api_answer_field_form_field_id_ad045504_fk FOREIGN KEY (form_field_id) REFERENCES public.api_form_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5573 (class 2606 OID 18954)
-- Name: api_answer_form_consecutive api_answer_form_consecutive_answer_consecutive_id_d915a03b_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_form_consecutive
    ADD CONSTRAINT api_answer_form_consecutive_answer_consecutive_id_d915a03b_fk FOREIGN KEY (answer_consecutive_id) REFERENCES public.api_answer_consecutive(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5574 (class 2606 OID 18959)
-- Name: api_answer_form_consecutive api_answer_form_consecutive_answer_form_id_ea746a54_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_form_consecutive
    ADD CONSTRAINT api_answer_form_consecutive_answer_form_id_ea746a54_fk FOREIGN KEY (answer_form_id) REFERENCES public.api_answer_form(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5570 (class 2606 OID 18964)
-- Name: api_answer_form api_answer_form_created_by_id_a63582e9_fk_api_user_; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_form
    ADD CONSTRAINT api_answer_form_created_by_id_a63582e9_fk_api_user_ FOREIGN KEY (created_by_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5571 (class 2606 OID 18969)
-- Name: api_answer_form api_answer_form_form_enterprise_id_79ce6991_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_form
    ADD CONSTRAINT api_answer_form_form_enterprise_id_79ce6991_fk FOREIGN KEY (form_enterprise_id) REFERENCES public.api_form_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5572 (class 2606 OID 18974)
-- Name: api_answer_form api_answer_form_serial_number_id_301360d1_fk_api_seria; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_answer_form
    ADD CONSTRAINT api_answer_form_serial_number_id_301360d1_fk_api_seria FOREIGN KEY (serial_number_id) REFERENCES public.api_serial_number(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5575 (class 2606 OID 18979)
-- Name: api_api_packages api_api_packages_api_id_bad36d65_fk_api_api_detail_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_api_packages
    ADD CONSTRAINT api_api_packages_api_id_bad36d65_fk_api_api_detail_id FOREIGN KEY (api_id) REFERENCES public.api_api_detail(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5576 (class 2606 OID 18984)
-- Name: api_api_packages api_api_packages_enterprise_id_d7bd687f_fk_api_enterprise_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_api_packages
    ADD CONSTRAINT api_api_packages_enterprise_id_d7bd687f_fk_api_enterprise_id FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5577 (class 2606 OID 18989)
-- Name: api_api_registry api_api_registry_api_id_66a3aaa6_fk_api_api_detail_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_api_registry
    ADD CONSTRAINT api_api_registry_api_id_66a3aaa6_fk_api_api_detail_id FOREIGN KEY (api_id) REFERENCES public.api_api_detail(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5578 (class 2606 OID 18994)
-- Name: api_api_registry api_api_registry_consume_pkg_id_16865418_fk_api_api_packages_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_api_registry
    ADD CONSTRAINT api_api_registry_consume_pkg_id_16865418_fk_api_api_packages_id FOREIGN KEY (consume_pkg_id) REFERENCES public.api_api_packages(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5579 (class 2606 OID 18999)
-- Name: api_api_registry api_api_registry_enterprise_id_fe4a0e2f_fk_api_enterprise_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_api_registry
    ADD CONSTRAINT api_api_registry_enterprise_id_fe4a0e2f_fk_api_enterprise_id FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5580 (class 2606 OID 19004)
-- Name: api_api_usage api_api_usage_api_id_f65b713d_fk_api_api_detail_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_api_usage
    ADD CONSTRAINT api_api_usage_api_id_f65b713d_fk_api_api_detail_id FOREIGN KEY (api_id) REFERENCES public.api_api_detail(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5581 (class 2606 OID 19009)
-- Name: api_api_usage api_api_usage_enterprise_id_90bcd631_fk_api_enterprise_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_api_usage
    ADD CONSTRAINT api_api_usage_enterprise_id_90bcd631_fk_api_enterprise_id FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5582 (class 2606 OID 19014)
-- Name: api_authentication_user api_authentication_user_authentication_id_423a3d50_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_authentication_user
    ADD CONSTRAINT api_authentication_user_authentication_id_423a3d50_fk FOREIGN KEY (authentication_id) REFERENCES public.api_authentication(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5583 (class 2606 OID 19019)
-- Name: api_authentication_user api_authentication_user_user_id_2d9ed714_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_authentication_user
    ADD CONSTRAINT api_authentication_user_user_id_2d9ed714_fk FOREIGN KEY (user_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5584 (class 2606 OID 19024)
-- Name: api_category_enterprise api_category_enterprise_enterprise_id_e9e2bd5b_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_category_enterprise
    ADD CONSTRAINT api_category_enterprise_enterprise_id_e9e2bd5b_fk FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5585 (class 2606 OID 19029)
-- Name: api_category_user api_category_user_category_enterprise_id_68644823_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_category_user
    ADD CONSTRAINT api_category_user_category_enterprise_id_68644823_fk FOREIGN KEY (category_enterprise_id) REFERENCES public.api_category_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5586 (class 2606 OID 19034)
-- Name: api_category_user api_category_user_user_id_0af4ad3f_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_category_user
    ADD CONSTRAINT api_category_user_user_id_0af4ad3f_fk FOREIGN KEY (user_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5587 (class 2606 OID 19039)
-- Name: api_chat_user api_chat_user_from_user_id_c61e3a8a_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_chat_user
    ADD CONSTRAINT api_chat_user_from_user_id_c61e3a8a_fk FOREIGN KEY (from_user_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5588 (class 2606 OID 19044)
-- Name: api_chat_user api_chat_user_to_user_id_b1f8df85_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_chat_user
    ADD CONSTRAINT api_chat_user_to_user_id_b1f8df85_fk FOREIGN KEY (to_user_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5589 (class 2606 OID 19049)
-- Name: api_city api_city_country_id_d6907381_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_city
    ADD CONSTRAINT api_city_country_id_d6907381_fk FOREIGN KEY (country_id) REFERENCES public.api_country(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5590 (class 2606 OID 19054)
-- Name: api_city api_city_region_id_b597829c_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_city
    ADD CONSTRAINT api_city_region_id_b597829c_fk FOREIGN KEY (region_id) REFERENCES public.api_region(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5591 (class 2606 OID 19059)
-- Name: api_conference_enterprise api_conference_enterprise_enterprise_id_4a2c075b_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_conference_enterprise
    ADD CONSTRAINT api_conference_enterprise_enterprise_id_4a2c075b_fk FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5592 (class 2606 OID 19064)
-- Name: api_contact_comm api_contact_comm_contact_enterprise_id_5067a1db_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_contact_comm
    ADD CONSTRAINT api_contact_comm_contact_enterprise_id_5067a1db_fk FOREIGN KEY (contact_enterprise_id) REFERENCES public.api_contact_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5593 (class 2606 OID 19069)
-- Name: api_contact_enterprise api_contact_enterprise_enterprise_id_a8dc3905_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_contact_enterprise
    ADD CONSTRAINT api_contact_enterprise_enterprise_id_a8dc3905_fk FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5594 (class 2606 OID 19074)
-- Name: api_device_enterprise api_device_enterprise_enterprise_id_bb428d33_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_device_enterprise
    ADD CONSTRAINT api_device_enterprise_enterprise_id_bb428d33_fk FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5595 (class 2606 OID 19079)
-- Name: api_device_enterprise api_device_enterprise_type_device_id_dd0c5746_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_device_enterprise
    ADD CONSTRAINT api_device_enterprise_type_device_id_dd0c5746_fk FOREIGN KEY (type_device_id) REFERENCES public.api_type_device(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5596 (class 2606 OID 19084)
-- Name: api_device_info_movil api_device_info_movi_user_id_64dbf659_fk_api_user_; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_device_info_movil
    ADD CONSTRAINT api_device_info_movi_user_id_64dbf659_fk_api_user_ FOREIGN KEY (user_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5597 (class 2606 OID 19089)
-- Name: api_device_registry api_device_registry_column_id_14d8fd23_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_device_registry
    ADD CONSTRAINT api_device_registry_column_id_14d8fd23_fk FOREIGN KEY (column_id) REFERENCES public.api_data_column(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5598 (class 2606 OID 19094)
-- Name: api_device_registry api_device_registry_device_id_b1cc7a22_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_device_registry
    ADD CONSTRAINT api_device_registry_device_id_b1cc7a22_fk FOREIGN KEY (device_id) REFERENCES public.api_device_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5599 (class 2606 OID 19099)
-- Name: api_digital_field api_digital_field_form_digital_id_2c724bce_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_digital_field
    ADD CONSTRAINT api_digital_field_form_digital_id_2c724bce_fk FOREIGN KEY (form_digital_id) REFERENCES public.api_form_digital(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5600 (class 2606 OID 19104)
-- Name: api_digital_field api_digital_field_form_field_id_dc71fa48_fk_api_form_field_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_digital_field
    ADD CONSTRAINT api_digital_field_form_field_id_dc71fa48_fk_api_form_field_id FOREIGN KEY (form_field_id) REFERENCES public.api_form_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5601 (class 2606 OID 19109)
-- Name: api_document_identification api_document_identif_answer_form_id_726ffc88_fk_api_answe; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_document_identification
    ADD CONSTRAINT api_document_identif_answer_form_id_726ffc88_fk_api_answe FOREIGN KEY (answer_form_id) REFERENCES public.api_answer_form(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5602 (class 2606 OID 19114)
-- Name: api_document_identification api_document_identif_form_field_id_0ad58e5b_fk_api_form_; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_document_identification
    ADD CONSTRAINT api_document_identif_form_field_id_0ad58e5b_fk_api_form_ FOREIGN KEY (form_field_id) REFERENCES public.api_form_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5603 (class 2606 OID 19119)
-- Name: api_document_identification api_document_identif_form_id_ec91cc3c_fk_api_form_; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_document_identification
    ADD CONSTRAINT api_document_identif_form_id_ec91cc3c_fk_api_form_ FOREIGN KEY (form_id) REFERENCES public.api_form_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5604 (class 2606 OID 19124)
-- Name: api_document_without_sing api_document_without_answer_form_id_40f92991_fk_api_answe; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_document_without_sing
    ADD CONSTRAINT api_document_without_answer_form_id_40f92991_fk_api_answe FOREIGN KEY (answer_form_id) REFERENCES public.api_answer_form(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5606 (class 2606 OID 19129)
-- Name: api_enterprise_alert api_enterprise_alert_enterprise_id_aba50d94_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise_alert
    ADD CONSTRAINT api_enterprise_alert_enterprise_id_aba50d94_fk FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5607 (class 2606 OID 19134)
-- Name: api_enterprise_email_conf api_enterprise_email_enterprise_id_08eb148a_fk_api_enter; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise_email_conf
    ADD CONSTRAINT api_enterprise_email_enterprise_id_08eb148a_fk_api_enter FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5608 (class 2606 OID 19139)
-- Name: api_enterprise_event api_enterprise_event_enterprise_id_828f6806_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise_event
    ADD CONSTRAINT api_enterprise_event_enterprise_id_828f6806_fk FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5609 (class 2606 OID 19144)
-- Name: api_enterprise_plans api_enterprise_plans_enterprise_id_96207113_fk_api_enter; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise_plans
    ADD CONSTRAINT api_enterprise_plans_enterprise_id_96207113_fk_api_enter FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5610 (class 2606 OID 19149)
-- Name: api_enterprise_process_state api_enterprise_process_state_enterprise_id_17c2dc96_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise_process_state
    ADD CONSTRAINT api_enterprise_process_state_enterprise_id_17c2dc96_fk FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5611 (class 2606 OID 19154)
-- Name: api_enterprise_process_state api_enterprise_process_state_process_id_3df41177_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise_process_state
    ADD CONSTRAINT api_enterprise_process_state_process_id_3df41177_fk FOREIGN KEY (process_id) REFERENCES public.api_enterprise_processs(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5612 (class 2606 OID 19159)
-- Name: api_enterprise_processs api_enterprise_processs_enterprise_id_66c70f02_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise_processs
    ADD CONSTRAINT api_enterprise_processs_enterprise_id_66c70f02_fk FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5613 (class 2606 OID 19164)
-- Name: api_enterprise_service api_enterprise_service_created_by_id_94e0606b_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise_service
    ADD CONSTRAINT api_enterprise_service_created_by_id_94e0606b_fk FOREIGN KEY (created_by_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5614 (class 2606 OID 19169)
-- Name: api_enterprise_service api_enterprise_service_enterprise_id_f7ce0337_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise_service
    ADD CONSTRAINT api_enterprise_service_enterprise_id_f7ce0337_fk FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5615 (class 2606 OID 19174)
-- Name: api_enterprise_service api_enterprise_service_route_file_id_6c194802_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise_service
    ADD CONSTRAINT api_enterprise_service_route_file_id_6c194802_fk FOREIGN KEY (route_file_id) REFERENCES public.api_route(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5605 (class 2606 OID 19179)
-- Name: api_enterprise api_enterprise_theme_id_81f43bb6_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_enterprise
    ADD CONSTRAINT api_enterprise_theme_id_81f43bb6_fk FOREIGN KEY (theme_id) REFERENCES public.api_theme(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5616 (class 2606 OID 19184)
-- Name: api_env_digital_element api_env_digital_elem_element_type_config__d42125f1_fk_api_eleme; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_digital_element
    ADD CONSTRAINT api_env_digital_elem_element_type_config__d42125f1_fk_api_eleme FOREIGN KEY (element_type_config_id) REFERENCES public.api_element_type_config(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5617 (class 2606 OID 19189)
-- Name: api_env_digital_element api_env_digital_elem_envelope_version_for_c1c4b1a9_fk_api_envel; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_digital_element
    ADD CONSTRAINT api_env_digital_elem_envelope_version_for_c1c4b1a9_fk_api_envel FOREIGN KEY (envelope_version_form_id) REFERENCES public.api_envelope_version_form(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5618 (class 2606 OID 19194)
-- Name: api_env_digital_field api_env_digital_fiel_env_form_field_id_f470ea40_fk_api_env_f; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_digital_field
    ADD CONSTRAINT api_env_digital_fiel_env_form_field_id_f470ea40_fk_api_env_f FOREIGN KEY (env_form_field_id) REFERENCES public.api_env_form_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5619 (class 2606 OID 19199)
-- Name: api_env_field_condition api_env_field_condit_field_father_id_3060f525_fk_api_env_f; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_field_condition
    ADD CONSTRAINT api_env_field_condit_field_father_id_3060f525_fk_api_env_f FOREIGN KEY (field_father_id) REFERENCES public.api_env_form_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5620 (class 2606 OID 19204)
-- Name: api_env_field_condition api_env_field_condit_field_son_id_0aaeef6d_fk_api_env_f; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_field_condition
    ADD CONSTRAINT api_env_field_condit_field_son_id_0aaeef6d_fk_api_env_f FOREIGN KEY (field_son_id) REFERENCES public.api_env_form_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5621 (class 2606 OID 19209)
-- Name: api_env_form_field api_env_form_field_envelope_version_for_d1b8341e_fk_api_envel; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_form_field
    ADD CONSTRAINT api_env_form_field_envelope_version_for_d1b8341e_fk_api_envel FOREIGN KEY (envelope_version_form_id) REFERENCES public.api_envelope_version_form(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5622 (class 2606 OID 19214)
-- Name: api_env_form_field api_env_form_field_field_type_id_e5b0fcf6_fk_api_field_type_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_form_field
    ADD CONSTRAINT api_env_form_field_field_type_id_e5b0fcf6_fk_api_field_type_id FOREIGN KEY (field_type_id) REFERENCES public.api_field_type(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5623 (class 2606 OID 19219)
-- Name: api_env_form_field_parameter api_env_form_field_p_env_form_field_id_87d15774_fk_api_env_f; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_form_field_parameter
    ADD CONSTRAINT api_env_form_field_p_env_form_field_id_87d15774_fk_api_env_f FOREIGN KEY (env_form_field_id) REFERENCES public.api_env_form_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5624 (class 2606 OID 19224)
-- Name: api_env_form_field_parameter api_env_form_field_p_parameter_validate_i_826a64aa_fk_api_param; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_form_field_parameter
    ADD CONSTRAINT api_env_form_field_p_parameter_validate_i_826a64aa_fk_api_param FOREIGN KEY (parameter_validate_id) REFERENCES public.api_parameter_validate(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5625 (class 2606 OID 19229)
-- Name: api_env_list_field api_env_list_field_env_form_field_id_83641dce_fk_api_env_f; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_list_field
    ADD CONSTRAINT api_env_list_field_env_form_field_id_83641dce_fk_api_env_f FOREIGN KEY (env_form_field_id) REFERENCES public.api_env_form_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5626 (class 2606 OID 19234)
-- Name: api_env_list_field api_env_list_field_field_type_id_5c753dd7_fk_api_field_type_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_list_field
    ADD CONSTRAINT api_env_list_field_field_type_id_5c753dd7_fk_api_field_type_id FOREIGN KEY (field_type_id) REFERENCES public.api_field_type(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5627 (class 2606 OID 19239)
-- Name: api_env_option_field api_env_option_field_env_form_field_id_ec37626b_fk_api_env_f; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_option_field
    ADD CONSTRAINT api_env_option_field_env_form_field_id_ec37626b_fk_api_env_f FOREIGN KEY (env_form_field_id) REFERENCES public.api_env_form_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5628 (class 2606 OID 19244)
-- Name: api_env_option_field api_env_option_field_option_id_c69f99a7_fk_api_option_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_option_field
    ADD CONSTRAINT api_env_option_field_option_id_c69f99a7_fk_api_option_id FOREIGN KEY (option_id) REFERENCES public.api_option(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5629 (class 2606 OID 19249)
-- Name: api_env_option_list_field api_env_option_list__env_list_field_id_becbb644_fk_api_env_l; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_option_list_field
    ADD CONSTRAINT api_env_option_list__env_list_field_id_becbb644_fk_api_env_l FOREIGN KEY (env_list_field_id) REFERENCES public.api_env_list_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5630 (class 2606 OID 19254)
-- Name: api_env_option_list_field api_env_option_list_field_option_id_cbcc87ea_fk_api_option_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_option_list_field
    ADD CONSTRAINT api_env_option_list_field_option_id_cbcc87ea_fk_api_option_id FOREIGN KEY (option_id) REFERENCES public.api_option(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5631 (class 2606 OID 19259)
-- Name: api_env_profile_document api_env_profile_docu_answer_id_dbe7091f_fk_api_answe; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_profile_document
    ADD CONSTRAINT api_env_profile_docu_answer_id_dbe7091f_fk_api_answe FOREIGN KEY (answer_id) REFERENCES public.api_answer_envelope_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5632 (class 2606 OID 19264)
-- Name: api_env_profile_document api_env_profile_docu_enterprise_id_fa2bb68e_fk_api_enter; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_profile_document
    ADD CONSTRAINT api_env_profile_docu_enterprise_id_fa2bb68e_fk_api_enter FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5633 (class 2606 OID 19269)
-- Name: api_env_profile_document api_env_profile_docu_type_identification__30cc16eb_fk_api_type_; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_profile_document
    ADD CONSTRAINT api_env_profile_docu_type_identification__30cc16eb_fk_api_type_ FOREIGN KEY (type_identification_id) REFERENCES public.api_type_identification(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5634 (class 2606 OID 19274)
-- Name: api_env_sign_otp_document api_env_sign_otp_doc_answer_id_90f2d073_fk_api_answe; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_sign_otp_document
    ADD CONSTRAINT api_env_sign_otp_doc_answer_id_90f2d073_fk_api_answe FOREIGN KEY (answer_id) REFERENCES public.api_answer_envelope_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5635 (class 2606 OID 19279)
-- Name: api_env_sign_profile_document api_env_sign_profile_answer_id_d083d1cd_fk_api_answe; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_sign_profile_document
    ADD CONSTRAINT api_env_sign_profile_answer_id_d083d1cd_fk_api_answe FOREIGN KEY (answer_id) REFERENCES public.api_answer_envelope_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5636 (class 2606 OID 19284)
-- Name: api_env_sign_profile_document api_env_sign_profile_profile_id_821f65af_fk_api_profi; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_sign_profile_document
    ADD CONSTRAINT api_env_sign_profile_profile_id_821f65af_fk_api_profi FOREIGN KEY (profile_id) REFERENCES public.api_profile(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5637 (class 2606 OID 19289)
-- Name: api_env_signed_document api_env_signed_docum_answer_envelope_id_00ab587d_fk_api_answe; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_signed_document
    ADD CONSTRAINT api_env_signed_docum_answer_envelope_id_00ab587d_fk_api_answe FOREIGN KEY (answer_envelope_id) REFERENCES public.api_answer_envelope(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5638 (class 2606 OID 19294)
-- Name: api_env_signed_document api_env_signed_docum_created_by_id_255a3845_fk_api_user_; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_signed_document
    ADD CONSTRAINT api_env_signed_docum_created_by_id_255a3845_fk_api_user_ FOREIGN KEY (created_by_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5639 (class 2606 OID 19299)
-- Name: api_env_signed_document api_env_signed_docum_envelope_version_for_3992f770_fk_api_envel; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_signed_document
    ADD CONSTRAINT api_env_signed_docum_envelope_version_for_3992f770_fk_api_envel FOREIGN KEY (envelope_version_form_id) REFERENCES public.api_envelope_version_form(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5640 (class 2606 OID 19304)
-- Name: api_env_traceability_user api_env_traceability_envelope_version_id_57bca13e_fk_api_envel; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_env_traceability_user
    ADD CONSTRAINT api_env_traceability_envelope_version_id_57bca13e_fk_api_envel FOREIGN KEY (envelope_version_id) REFERENCES public.api_envelope_version(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5641 (class 2606 OID 19309)
-- Name: api_envelope_enterprise api_envelope_enterpr_user_id_6aa59dd5_fk_api_user_; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_envelope_enterprise
    ADD CONSTRAINT api_envelope_enterpr_user_id_6aa59dd5_fk_api_user_ FOREIGN KEY (user_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5642 (class 2606 OID 19314)
-- Name: api_envelope_user api_envelope_user_envelope_version_id_ecd45916_fk_api_envel; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_envelope_user
    ADD CONSTRAINT api_envelope_user_envelope_version_id_ecd45916_fk_api_envel FOREIGN KEY (envelope_version_id) REFERENCES public.api_envelope_version(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5643 (class 2606 OID 19319)
-- Name: api_envelope_user_verified api_envelope_user_ve_answer_envelope_user_74ae09f5_fk_api_answe; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_envelope_user_verified
    ADD CONSTRAINT api_envelope_user_ve_answer_envelope_user_74ae09f5_fk_api_answe FOREIGN KEY (answer_envelope_user_id) REFERENCES public.api_answer_envelope_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5644 (class 2606 OID 19324)
-- Name: api_envelope_version api_envelope_version_envelope_enterprise__4c4d7fb3_fk_api_envel; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_envelope_version
    ADD CONSTRAINT api_envelope_version_envelope_enterprise__4c4d7fb3_fk_api_envel FOREIGN KEY (envelope_enterprise_id) REFERENCES public.api_envelope_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5645 (class 2606 OID 19329)
-- Name: api_envelope_version_form api_envelope_version_envelope_version_id_56ed7f71_fk_api_envel; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_envelope_version_form
    ADD CONSTRAINT api_envelope_version_envelope_version_id_56ed7f71_fk_api_envel FOREIGN KEY (envelope_version_id) REFERENCES public.api_envelope_version(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5646 (class 2606 OID 19334)
-- Name: api_external_user api_external_user_enterprise_id_e6585a95_fk_api_enterprise_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_external_user
    ADD CONSTRAINT api_external_user_enterprise_id_e6585a95_fk_api_enterprise_id FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5647 (class 2606 OID 19339)
-- Name: api_field_condition api_field_condition_field_father_id_9bae4343_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_field_condition
    ADD CONSTRAINT api_field_condition_field_father_id_9bae4343_fk FOREIGN KEY (field_father_id) REFERENCES public.api_form_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5648 (class 2606 OID 19344)
-- Name: api_field_condition api_field_condition_field_son_id_0684e87d_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_field_condition
    ADD CONSTRAINT api_field_condition_field_son_id_0684e87d_fk FOREIGN KEY (field_son_id) REFERENCES public.api_form_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5649 (class 2606 OID 19349)
-- Name: api_field_user api_field_user_env_form_field_id_7bc0b72f_fk_api_env_f; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_field_user
    ADD CONSTRAINT api_field_user_env_form_field_id_7bc0b72f_fk_api_env_f FOREIGN KEY (env_form_field_id) REFERENCES public.api_env_form_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5650 (class 2606 OID 19354)
-- Name: api_field_user api_field_user_envelope_user_id_79b7147a_fk_api_envel; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_field_user
    ADD CONSTRAINT api_field_user_envelope_user_id_79b7147a_fk_api_envel FOREIGN KEY (envelope_user_id) REFERENCES public.api_envelope_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5651 (class 2606 OID 19359)
-- Name: api_field_verified api_field_verified_answer_verified_id_a4a357da_fk_api_answe; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_field_verified
    ADD CONSTRAINT api_field_verified_answer_verified_id_a4a357da_fk_api_answe FOREIGN KEY (answer_verified_id) REFERENCES public.api_answer_envelope_verified(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5652 (class 2606 OID 19364)
-- Name: api_field_verified api_field_verified_envelope_user_verifi_2d98f2ab_fk_api_envel; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_field_verified
    ADD CONSTRAINT api_field_verified_envelope_user_verifi_2d98f2ab_fk_api_envel FOREIGN KEY (envelope_user_verified_id) REFERENCES public.api_envelope_user_verified(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5654 (class 2606 OID 19369)
-- Name: api_follow_user_offline api_follow_user_offl_user_id_351af84b_fk_api_user_; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_follow_user_offline
    ADD CONSTRAINT api_follow_user_offl_user_id_351af84b_fk_api_user_ FOREIGN KEY (user_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5653 (class 2606 OID 19374)
-- Name: api_follow_user api_follow_user_user_id_36d5cb8f_fk_api_user_enterprise_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_follow_user
    ADD CONSTRAINT api_follow_user_user_id_36d5cb8f_fk_api_user_enterprise_id FOREIGN KEY (user_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5655 (class 2606 OID 19379)
-- Name: api_form_answer_task api_form_answer_task_Answer_Form_id_8ec4673f_fk_api_answe; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_answer_task
    ADD CONSTRAINT "api_form_answer_task_Answer_Form_id_8ec4673f_fk_api_answe" FOREIGN KEY ("Answer_Form_id") REFERENCES public.api_answer_form(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5656 (class 2606 OID 19384)
-- Name: api_form_answer_task api_form_answer_task_subproject_id_61894018_fk_api_subpr; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_answer_task
    ADD CONSTRAINT api_form_answer_task_subproject_id_61894018_fk_api_subpr FOREIGN KEY (subproject_id) REFERENCES public.api_subproject(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5657 (class 2606 OID 19389)
-- Name: api_form_answer_task api_form_answer_task_task_id_1727c520_fk_api_task_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_answer_task
    ADD CONSTRAINT api_form_answer_task_task_id_1727c520_fk_api_task_id FOREIGN KEY (task_id) REFERENCES public.api_task(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5658 (class 2606 OID 19394)
-- Name: api_form_consecutive api_form_consecutive_form_enterprise_id_20da5ec3_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_consecutive
    ADD CONSTRAINT api_form_consecutive_form_enterprise_id_20da5ec3_fk FOREIGN KEY (form_enterprise_id) REFERENCES public.api_form_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5659 (class 2606 OID 19399)
-- Name: api_form_consecutive api_form_consecutive_form_id_afdad436_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_consecutive
    ADD CONSTRAINT api_form_consecutive_form_id_afdad436_fk FOREIGN KEY (form_id) REFERENCES public.api_form_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5660 (class 2606 OID 19404)
-- Name: api_form_data_additional api_form_data_additi_form_enterprise_id_4d9276fa_fk_api_form_; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_data_additional
    ADD CONSTRAINT api_form_data_additi_form_enterprise_id_4d9276fa_fk_api_form_ FOREIGN KEY (form_enterprise_id) REFERENCES public.api_form_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5661 (class 2606 OID 19409)
-- Name: api_form_digital api_form_digital_form_enterprise_id_45c7e3d3_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_digital
    ADD CONSTRAINT api_form_digital_form_enterprise_id_45c7e3d3_fk FOREIGN KEY (form_enterprise_id) REFERENCES public.api_form_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5662 (class 2606 OID 19414)
-- Name: api_form_enterprise api_form_enterprise_enterprise_id_f2bc5581_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_enterprise
    ADD CONSTRAINT api_form_enterprise_enterprise_id_f2bc5581_fk FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5665 (class 2606 OID 19419)
-- Name: api_form_field_consecutive api_form_field_consecutive_form_enterprise_id_d5b83083_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_field_consecutive
    ADD CONSTRAINT api_form_field_consecutive_form_enterprise_id_d5b83083_fk FOREIGN KEY (form_enterprise_id) REFERENCES public.api_form_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5666 (class 2606 OID 19424)
-- Name: api_form_field_consecutive api_form_field_consecutive_form_field_get_id_67a550a7_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_field_consecutive
    ADD CONSTRAINT api_form_field_consecutive_form_field_get_id_67a550a7_fk FOREIGN KEY (form_field_get_id) REFERENCES public.api_form_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5667 (class 2606 OID 19429)
-- Name: api_form_field_consecutive api_form_field_consecutive_form_field_set_id_87509918_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_field_consecutive
    ADD CONSTRAINT api_form_field_consecutive_form_field_set_id_87509918_fk FOREIGN KEY (form_field_set_id) REFERENCES public.api_form_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5668 (class 2606 OID 19434)
-- Name: api_form_field_data api_form_field_data_form_field_id_7d595c9b_fk_api_form_field_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_field_data
    ADD CONSTRAINT api_form_field_data_form_field_id_7d595c9b_fk_api_form_field_id FOREIGN KEY (form_field_id) REFERENCES public.api_form_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5663 (class 2606 OID 19439)
-- Name: api_form_field api_form_field_field_type_id_ffc9cd6f_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_field
    ADD CONSTRAINT api_form_field_field_type_id_ffc9cd6f_fk FOREIGN KEY (field_type_id) REFERENCES public.api_field_type(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5664 (class 2606 OID 19444)
-- Name: api_form_field api_form_field_form_enterprise_id_f1d7b49b_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_field
    ADD CONSTRAINT api_form_field_form_enterprise_id_f1d7b49b_fk FOREIGN KEY (form_enterprise_id) REFERENCES public.api_form_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5669 (class 2606 OID 19449)
-- Name: api_form_field_parameter api_form_field_parameter_form_field_id_65b59f41_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_field_parameter
    ADD CONSTRAINT api_form_field_parameter_form_field_id_65b59f41_fk FOREIGN KEY (form_field_id) REFERENCES public.api_form_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5670 (class 2606 OID 19454)
-- Name: api_form_field_parameter api_form_field_parameter_parameter_validate_id_83d5e835_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_field_parameter
    ADD CONSTRAINT api_form_field_parameter_parameter_validate_id_83d5e835_fk FOREIGN KEY (parameter_validate_id) REFERENCES public.api_parameter_validate(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5671 (class 2606 OID 19459)
-- Name: api_form_link api_form_link_form_enterprise_id_00b70158_fk_api_form_; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_link
    ADD CONSTRAINT api_form_link_form_enterprise_id_00b70158_fk_api_form_ FOREIGN KEY (form_enterprise_id) REFERENCES public.api_form_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5672 (class 2606 OID 19464)
-- Name: api_form_link api_form_link_process_state_id_d7c1c2e3_fk_api_enter; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_link
    ADD CONSTRAINT api_form_link_process_state_id_d7c1c2e3_fk_api_enter FOREIGN KEY (process_state_id) REFERENCES public.api_enterprise_process_state(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5673 (class 2606 OID 19469)
-- Name: api_form_temporal_digital api_form_temporal_di_user_id_9cc2484e_fk_api_user_; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_temporal_digital
    ADD CONSTRAINT api_form_temporal_di_user_id_9cc2484e_fk_api_user_ FOREIGN KEY (user_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5674 (class 2606 OID 19474)
-- Name: api_form_version api_form_version_form_enterprise_id_4ed2c673_fk_api_form_; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_form_version
    ADD CONSTRAINT api_form_version_form_enterprise_id_4ed2c673_fk_api_form_ FOREIGN KEY (form_enterprise_id) REFERENCES public.api_form_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5675 (class 2606 OID 19479)
-- Name: api_geo_portal api_geo_portal_created_by_id_6932969a_fk_api_user_enterprise_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_geo_portal
    ADD CONSTRAINT api_geo_portal_created_by_id_6932969a_fk_api_user_enterprise_id FOREIGN KEY (created_by_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5676 (class 2606 OID 19484)
-- Name: api_geo_portal api_geo_portal_massive_file_id_8d37d180_fk_api_massive_file_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_geo_portal
    ADD CONSTRAINT api_geo_portal_massive_file_id_8d37d180_fk_api_massive_file_id FOREIGN KEY (massive_file_id) REFERENCES public.api_massive_file(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5677 (class 2606 OID 19489)
-- Name: api_history_create_share_documents api_history_create_s_enterprise_id_995de021_fk_api_enter; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_history_create_share_documents
    ADD CONSTRAINT api_history_create_s_enterprise_id_995de021_fk_api_enter FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5678 (class 2606 OID 19494)
-- Name: api_history_plans api_history_plans_enterprise_id_37770f10_fk_api_enterprise_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_history_plans
    ADD CONSTRAINT api_history_plans_enterprise_id_37770f10_fk_api_enterprise_id FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5679 (class 2606 OID 19499)
-- Name: api_history_plans api_history_plans_plan_id_4070c493_fk_api_plans_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_history_plans
    ADD CONSTRAINT api_history_plans_plan_id_4070c493_fk_api_plans_id FOREIGN KEY (plan_id) REFERENCES public.api_plans(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5680 (class 2606 OID 19504)
-- Name: api_home_items_user api_home_items_user_home_item_id_08f59c09_fk_api_home_items_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_home_items_user
    ADD CONSTRAINT api_home_items_user_home_item_id_08f59c09_fk_api_home_items_id FOREIGN KEY (home_item_id) REFERENCES public.api_home_items(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5681 (class 2606 OID 19509)
-- Name: api_home_items_user api_home_items_user_user_id_8c117a67_fk_api_user_enterprise_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_home_items_user
    ADD CONSTRAINT api_home_items_user_user_id_8c117a67_fk_api_user_enterprise_id FOREIGN KEY (user_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5682 (class 2606 OID 19514)
-- Name: api_items_plans api_items_plans_plan_id_f0cfa745_fk_api_plans_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_items_plans
    ADD CONSTRAINT api_items_plans_plan_id_f0cfa745_fk_api_plans_id FOREIGN KEY (plan_id) REFERENCES public.api_plans(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5683 (class 2606 OID 19519)
-- Name: api_items_plans api_items_plans_service_id_04ecbc8c_fk_api_service_plans_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_items_plans
    ADD CONSTRAINT api_items_plans_service_id_04ecbc8c_fk_api_service_plans_id FOREIGN KEY (service_id) REFERENCES public.api_service_plans(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5684 (class 2606 OID 19524)
-- Name: api_list_field api_list_field_field_type_id_f45233a2_fk_api_field_type_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_list_field
    ADD CONSTRAINT api_list_field_field_type_id_f45233a2_fk_api_field_type_id FOREIGN KEY (field_type_id) REFERENCES public.api_field_type(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5685 (class 2606 OID 19529)
-- Name: api_list_field api_list_field_form_field_id_b0f9a4dd_fk_api_form_field_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_list_field
    ADD CONSTRAINT api_list_field_form_field_id_b0f9a4dd_fk_api_form_field_id FOREIGN KEY (form_field_id) REFERENCES public.api_form_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5686 (class 2606 OID 19534)
-- Name: api_location_enterprise api_location_enterprise_city_id_386baf16_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_location_enterprise
    ADD CONSTRAINT api_location_enterprise_city_id_386baf16_fk FOREIGN KEY (city_id) REFERENCES public.api_city(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5687 (class 2606 OID 19539)
-- Name: api_location_enterprise api_location_enterprise_country_id_50a0f7cd_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_location_enterprise
    ADD CONSTRAINT api_location_enterprise_country_id_50a0f7cd_fk FOREIGN KEY (country_id) REFERENCES public.api_country(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5688 (class 2606 OID 19544)
-- Name: api_location_enterprise api_location_enterprise_enterprise_id_e4b3474a_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_location_enterprise
    ADD CONSTRAINT api_location_enterprise_enterprise_id_e4b3474a_fk FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5689 (class 2606 OID 19549)
-- Name: api_logs_form api_logs_form_user_id_b976e5c1_fk_api_user_enterprise_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_logs_form
    ADD CONSTRAINT api_logs_form_user_id_b976e5c1_fk_api_user_enterprise_id FOREIGN KEY (user_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5690 (class 2606 OID 19554)
-- Name: api_map_capture api_map_capture_created_by_id_7f81e912_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_map_capture
    ADD CONSTRAINT api_map_capture_created_by_id_7f81e912_fk FOREIGN KEY (created_by_id) REFERENCES public.api_profile(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5691 (class 2606 OID 19559)
-- Name: api_massive_device api_massive_device_device_id_2b5f9d5c_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_massive_device
    ADD CONSTRAINT api_massive_device_device_id_2b5f9d5c_fk FOREIGN KEY (device_id) REFERENCES public.api_device_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5692 (class 2606 OID 19564)
-- Name: api_massive_device api_massive_device_massive_file_id_0f0d0f01_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_massive_device
    ADD CONSTRAINT api_massive_device_massive_file_id_0f0d0f01_fk FOREIGN KEY (massive_file_id) REFERENCES public.api_massive_file(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5693 (class 2606 OID 19569)
-- Name: api_massive_errors api_massive_errors_massive_file_id_d6f31bba_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_massive_errors
    ADD CONSTRAINT api_massive_errors_massive_file_id_d6f31bba_fk FOREIGN KEY (massive_file_id) REFERENCES public.api_massive_file(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5694 (class 2606 OID 19574)
-- Name: api_massive_file api_massive_file_enterprise_id_df3114bc_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_massive_file
    ADD CONSTRAINT api_massive_file_enterprise_id_df3114bc_fk FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5695 (class 2606 OID 19579)
-- Name: api_massive_user api_massive_user_massive_file_id_809b28e1_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_massive_user
    ADD CONSTRAINT api_massive_user_massive_file_id_809b28e1_fk FOREIGN KEY (massive_file_id) REFERENCES public.api_massive_file(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5696 (class 2606 OID 19584)
-- Name: api_massive_user api_massive_user_user_id_9055afd8_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_massive_user
    ADD CONSTRAINT api_massive_user_user_id_9055afd8_fk FOREIGN KEY (user_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5697 (class 2606 OID 19589)
-- Name: api_massive_zip_pdf api_massive_zip_pdf_user_id_62287922_fk_api_user_enterprise_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_massive_zip_pdf
    ADD CONSTRAINT api_massive_zip_pdf_user_id_62287922_fk_api_user_enterprise_id FOREIGN KEY (user_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5698 (class 2606 OID 19594)
-- Name: api_media_record api_media_record_record_conference_id_a686e711_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_media_record
    ADD CONSTRAINT api_media_record_record_conference_id_a686e711_fk FOREIGN KEY (record_conference_id) REFERENCES public.api_record_conference(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5699 (class 2606 OID 19599)
-- Name: api_message_user api_message_user_envelope_user_id_1e1acecc_fk_api_envel; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_message_user
    ADD CONSTRAINT api_message_user_envelope_user_id_1e1acecc_fk_api_envel FOREIGN KEY (envelope_user_id) REFERENCES public.api_envelope_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5700 (class 2606 OID 19604)
-- Name: api_neural_network api_neural_network_user_id_b15f73d9_fk_api_user_enterprise_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_neural_network
    ADD CONSTRAINT api_neural_network_user_id_b15f73d9_fk_api_user_enterprise_id FOREIGN KEY (user_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5701 (class 2606 OID 19609)
-- Name: api_notification_user api_notification_user_user_id_f2e73e00_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_notification_user
    ADD CONSTRAINT api_notification_user_user_id_f2e73e00_fk FOREIGN KEY (user_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5702 (class 2606 OID 19614)
-- Name: api_option_field api_option_field_form_field_id_51392cfa_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_option_field
    ADD CONSTRAINT api_option_field_form_field_id_51392cfa_fk FOREIGN KEY (form_field_id) REFERENCES public.api_form_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5703 (class 2606 OID 19619)
-- Name: api_option_field api_option_field_option_id_edfb87f4_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_option_field
    ADD CONSTRAINT api_option_field_option_id_edfb87f4_fk FOREIGN KEY (option_id) REFERENCES public.api_option(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5704 (class 2606 OID 19624)
-- Name: api_option_list_field api_option_list_fiel_list_field_id_2f8517b5_fk_api_list_; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_option_list_field
    ADD CONSTRAINT api_option_list_fiel_list_field_id_2f8517b5_fk_api_list_ FOREIGN KEY (list_field_id) REFERENCES public.api_list_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5705 (class 2606 OID 19629)
-- Name: api_option_list_field api_option_list_field_option_id_f8234291_fk_api_option_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_option_list_field
    ADD CONSTRAINT api_option_list_field_option_id_f8234291_fk_api_option_id FOREIGN KEY (option_id) REFERENCES public.api_option(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5707 (class 2606 OID 19634)
-- Name: api_parameter_enterprise api_parameter_enterprise_enterprise_id_ae94c3da_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_parameter_enterprise
    ADD CONSTRAINT api_parameter_enterprise_enterprise_id_ae94c3da_fk FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5708 (class 2606 OID 19639)
-- Name: api_parameter_enterprise api_parameter_enterprise_parameter_id_5518d183_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_parameter_enterprise
    ADD CONSTRAINT api_parameter_enterprise_parameter_id_5518d183_fk FOREIGN KEY (parameter_id) REFERENCES public.api_parameter(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5709 (class 2606 OID 19644)
-- Name: api_participant_conference api_participant_conference_conference_enterprise_id_4616b7eb_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_participant_conference
    ADD CONSTRAINT api_participant_conference_conference_enterprise_id_4616b7eb_fk FOREIGN KEY (conference_enterprise_id) REFERENCES public.api_conference_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5710 (class 2606 OID 19649)
-- Name: api_participant_conference api_participant_conference_user_id_c5a8aa06_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_participant_conference
    ADD CONSTRAINT api_participant_conference_user_id_c5a8aa06_fk FOREIGN KEY (user_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5711 (class 2606 OID 19654)
-- Name: api_permit api_permit_auth_permission_id_213dd6d3_fk_auth_permission_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_permit
    ADD CONSTRAINT api_permit_auth_permission_id_213dd6d3_fk_auth_permission_id FOREIGN KEY (auth_permission_id) REFERENCES public.auth_permission(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5712 (class 2606 OID 19659)
-- Name: api_permit_enterprise api_permit_enterprise_enterprise_id_d9df4a08_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_permit_enterprise
    ADD CONSTRAINT api_permit_enterprise_enterprise_id_d9df4a08_fk FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5713 (class 2606 OID 19664)
-- Name: api_permit_enterprise api_permit_enterprise_permit_type_id_07298220_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_permit_enterprise
    ADD CONSTRAINT api_permit_enterprise_permit_type_id_07298220_fk FOREIGN KEY (permit_type_id) REFERENCES public.api_permit(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5714 (class 2606 OID 19669)
-- Name: api_permit_role api_permit_role_permit_id_f9e9543f_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_permit_role
    ADD CONSTRAINT api_permit_role_permit_id_f9e9543f_fk FOREIGN KEY (permit_id) REFERENCES public.api_permit_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5715 (class 2606 OID 19674)
-- Name: api_permit_role api_permit_role_role_enterprise_id_a1615c47_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_permit_role
    ADD CONSTRAINT api_permit_role_role_enterprise_id_a1615c47_fk FOREIGN KEY (role_enterprise_id) REFERENCES public.api_role_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5716 (class 2606 OID 19679)
-- Name: api_point_route api_point_route_route_enterprise_id_72fa04d4_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_point_route
    ADD CONSTRAINT api_point_route_route_enterprise_id_72fa04d4_fk FOREIGN KEY (route_enterprise_id) REFERENCES public.api_route_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5718 (class 2606 OID 19684)
-- Name: api_profile_document api_profile_document_answer_id_bd677763_fk_api_answer_field_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_profile_document
    ADD CONSTRAINT api_profile_document_answer_id_bd677763_fk_api_answer_field_id FOREIGN KEY (answer_id) REFERENCES public.api_answer_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5719 (class 2606 OID 19689)
-- Name: api_profile_document api_profile_document_enterprise_id_4237044e_fk_api_enter; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_profile_document
    ADD CONSTRAINT api_profile_document_enterprise_id_4237044e_fk_api_enter FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5720 (class 2606 OID 19694)
-- Name: api_profile_document api_profile_document_type_identification__a2b1b8d7_fk_api_type_; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_profile_document
    ADD CONSTRAINT api_profile_document_type_identification__a2b1b8d7_fk_api_type_ FOREIGN KEY (type_identification_id) REFERENCES public.api_type_identification(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5721 (class 2606 OID 19699)
-- Name: api_profile_document api_profile_document_user_id_3d1ff5bb_fk_api_user_enterprise_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_profile_document
    ADD CONSTRAINT api_profile_document_user_id_3d1ff5bb_fk_api_user_enterprise_id FOREIGN KEY (user_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5722 (class 2606 OID 19704)
-- Name: api_profile_enterprise api_profile_enterpri_enterprise_id_6e12e1fe_fk_api_enter; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_profile_enterprise
    ADD CONSTRAINT api_profile_enterpri_enterprise_id_6e12e1fe_fk_api_enter FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5723 (class 2606 OID 19709)
-- Name: api_profile_enterprise api_profile_enterpri_user_id_2980a9db_fk_api_user_; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_profile_enterprise
    ADD CONSTRAINT api_profile_enterpri_user_id_2980a9db_fk_api_user_ FOREIGN KEY (user_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5724 (class 2606 OID 19714)
-- Name: api_profile_enterprise api_profile_enterprise_profile_id_5ad7b852_fk_api_profile_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_profile_enterprise
    ADD CONSTRAINT api_profile_enterprise_profile_id_5ad7b852_fk_api_profile_id FOREIGN KEY (profile_id) REFERENCES public.api_profile(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5725 (class 2606 OID 19719)
-- Name: api_profile_image api_profile_image_profile_id_6eefa3e3_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_profile_image
    ADD CONSTRAINT api_profile_image_profile_id_6eefa3e3_fk FOREIGN KEY (profile_id) REFERENCES public.api_profile(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5726 (class 2606 OID 19724)
-- Name: api_profile_record api_profile_record_profile_id_f468f516_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_profile_record
    ADD CONSTRAINT api_profile_record_profile_id_f468f516_fk FOREIGN KEY (profile_id) REFERENCES public.api_profile(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5717 (class 2606 OID 19729)
-- Name: api_profile api_profile_type_identification_id_da759f6f_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_profile
    ADD CONSTRAINT api_profile_type_identification_id_da759f6f_fk FOREIGN KEY (type_identification_id) REFERENCES public.api_type_identification(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5727 (class 2606 OID 19734)
-- Name: api_programming_visits api_programming_visi_subproject_id_0411f4ac_fk_api_subpr; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_programming_visits
    ADD CONSTRAINT api_programming_visi_subproject_id_0411f4ac_fk_api_subpr FOREIGN KEY (subproject_id) REFERENCES public.api_subproject(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5728 (class 2606 OID 19739)
-- Name: api_programming_visits api_programming_visi_user_id_4a3416c4_fk_api_user_; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_programming_visits
    ADD CONSTRAINT api_programming_visi_user_id_4a3416c4_fk_api_user_ FOREIGN KEY (user_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5729 (class 2606 OID 19744)
-- Name: api_programming_visits_task api_programming_visits_task_programming_visits_id_1509f27c_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_programming_visits_task
    ADD CONSTRAINT api_programming_visits_task_programming_visits_id_1509f27c_fk FOREIGN KEY (programming_visits_id) REFERENCES public.api_programming_visits(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5730 (class 2606 OID 19749)
-- Name: api_programming_visits_task api_programming_visits_task_task_id_859f4eb6_fk_api_task_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_programming_visits_task
    ADD CONSTRAINT api_programming_visits_task_task_id_859f4eb6_fk_api_task_id FOREIGN KEY (task_id) REFERENCES public.api_task(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5731 (class 2606 OID 19754)
-- Name: api_project_enterprise api_project_enterprise_enterprise_id_afda2cb1_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_project_enterprise
    ADD CONSTRAINT api_project_enterprise_enterprise_id_afda2cb1_fk FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5732 (class 2606 OID 19759)
-- Name: api_project_enterprise api_project_enterprise_form_id_2678213e_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_project_enterprise
    ADD CONSTRAINT api_project_enterprise_form_id_2678213e_fk FOREIGN KEY (form_id) REFERENCES public.api_form_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5733 (class 2606 OID 19764)
-- Name: api_project_task api_project_task_enterprise_id_82ea6ac1_fk_api_enterprise_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_project_task
    ADD CONSTRAINT api_project_task_enterprise_id_82ea6ac1_fk_api_enterprise_id FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5734 (class 2606 OID 19769)
-- Name: api_record_conference api_record_conference_conference_enterprise_id_a1f04dcc_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_record_conference
    ADD CONSTRAINT api_record_conference_conference_enterprise_id_a1f04dcc_fk FOREIGN KEY (conference_enterprise_id) REFERENCES public.api_conference_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5735 (class 2606 OID 19774)
-- Name: api_region api_region_country_id_c6fafc9b_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_region
    ADD CONSTRAINT api_region_country_id_c6fafc9b_fk FOREIGN KEY (country_id) REFERENCES public.api_country(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5736 (class 2606 OID 19779)
-- Name: api_role_enterprise api_role_enterprise_enterprise_id_5001a4a3_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_role_enterprise
    ADD CONSTRAINT api_role_enterprise_enterprise_id_5001a4a3_fk FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5737 (class 2606 OID 19784)
-- Name: api_role_form api_role_form_form_enterprise_id_5a8239d4_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_role_form
    ADD CONSTRAINT api_role_form_form_enterprise_id_5a8239d4_fk FOREIGN KEY (form_enterprise_id) REFERENCES public.api_form_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5738 (class 2606 OID 19789)
-- Name: api_role_form api_role_form_role_id_65c1c29c_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_role_form
    ADD CONSTRAINT api_role_form_role_id_65c1c29c_fk FOREIGN KEY (role_id) REFERENCES public.api_role_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5739 (class 2606 OID 19794)
-- Name: api_route_enterprise api_route_enterprise_enterprise_id_59d3323e_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_route_enterprise
    ADD CONSTRAINT api_route_enterprise_enterprise_id_59d3323e_fk FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5706 (class 2606 OID 19799)
-- Name: api_route api_route_massive_file_id_3c3684df_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_route
    ADD CONSTRAINT api_route_massive_file_id_3c3684df_fk FOREIGN KEY (massive_file_id) REFERENCES public.api_massive_file(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5740 (class 2606 OID 19804)
-- Name: api_send_email api_send_email_Answer_Form_id_103eeb70_fk_api_answer_form_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_send_email
    ADD CONSTRAINT "api_send_email_Answer_Form_id_103eeb70_fk_api_answer_form_id" FOREIGN KEY ("Answer_Form_id") REFERENCES public.api_answer_form(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5741 (class 2606 OID 19809)
-- Name: api_serial_number api_serial_number_enterprise_id_f88bb065_fk_api_enterprise_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_serial_number
    ADD CONSTRAINT api_serial_number_enterprise_id_f88bb065_fk_api_enterprise_id FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5742 (class 2606 OID 19814)
-- Name: api_service_detail api_service_detail_initial_position_id_70b7b3fa_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_detail
    ADD CONSTRAINT api_service_detail_initial_position_id_70b7b3fa_fk FOREIGN KEY (initial_position_id) REFERENCES public.api_location_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5743 (class 2606 OID 19819)
-- Name: api_service_detail api_service_detail_process_state_id_096f4614_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_detail
    ADD CONSTRAINT api_service_detail_process_state_id_096f4614_fk FOREIGN KEY (process_state_id) REFERENCES public.api_enterprise_process_state(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5744 (class 2606 OID 19824)
-- Name: api_service_detail api_service_detail_service_id_2ca7c7d5_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_detail
    ADD CONSTRAINT api_service_detail_service_id_2ca7c7d5_fk FOREIGN KEY (service_id) REFERENCES public.api_enterprise_service(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5745 (class 2606 OID 19829)
-- Name: api_service_location api_service_location_answer_form_id_0b8aba41_fk_api_answe; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_location
    ADD CONSTRAINT api_service_location_answer_form_id_0b8aba41_fk_api_answe FOREIGN KEY (answer_form_id) REFERENCES public.api_answer_form(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5746 (class 2606 OID 19834)
-- Name: api_service_location api_service_location_city_id_4adb5111_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_location
    ADD CONSTRAINT api_service_location_city_id_4adb5111_fk FOREIGN KEY (city_id) REFERENCES public.api_city(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5747 (class 2606 OID 19839)
-- Name: api_service_location api_service_location_country_id_1d928003_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_location
    ADD CONSTRAINT api_service_location_country_id_1d928003_fk FOREIGN KEY (country_id) REFERENCES public.api_country(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5748 (class 2606 OID 19844)
-- Name: api_service_location api_service_location_locality_id_2f008f5e_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_location
    ADD CONSTRAINT api_service_location_locality_id_2f008f5e_fk FOREIGN KEY (locality_id) REFERENCES public.api_address_locality(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5749 (class 2606 OID 19849)
-- Name: api_service_location api_service_location_neighborhood_id_4e88e6d2_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_location
    ADD CONSTRAINT api_service_location_neighborhood_id_4e88e6d2_fk FOREIGN KEY (neighborhood_id) REFERENCES public.api_address_neighborhood(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5750 (class 2606 OID 19854)
-- Name: api_service_location api_service_location_process_state_id_542c2fe9_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_location
    ADD CONSTRAINT api_service_location_process_state_id_542c2fe9_fk FOREIGN KEY (process_state_id) REFERENCES public.api_enterprise_process_state(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5751 (class 2606 OID 19859)
-- Name: api_service_location api_service_location_project_id_49b58b46_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_location
    ADD CONSTRAINT api_service_location_project_id_49b58b46_fk FOREIGN KEY (project_id) REFERENCES public.api_project_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5752 (class 2606 OID 19864)
-- Name: api_service_location api_service_location_region_id_88fd1c29_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_location
    ADD CONSTRAINT api_service_location_region_id_88fd1c29_fk FOREIGN KEY (region_id) REFERENCES public.api_region(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5753 (class 2606 OID 19869)
-- Name: api_service_location api_service_location_route_file_id_84e5c386_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_location
    ADD CONSTRAINT api_service_location_route_file_id_84e5c386_fk FOREIGN KEY (route_file_id) REFERENCES public.api_route(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5754 (class 2606 OID 19874)
-- Name: api_service_location api_service_location_service_id_20bed50d_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_location
    ADD CONSTRAINT api_service_location_service_id_20bed50d_fk FOREIGN KEY (service_id) REFERENCES public.api_enterprise_service(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5755 (class 2606 OID 19879)
-- Name: api_service_location api_service_location_upz_id_03004105_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_location
    ADD CONSTRAINT api_service_location_upz_id_03004105_fk FOREIGN KEY (upz_id) REFERENCES public.api_address_upz(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5758 (class 2606 OID 19884)
-- Name: api_service_score_answer_field api_service_score_an_answer_field_id_9798ce50_fk_api_answe; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_score_answer_field
    ADD CONSTRAINT api_service_score_an_answer_field_id_9798ce50_fk_api_answe FOREIGN KEY (answer_field_id) REFERENCES public.api_answer_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5759 (class 2606 OID 19889)
-- Name: api_service_score_answer_field api_service_score_an_profile_id_ae3bc13d_fk_api_profi; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_score_answer_field
    ADD CONSTRAINT api_service_score_an_profile_id_ae3bc13d_fk_api_profi FOREIGN KEY (profile_id) REFERENCES public.api_profile(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5756 (class 2606 OID 19894)
-- Name: api_service_score api_service_score_enterprise_id_97651df1_fk_api_enterprise_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_score
    ADD CONSTRAINT api_service_score_enterprise_id_97651df1_fk_api_enterprise_id FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5757 (class 2606 OID 19899)
-- Name: api_service_score api_service_score_user_id_b010d7a6_fk_api_user_enterprise_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_score
    ADD CONSTRAINT api_service_score_user_id_b010d7a6_fk_api_user_enterprise_id FOREIGN KEY (user_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5760 (class 2606 OID 19904)
-- Name: api_service_trazability api_service_trazability_process_id_75ede4e2_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_trazability
    ADD CONSTRAINT api_service_trazability_process_id_75ede4e2_fk FOREIGN KEY (process_id) REFERENCES public.api_enterprise_processs(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5761 (class 2606 OID 19909)
-- Name: api_service_trazability api_service_trazability_process_state_id_ff71004c_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_trazability
    ADD CONSTRAINT api_service_trazability_process_state_id_ff71004c_fk FOREIGN KEY (process_state_id) REFERENCES public.api_enterprise_process_state(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5762 (class 2606 OID 19914)
-- Name: api_service_user api_service_user_process_state_id_12fa0720_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_user
    ADD CONSTRAINT api_service_user_process_state_id_12fa0720_fk FOREIGN KEY (process_state_id) REFERENCES public.api_enterprise_process_state(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5763 (class 2606 OID 19919)
-- Name: api_service_user api_service_user_service_id_a5787e2d_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_user
    ADD CONSTRAINT api_service_user_service_id_a5787e2d_fk FOREIGN KEY (service_id) REFERENCES public.api_service_location(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5764 (class 2606 OID 19924)
-- Name: api_service_user api_service_user_user_id_a0d18d09_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_service_user
    ADD CONSTRAINT api_service_user_user_id_a0d18d09_fk FOREIGN KEY (user_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5765 (class 2606 OID 19929)
-- Name: api_sign_attempts api_sign_attempts_enterprise_id_46661e16_fk_api_enterprise_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_sign_attempts
    ADD CONSTRAINT api_sign_attempts_enterprise_id_46661e16_fk_api_enterprise_id FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5766 (class 2606 OID 19934)
-- Name: api_sign_attempts api_sign_attempts_field_type_id_b06f5f1d_fk_api_field_type_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_sign_attempts
    ADD CONSTRAINT api_sign_attempts_field_type_id_b06f5f1d_fk_api_field_type_id FOREIGN KEY (field_type_id) REFERENCES public.api_field_type(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5767 (class 2606 OID 19939)
-- Name: api_sign_email api_sign_email_answer_field_id_252e34af_fk_api_answer_field_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_sign_email
    ADD CONSTRAINT api_sign_email_answer_field_id_252e34af_fk_api_answer_field_id FOREIGN KEY (answer_field_id) REFERENCES public.api_answer_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5768 (class 2606 OID 19944)
-- Name: api_sign_otp_document api_sign_otp_document_answer_id_d0c50fc3_fk_api_answer_field_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_sign_otp_document
    ADD CONSTRAINT api_sign_otp_document_answer_id_d0c50fc3_fk_api_answer_field_id FOREIGN KEY (answer_id) REFERENCES public.api_answer_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5769 (class 2606 OID 19949)
-- Name: api_sign_profile_document api_sign_profile_doc_answer_id_ae54f3ed_fk_api_answe; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_sign_profile_document
    ADD CONSTRAINT api_sign_profile_doc_answer_id_ae54f3ed_fk_api_answe FOREIGN KEY (answer_id) REFERENCES public.api_answer_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5770 (class 2606 OID 19954)
-- Name: api_sign_profile_document api_sign_profile_document_profile_id_d6aa2737_fk_api_profile_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_sign_profile_document
    ADD CONSTRAINT api_sign_profile_document_profile_id_d6aa2737_fk_api_profile_id FOREIGN KEY (profile_id) REFERENCES public.api_profile(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5771 (class 2606 OID 19959)
-- Name: api_sign_service_api api_sign_service_api_sign_profile_documen_2098d464_fk_api_sign_; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_sign_service_api
    ADD CONSTRAINT api_sign_service_api_sign_profile_documen_2098d464_fk_api_sign_ FOREIGN KEY (sign_profile_document_id) REFERENCES public.api_sign_profile_document(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5772 (class 2606 OID 19964)
-- Name: api_sign_service_api api_sign_service_api_user_id_6221c6cf_fk_api_user_enterprise_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_sign_service_api
    ADD CONSTRAINT api_sign_service_api_user_id_6221c6cf_fk_api_user_enterprise_id FOREIGN KEY (user_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5775 (class 2606 OID 19969)
-- Name: api_signed_document_consecutive api_signed_document__answer_consecutive_i_de824464_fk_api_answe; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_signed_document_consecutive
    ADD CONSTRAINT api_signed_document__answer_consecutive_i_de824464_fk_api_answe FOREIGN KEY (answer_consecutive_id) REFERENCES public.api_answer_consecutive(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5776 (class 2606 OID 19974)
-- Name: api_signed_document_consecutive api_signed_document__created_by_id_acb804bc_fk_api_user_; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_signed_document_consecutive
    ADD CONSTRAINT api_signed_document__created_by_id_acb804bc_fk_api_user_ FOREIGN KEY (created_by_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5773 (class 2606 OID 19979)
-- Name: api_signed_document api_signed_document_answer_form_id_6f20b259_fk_api_answe; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_signed_document
    ADD CONSTRAINT api_signed_document_answer_form_id_6f20b259_fk_api_answe FOREIGN KEY (answer_form_id) REFERENCES public.api_answer_form(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5774 (class 2606 OID 19984)
-- Name: api_signed_document api_signed_document_created_by_id_37cdb125_fk_api_user_; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_signed_document
    ADD CONSTRAINT api_signed_document_created_by_id_37cdb125_fk_api_user_ FOREIGN KEY (created_by_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5777 (class 2606 OID 19989)
-- Name: api_state_answer api_state_answer_answer_field_id_d4d871bb_fk_api_answe; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_state_answer
    ADD CONSTRAINT api_state_answer_answer_field_id_d4d871bb_fk_api_answe FOREIGN KEY (answer_field_id) REFERENCES public.api_answer_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5779 (class 2606 OID 19994)
-- Name: api_subproject_parameters api_subproject_param_subproject_id_7ac25d35_fk_api_subpr; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_subproject_parameters
    ADD CONSTRAINT api_subproject_param_subproject_id_7ac25d35_fk_api_subpr FOREIGN KEY (subproject_id) REFERENCES public.api_subproject(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5778 (class 2606 OID 19999)
-- Name: api_subproject api_subproject_project_id_dbfd17b2_fk_api_project_task_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_subproject
    ADD CONSTRAINT api_subproject_project_id_dbfd17b2_fk_api_project_task_id FOREIGN KEY (project_id) REFERENCES public.api_project_task(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5780 (class 2606 OID 20004)
-- Name: api_system_log api_system_log_enterprise_id_8ede5842_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_system_log
    ADD CONSTRAINT api_system_log_enterprise_id_8ede5842_fk FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5781 (class 2606 OID 20009)
-- Name: api_task api_task_state_id_a30e0e3f_fk_api_enterprise_process_state_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_task
    ADD CONSTRAINT api_task_state_id_a30e0e3f_fk_api_enterprise_process_state_id FOREIGN KEY (state_id) REFERENCES public.api_enterprise_process_state(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5782 (class 2606 OID 20014)
-- Name: api_task api_task_subproject_id_ce1ca01c_fk_api_subproject_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_task
    ADD CONSTRAINT api_task_subproject_id_ce1ca01c_fk_api_subproject_id FOREIGN KEY (subproject_id) REFERENCES public.api_subproject(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5783 (class 2606 OID 20019)
-- Name: api_task api_task_user_id_86e750a1_fk_api_user_enterprise_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_task
    ADD CONSTRAINT api_task_user_id_86e750a1_fk_api_user_enterprise_id FOREIGN KEY (user_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5784 (class 2606 OID 20024)
-- Name: api_temp_massive_zip_file api_temp_massive_zip_massive_zip_pdf_id_71205514_fk_api_massi; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_temp_massive_zip_file
    ADD CONSTRAINT api_temp_massive_zip_massive_zip_pdf_id_71205514_fk_api_massi FOREIGN KEY (massive_zip_pdf_id) REFERENCES public.api_massive_zip_pdf(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5785 (class 2606 OID 20029)
-- Name: api_temp_massive_zip_file api_temp_massive_zip_user_id_9bc6416a_fk_api_user_; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_temp_massive_zip_file
    ADD CONSTRAINT api_temp_massive_zip_user_id_9bc6416a_fk_api_user_ FOREIGN KEY (user_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5786 (class 2606 OID 20034)
-- Name: api_traceability_user api_traceability_use_user_id_28bdd372_fk_api_user_; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_traceability_user
    ADD CONSTRAINT api_traceability_use_user_id_28bdd372_fk_api_user_ FOREIGN KEY (user_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5787 (class 2606 OID 20039)
-- Name: api_trazability_service_api api_trazability_serv_api_service_id_1a0e875b_fk_api_api_d; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_trazability_service_api
    ADD CONSTRAINT api_trazability_serv_api_service_id_1a0e875b_fk_api_api_d FOREIGN KEY (api_service_id) REFERENCES public.api_api_detail(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5788 (class 2606 OID 20044)
-- Name: api_trazability_service_api api_trazability_serv_enterprise_id_3eed9106_fk_api_enter; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_trazability_service_api
    ADD CONSTRAINT api_trazability_serv_enterprise_id_3eed9106_fk_api_enter FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5789 (class 2606 OID 20049)
-- Name: api_type_device api_type_device_enterprise_id_ef05bc11_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_type_device
    ADD CONSTRAINT api_type_device_enterprise_id_ef05bc11_fk FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5790 (class 2606 OID 20054)
-- Name: api_unique_answer api_unique_answer_answer_form_id_96dcaf5b_fk_api_answer_form_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_unique_answer
    ADD CONSTRAINT api_unique_answer_answer_form_id_96dcaf5b_fk_api_answer_form_id FOREIGN KEY (answer_form_id) REFERENCES public.api_answer_form(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5791 (class 2606 OID 20059)
-- Name: api_user_enterprise api_user_enterprise_enterprise_id_a0eb3be1_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_user_enterprise
    ADD CONSTRAINT api_user_enterprise_enterprise_id_a0eb3be1_fk FOREIGN KEY (enterprise_id) REFERENCES public.api_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5792 (class 2606 OID 20064)
-- Name: api_user_enterprise api_user_enterprise_role_enterprise_id_f5c45b94_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_user_enterprise
    ADD CONSTRAINT api_user_enterprise_role_enterprise_id_f5c45b94_fk FOREIGN KEY (role_enterprise_id) REFERENCES public.api_role_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5793 (class 2606 OID 20069)
-- Name: api_user_enterprise api_user_enterprise_role_id_aad657fd_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_user_enterprise
    ADD CONSTRAINT api_user_enterprise_role_id_aad657fd_fk FOREIGN KEY (role_id) REFERENCES public.api_role(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5794 (class 2606 OID 20074)
-- Name: api_user_enterprise api_user_enterprise_type_identification_id_3417a11a_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_user_enterprise
    ADD CONSTRAINT api_user_enterprise_type_identification_id_3417a11a_fk FOREIGN KEY (type_identification_id) REFERENCES public.api_type_identification(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5795 (class 2606 OID 20079)
-- Name: api_user_enterprise api_user_enterprise_user_id_c1eeccd9_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_user_enterprise
    ADD CONSTRAINT api_user_enterprise_user_id_c1eeccd9_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5796 (class 2606 OID 20084)
-- Name: api_user_form api_user_form_form_enterprise_id_dda7071f_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_user_form
    ADD CONSTRAINT api_user_form_form_enterprise_id_dda7071f_fk FOREIGN KEY (form_enterprise_id) REFERENCES public.api_form_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5797 (class 2606 OID 20089)
-- Name: api_user_form api_user_form_user_id_c0a216dd_fk; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_user_form
    ADD CONSTRAINT api_user_form_user_id_c0a216dd_fk FOREIGN KEY (user_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5798 (class 2606 OID 20094)
-- Name: api_user_token_factor_double api_user_token_facto_user_id_31c70900_fk_api_user_; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_user_token_factor_double
    ADD CONSTRAINT api_user_token_facto_user_id_31c70900_fk_api_user_ FOREIGN KEY (user_id) REFERENCES public.api_user_enterprise(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5799 (class 2606 OID 20099)
-- Name: api_validate_answer_form api_validate_answer__answer_form_id_4b8816d9_fk_api_answe; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_validate_answer_form
    ADD CONSTRAINT api_validate_answer__answer_form_id_4b8816d9_fk_api_answe FOREIGN KEY (answer_form_id) REFERENCES public.api_answer_form(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5800 (class 2606 OID 20104)
-- Name: api_value_parameter api_value_parameter_parameter_id_4ed88076_fk_api_parameter_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_value_parameter
    ADD CONSTRAINT api_value_parameter_parameter_id_4ed88076_fk_api_parameter_id FOREIGN KEY (parameter_id) REFERENCES public.api_parameter(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5801 (class 2606 OID 20109)
-- Name: api_video_sign_profile_doc api_video_sign_profi_sign_profile_doc_id_c692e78b_fk_api_answe; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_video_sign_profile_doc
    ADD CONSTRAINT api_video_sign_profi_sign_profile_doc_id_c692e78b_fk_api_answe FOREIGN KEY (sign_profile_doc_id) REFERENCES public.api_answer_field(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5802 (class 2606 OID 20114)
-- Name: api_visit_task_answer_form api_visit_task_answe_answer_form_id_9254e990_fk_api_answe; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_visit_task_answer_form
    ADD CONSTRAINT api_visit_task_answe_answer_form_id_9254e990_fk_api_answe FOREIGN KEY (answer_form_id) REFERENCES public.api_answer_form(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5803 (class 2606 OID 20119)
-- Name: api_visit_task_answer_form api_visit_task_answer_form_task_id_b070187b_fk_api_task_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_visit_task_answer_form
    ADD CONSTRAINT api_visit_task_answer_form_task_id_b070187b_fk_api_task_id FOREIGN KEY (task_id) REFERENCES public.api_task(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5804 (class 2606 OID 20124)
-- Name: api_zip_errors api_zip_errors_massive_zip_pdf_id_b93f5316_fk_api_massi; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.api_zip_errors
    ADD CONSTRAINT api_zip_errors_massive_zip_pdf_id_b93f5316_fk_api_massi FOREIGN KEY (massive_zip_pdf_id) REFERENCES public.api_massive_zip_pdf(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5805 (class 2606 OID 20129)
-- Name: auth_group_permissions auth_group_permissio_permission_id_84c5c92e_fk_auth_perm; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissio_permission_id_84c5c92e_fk_auth_perm FOREIGN KEY (permission_id) REFERENCES public.auth_permission(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5806 (class 2606 OID 20134)
-- Name: auth_group_permissions auth_group_permissions_group_id_b120cbf9_fk_auth_group_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissions_group_id_b120cbf9_fk_auth_group_id FOREIGN KEY (group_id) REFERENCES public.auth_group(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5807 (class 2606 OID 20139)
-- Name: auth_permission auth_permission_content_type_id_2f476e4b_fk_django_co; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.auth_permission
    ADD CONSTRAINT auth_permission_content_type_id_2f476e4b_fk_django_co FOREIGN KEY (content_type_id) REFERENCES public.django_content_type(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5808 (class 2606 OID 20144)
-- Name: auth_user_groups auth_user_groups_group_id_97559544_fk_auth_group_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.auth_user_groups
    ADD CONSTRAINT auth_user_groups_group_id_97559544_fk_auth_group_id FOREIGN KEY (group_id) REFERENCES public.auth_group(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5809 (class 2606 OID 20149)
-- Name: auth_user_groups auth_user_groups_user_id_6a12ed8b_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.auth_user_groups
    ADD CONSTRAINT auth_user_groups_user_id_6a12ed8b_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5810 (class 2606 OID 20154)
-- Name: auth_user_user_permissions auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.auth_user_user_permissions
    ADD CONSTRAINT auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm FOREIGN KEY (permission_id) REFERENCES public.auth_permission(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5811 (class 2606 OID 20159)
-- Name: auth_user_user_permissions auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.auth_user_user_permissions
    ADD CONSTRAINT auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5812 (class 2606 OID 20164)
-- Name: authtoken_token authtoken_token_user_id_35299eff_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.authtoken_token
    ADD CONSTRAINT authtoken_token_user_id_35299eff_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5813 (class 2606 OID 20169)
-- Name: django_admin_log django_admin_log_content_type_id_c4bce8eb_fk_django_co; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.django_admin_log
    ADD CONSTRAINT django_admin_log_content_type_id_c4bce8eb_fk_django_co FOREIGN KEY (content_type_id) REFERENCES public.django_content_type(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5814 (class 2606 OID 20174)
-- Name: django_admin_log django_admin_log_user_id_c564eba6_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: root
--

ALTER TABLE ONLY public.django_admin_log
    ADD CONSTRAINT django_admin_log_user_id_c564eba6_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- TOC entry 5963 (class 0 OID 0)
-- Dependencies: 5
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: root
--

REVOKE USAGE ON SCHEMA public FROM PUBLIC;
GRANT ALL ON SCHEMA public TO cloudsqlsuperuser;
GRANT ALL ON SCHEMA public TO PUBLIC;


--
-- TOC entry 5964 (class 0 OID 0)
-- Dependencies: 576
-- Name: FUNCTION pg_replication_origin_advance(text, pg_lsn); Type: ACL; Schema: pg_catalog; Owner: cloudsqladmin
--

GRANT ALL ON FUNCTION pg_catalog.pg_replication_origin_advance(text, pg_lsn) TO cloudsqlsuperuser;


--
-- TOC entry 5965 (class 0 OID 0)
-- Dependencies: 585
-- Name: FUNCTION pg_replication_origin_create(text); Type: ACL; Schema: pg_catalog; Owner: cloudsqladmin
--

GRANT ALL ON FUNCTION pg_catalog.pg_replication_origin_create(text) TO cloudsqlsuperuser;


--
-- TOC entry 5966 (class 0 OID 0)
-- Dependencies: 577
-- Name: FUNCTION pg_replication_origin_drop(text); Type: ACL; Schema: pg_catalog; Owner: cloudsqladmin
--

GRANT ALL ON FUNCTION pg_catalog.pg_replication_origin_drop(text) TO cloudsqlsuperuser;


--
-- TOC entry 5967 (class 0 OID 0)
-- Dependencies: 578
-- Name: FUNCTION pg_replication_origin_oid(text); Type: ACL; Schema: pg_catalog; Owner: cloudsqladmin
--

GRANT ALL ON FUNCTION pg_catalog.pg_replication_origin_oid(text) TO cloudsqlsuperuser;


--
-- TOC entry 5968 (class 0 OID 0)
-- Dependencies: 579
-- Name: FUNCTION pg_replication_origin_progress(text, boolean); Type: ACL; Schema: pg_catalog; Owner: cloudsqladmin
--

GRANT ALL ON FUNCTION pg_catalog.pg_replication_origin_progress(text, boolean) TO cloudsqlsuperuser;


--
-- TOC entry 5969 (class 0 OID 0)
-- Dependencies: 580
-- Name: FUNCTION pg_replication_origin_session_is_setup(); Type: ACL; Schema: pg_catalog; Owner: cloudsqladmin
--

GRANT ALL ON FUNCTION pg_catalog.pg_replication_origin_session_is_setup() TO cloudsqlsuperuser;


--
-- TOC entry 5970 (class 0 OID 0)
-- Dependencies: 581
-- Name: FUNCTION pg_replication_origin_session_progress(boolean); Type: ACL; Schema: pg_catalog; Owner: cloudsqladmin
--

GRANT ALL ON FUNCTION pg_catalog.pg_replication_origin_session_progress(boolean) TO cloudsqlsuperuser;


--
-- TOC entry 5971 (class 0 OID 0)
-- Dependencies: 586
-- Name: FUNCTION pg_replication_origin_session_reset(); Type: ACL; Schema: pg_catalog; Owner: cloudsqladmin
--

GRANT ALL ON FUNCTION pg_catalog.pg_replication_origin_session_reset() TO cloudsqlsuperuser;


--
-- TOC entry 5972 (class 0 OID 0)
-- Dependencies: 582
-- Name: FUNCTION pg_replication_origin_session_setup(text); Type: ACL; Schema: pg_catalog; Owner: cloudsqladmin
--

GRANT ALL ON FUNCTION pg_catalog.pg_replication_origin_session_setup(text) TO cloudsqlsuperuser;


--
-- TOC entry 5973 (class 0 OID 0)
-- Dependencies: 583
-- Name: FUNCTION pg_replication_origin_xact_reset(); Type: ACL; Schema: pg_catalog; Owner: cloudsqladmin
--

GRANT ALL ON FUNCTION pg_catalog.pg_replication_origin_xact_reset() TO cloudsqlsuperuser;


--
-- TOC entry 5974 (class 0 OID 0)
-- Dependencies: 584
-- Name: FUNCTION pg_replication_origin_xact_setup(pg_lsn, timestamp with time zone); Type: ACL; Schema: pg_catalog; Owner: cloudsqladmin
--

GRANT ALL ON FUNCTION pg_catalog.pg_replication_origin_xact_setup(pg_lsn, timestamp with time zone) TO cloudsqlsuperuser;


--
-- TOC entry 5975 (class 0 OID 0)
-- Dependencies: 587
-- Name: FUNCTION pg_show_replication_origin_status(OUT local_id oid, OUT external_id text, OUT remote_lsn pg_lsn, OUT local_lsn pg_lsn); Type: ACL; Schema: pg_catalog; Owner: cloudsqladmin
--

GRANT ALL ON FUNCTION pg_catalog.pg_show_replication_origin_status(OUT local_id oid, OUT external_id text, OUT remote_lsn pg_lsn, OUT local_lsn pg_lsn) TO cloudsqlsuperuser;


-- Completed on 2026-03-20 11:34:45

--
-- PostgreSQL database dump complete
--

\unrestrict vevToNXJmMTyM0lOXSVivh8zFqiiGARAxs5zxVTZW3uQttl6wIYYugZ7SLRnTRb

