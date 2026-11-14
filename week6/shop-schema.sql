--
-- PostgreSQL database dump
--

\restrict 8ZnXjgPMrAKYBtKV1Lqu0UUjee9udaWQUbyHzZfv9UsbtPHQIQu11ysy8vHW2FA

-- Dumped from database version 17.11
-- Dumped by pg_dump version 18.6

-- Started on 2026-11-14 21:26:13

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
-- TOC entry 6 (class 2615 OID 17006)
-- Name: shop; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA shop;


ALTER SCHEMA shop OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 266 (class 1259 OID 17026)
-- Name: customers_shop; Type: TABLE; Schema: shop; Owner: postgres
--

CREATE TABLE shop.customers_shop (
    id integer NOT NULL,
    customer_code character varying(20) NOT NULL,
    first_name character varying(30) NOT NULL,
    last_name character varying(30) NOT NULL,
    city character varying(30) NOT NULL,
    state character varying(30) NOT NULL,
    address character varying(100) NOT NULL,
    phone_number character varying(30),
    dob date,
    email character varying(60) NOT NULL,
    created_at timestamp without time zone DEFAULT now() NOT NULL,
    customer_status character varying(30),
    CONSTRAINT customers_shop_customer_status_check CHECK (((customer_status)::text = ANY ((ARRAY['active'::character varying, 'non_active'::character varying])::text[])))
);


ALTER TABLE shop.customers_shop OWNER TO postgres;

--
-- TOC entry 265 (class 1259 OID 17025)
-- Name: customers_shop_id_seq; Type: SEQUENCE; Schema: shop; Owner: postgres
--

CREATE SEQUENCE shop.customers_shop_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE shop.customers_shop_id_seq OWNER TO postgres;

--
-- TOC entry 5185 (class 0 OID 0)
-- Dependencies: 265
-- Name: customers_shop_id_seq; Type: SEQUENCE OWNED BY; Schema: shop; Owner: postgres
--

ALTER SEQUENCE shop.customers_shop_id_seq OWNED BY shop.customers_shop.id;


--
-- TOC entry 276 (class 1259 OID 17111)
-- Name: invoice_items_shop; Type: TABLE; Schema: shop; Owner: postgres
--

CREATE TABLE shop.invoice_items_shop (
    id integer NOT NULL,
    product_id integer NOT NULL,
    invoice_id integer NOT NULL,
    quantity bigint NOT NULL,
    sales_price numeric(10,2) NOT NULL,
    CONSTRAINT invoice_items_shop_quantity_check CHECK ((quantity > 0)),
    CONSTRAINT invoice_items_shop_sales_price_check CHECK ((sales_price >= (0)::numeric))
);


ALTER TABLE shop.invoice_items_shop OWNER TO postgres;

--
-- TOC entry 275 (class 1259 OID 17110)
-- Name: invoice_items_shop_id_seq; Type: SEQUENCE; Schema: shop; Owner: postgres
--

CREATE SEQUENCE shop.invoice_items_shop_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE shop.invoice_items_shop_id_seq OWNER TO postgres;

--
-- TOC entry 5186 (class 0 OID 0)
-- Dependencies: 275
-- Name: invoice_items_shop_id_seq; Type: SEQUENCE OWNED BY; Schema: shop; Owner: postgres
--

ALTER SEQUENCE shop.invoice_items_shop_id_seq OWNED BY shop.invoice_items_shop.id;


--
-- TOC entry 264 (class 1259 OID 17017)
-- Name: invoice_status; Type: TABLE; Schema: shop; Owner: postgres
--

CREATE TABLE shop.invoice_status (
    id integer NOT NULL,
    status character varying(20) NOT NULL
);


ALTER TABLE shop.invoice_status OWNER TO postgres;

--
-- TOC entry 263 (class 1259 OID 17016)
-- Name: invoice_status_id_seq; Type: SEQUENCE; Schema: shop; Owner: postgres
--

CREATE SEQUENCE shop.invoice_status_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE shop.invoice_status_id_seq OWNER TO postgres;

--
-- TOC entry 5187 (class 0 OID 0)
-- Dependencies: 263
-- Name: invoice_status_id_seq; Type: SEQUENCE OWNED BY; Schema: shop; Owner: postgres
--

ALTER SEQUENCE shop.invoice_status_id_seq OWNED BY shop.invoice_status.id;


--
-- TOC entry 274 (class 1259 OID 17086)
-- Name: invoices_shop; Type: TABLE; Schema: shop; Owner: postgres
--

CREATE TABLE shop.invoices_shop (
    id integer NOT NULL,
    invoice_number character varying(20) NOT NULL,
    customer_id integer NOT NULL,
    staff_id integer NOT NULL,
    invoice_status_id integer NOT NULL,
    invoice_date date DEFAULT CURRENT_DATE NOT NULL
);


ALTER TABLE shop.invoices_shop OWNER TO postgres;

--
-- TOC entry 273 (class 1259 OID 17085)
-- Name: invoices_shop_id_seq; Type: SEQUENCE; Schema: shop; Owner: postgres
--

CREATE SEQUENCE shop.invoices_shop_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE shop.invoices_shop_id_seq OWNER TO postgres;

--
-- TOC entry 5188 (class 0 OID 0)
-- Dependencies: 273
-- Name: invoices_shop_id_seq; Type: SEQUENCE OWNED BY; Schema: shop; Owner: postgres
--

ALTER SEQUENCE shop.invoices_shop_id_seq OWNED BY shop.invoices_shop.id;


--
-- TOC entry 278 (class 1259 OID 17132)
-- Name: payments_shop; Type: TABLE; Schema: shop; Owner: postgres
--

CREATE TABLE shop.payments_shop (
    id integer NOT NULL,
    payment_code character varying(20) NOT NULL,
    invoice_id integer NOT NULL,
    amount numeric(10,2) NOT NULL,
    payment_date date DEFAULT CURRENT_DATE NOT NULL,
    payment_method character varying(20) NOT NULL,
    status character varying(10) NOT NULL,
    CONSTRAINT payments_shop_amount_check CHECK ((amount > (0)::numeric)),
    CONSTRAINT payments_shop_payment_method_check CHECK (((payment_method)::text = ANY ((ARRAY['card'::character varying, 'cash'::character varying, 'transfer'::character varying])::text[]))),
    CONSTRAINT payments_shop_status_check CHECK (((status)::text = ANY ((ARRAY['pending'::character varying, 'complete'::character varying, 'failed'::character varying])::text[])))
);


ALTER TABLE shop.payments_shop OWNER TO postgres;

--
-- TOC entry 277 (class 1259 OID 17131)
-- Name: payments_shop_id_seq; Type: SEQUENCE; Schema: shop; Owner: postgres
--

CREATE SEQUENCE shop.payments_shop_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE shop.payments_shop_id_seq OWNER TO postgres;

--
-- TOC entry 5189 (class 0 OID 0)
-- Dependencies: 277
-- Name: payments_shop_id_seq; Type: SEQUENCE OWNED BY; Schema: shop; Owner: postgres
--

ALTER SEQUENCE shop.payments_shop_id_seq OWNED BY shop.payments_shop.id;


--
-- TOC entry 262 (class 1259 OID 17008)
-- Name: product_categories; Type: TABLE; Schema: shop; Owner: postgres
--

CREATE TABLE shop.product_categories (
    id integer NOT NULL,
    name character varying(30) NOT NULL
);


ALTER TABLE shop.product_categories OWNER TO postgres;

--
-- TOC entry 261 (class 1259 OID 17007)
-- Name: product_categories_id_seq; Type: SEQUENCE; Schema: shop; Owner: postgres
--

CREATE SEQUENCE shop.product_categories_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE shop.product_categories_id_seq OWNER TO postgres;

--
-- TOC entry 5190 (class 0 OID 0)
-- Dependencies: 261
-- Name: product_categories_id_seq; Type: SEQUENCE OWNED BY; Schema: shop; Owner: postgres
--

ALTER SEQUENCE shop.product_categories_id_seq OWNED BY shop.product_categories.id;


--
-- TOC entry 272 (class 1259 OID 17069)
-- Name: products_shop; Type: TABLE; Schema: shop; Owner: postgres
--

CREATE TABLE shop.products_shop (
    id integer NOT NULL,
    product_code character varying(20) NOT NULL,
    name character varying(30) NOT NULL,
    price numeric(10,2) NOT NULL,
    category_id integer NOT NULL,
    description character varying(60),
    quantity bigint DEFAULT 0 NOT NULL,
    CONSTRAINT products_shop_price_check CHECK ((price >= (0)::numeric)),
    CONSTRAINT products_shop_quantity_check CHECK ((quantity >= 0))
);


ALTER TABLE shop.products_shop OWNER TO postgres;

--
-- TOC entry 271 (class 1259 OID 17068)
-- Name: products_shop_id_seq; Type: SEQUENCE; Schema: shop; Owner: postgres
--

CREATE SEQUENCE shop.products_shop_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE shop.products_shop_id_seq OWNER TO postgres;

--
-- TOC entry 5191 (class 0 OID 0)
-- Dependencies: 271
-- Name: products_shop_id_seq; Type: SEQUENCE OWNED BY; Schema: shop; Owner: postgres
--

ALTER SEQUENCE shop.products_shop_id_seq OWNED BY shop.products_shop.id;


--
-- TOC entry 268 (class 1259 OID 17041)
-- Name: staff_shop; Type: TABLE; Schema: shop; Owner: postgres
--

CREATE TABLE shop.staff_shop (
    id integer NOT NULL,
    staff_code character varying(20) NOT NULL,
    first_name character varying(30) NOT NULL,
    last_name character varying(30) NOT NULL,
    job_title character varying(30) NOT NULL,
    city character varying(30) NOT NULL,
    state character varying(30) NOT NULL,
    address character varying(100) NOT NULL,
    phone_number character varying(30),
    dob date,
    email character varying(60) NOT NULL,
    created_at timestamp without time zone DEFAULT now() NOT NULL,
    employee_status character varying(30) NOT NULL,
    CONSTRAINT staff_shop_employee_status_check CHECK (((employee_status)::text = ANY ((ARRAY['active'::character varying, 'non_active'::character varying])::text[])))
);


ALTER TABLE shop.staff_shop OWNER TO postgres;

--
-- TOC entry 267 (class 1259 OID 17040)
-- Name: staff_shop_id_seq; Type: SEQUENCE; Schema: shop; Owner: postgres
--

CREATE SEQUENCE shop.staff_shop_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE shop.staff_shop_id_seq OWNER TO postgres;

--
-- TOC entry 5192 (class 0 OID 0)
-- Dependencies: 267
-- Name: staff_shop_id_seq; Type: SEQUENCE OWNED BY; Schema: shop; Owner: postgres
--

ALTER SEQUENCE shop.staff_shop_id_seq OWNED BY shop.staff_shop.id;


--
-- TOC entry 270 (class 1259 OID 17056)
-- Name: suppliers_shop; Type: TABLE; Schema: shop; Owner: postgres
--

CREATE TABLE shop.suppliers_shop (
    id integer NOT NULL,
    supplier_code character varying(20) NOT NULL,
    name character varying(60) NOT NULL,
    city character varying(30) NOT NULL,
    state character varying(30) NOT NULL,
    address character varying(100) NOT NULL,
    phone_number character varying(30),
    email character varying(60) NOT NULL
);


ALTER TABLE shop.suppliers_shop OWNER TO postgres;

--
-- TOC entry 269 (class 1259 OID 17055)
-- Name: suppliers_shop_id_seq; Type: SEQUENCE; Schema: shop; Owner: postgres
--

CREATE SEQUENCE shop.suppliers_shop_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE shop.suppliers_shop_id_seq OWNER TO postgres;

--
-- TOC entry 5193 (class 0 OID 0)
-- Dependencies: 269
-- Name: suppliers_shop_id_seq; Type: SEQUENCE OWNED BY; Schema: shop; Owner: postgres
--

ALTER SEQUENCE shop.suppliers_shop_id_seq OWNED BY shop.suppliers_shop.id;


--
-- TOC entry 280 (class 1259 OID 17150)
-- Name: supplies_shop; Type: TABLE; Schema: shop; Owner: postgres
--

CREATE TABLE shop.supplies_shop (
    id integer NOT NULL,
    supply_date date DEFAULT CURRENT_DATE NOT NULL,
    unit_cost numeric(10,2) NOT NULL,
    quantity bigint NOT NULL,
    supplier_id integer NOT NULL,
    product_id integer NOT NULL,
    CONSTRAINT supplies_shop_quantity_check CHECK ((quantity > 0)),
    CONSTRAINT supplies_shop_unit_cost_check CHECK ((unit_cost >= (0)::numeric))
);


ALTER TABLE shop.supplies_shop OWNER TO postgres;

--
-- TOC entry 279 (class 1259 OID 17149)
-- Name: supplies_shop_id_seq; Type: SEQUENCE; Schema: shop; Owner: postgres
--

CREATE SEQUENCE shop.supplies_shop_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE shop.supplies_shop_id_seq OWNER TO postgres;

--
-- TOC entry 5194 (class 0 OID 0)
-- Dependencies: 279
-- Name: supplies_shop_id_seq; Type: SEQUENCE OWNED BY; Schema: shop; Owner: postgres
--

ALTER SEQUENCE shop.supplies_shop_id_seq OWNED BY shop.supplies_shop.id;


--
-- TOC entry 4930 (class 2604 OID 17029)
-- Name: customers_shop id; Type: DEFAULT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.customers_shop ALTER COLUMN id SET DEFAULT nextval('shop.customers_shop_id_seq'::regclass);


--
-- TOC entry 4939 (class 2604 OID 17114)
-- Name: invoice_items_shop id; Type: DEFAULT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.invoice_items_shop ALTER COLUMN id SET DEFAULT nextval('shop.invoice_items_shop_id_seq'::regclass);


--
-- TOC entry 4929 (class 2604 OID 17020)
-- Name: invoice_status id; Type: DEFAULT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.invoice_status ALTER COLUMN id SET DEFAULT nextval('shop.invoice_status_id_seq'::regclass);


--
-- TOC entry 4937 (class 2604 OID 17089)
-- Name: invoices_shop id; Type: DEFAULT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.invoices_shop ALTER COLUMN id SET DEFAULT nextval('shop.invoices_shop_id_seq'::regclass);


--
-- TOC entry 4940 (class 2604 OID 17135)
-- Name: payments_shop id; Type: DEFAULT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.payments_shop ALTER COLUMN id SET DEFAULT nextval('shop.payments_shop_id_seq'::regclass);


--
-- TOC entry 4928 (class 2604 OID 17011)
-- Name: product_categories id; Type: DEFAULT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.product_categories ALTER COLUMN id SET DEFAULT nextval('shop.product_categories_id_seq'::regclass);


--
-- TOC entry 4935 (class 2604 OID 17072)
-- Name: products_shop id; Type: DEFAULT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.products_shop ALTER COLUMN id SET DEFAULT nextval('shop.products_shop_id_seq'::regclass);


--
-- TOC entry 4932 (class 2604 OID 17044)
-- Name: staff_shop id; Type: DEFAULT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.staff_shop ALTER COLUMN id SET DEFAULT nextval('shop.staff_shop_id_seq'::regclass);


--
-- TOC entry 4934 (class 2604 OID 17059)
-- Name: suppliers_shop id; Type: DEFAULT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.suppliers_shop ALTER COLUMN id SET DEFAULT nextval('shop.suppliers_shop_id_seq'::regclass);


--
-- TOC entry 4942 (class 2604 OID 17153)
-- Name: supplies_shop id; Type: DEFAULT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.supplies_shop ALTER COLUMN id SET DEFAULT nextval('shop.supplies_shop_id_seq'::regclass);


--
-- TOC entry 5165 (class 0 OID 17026)
-- Dependencies: 266
-- Data for Name: customers_shop; Type: TABLE DATA; Schema: shop; Owner: postgres
--

COPY shop.customers_shop (id, customer_code, first_name, last_name, city, state, address, phone_number, dob, email, created_at, customer_status) FROM stdin;
\.


--
-- TOC entry 5175 (class 0 OID 17111)
-- Dependencies: 276
-- Data for Name: invoice_items_shop; Type: TABLE DATA; Schema: shop; Owner: postgres
--

COPY shop.invoice_items_shop (id, product_id, invoice_id, quantity, sales_price) FROM stdin;
\.


--
-- TOC entry 5163 (class 0 OID 17017)
-- Dependencies: 264
-- Data for Name: invoice_status; Type: TABLE DATA; Schema: shop; Owner: postgres
--

COPY shop.invoice_status (id, status) FROM stdin;
\.


--
-- TOC entry 5173 (class 0 OID 17086)
-- Dependencies: 274
-- Data for Name: invoices_shop; Type: TABLE DATA; Schema: shop; Owner: postgres
--

COPY shop.invoices_shop (id, invoice_number, customer_id, staff_id, invoice_status_id, invoice_date) FROM stdin;
\.


--
-- TOC entry 5177 (class 0 OID 17132)
-- Dependencies: 278
-- Data for Name: payments_shop; Type: TABLE DATA; Schema: shop; Owner: postgres
--

COPY shop.payments_shop (id, payment_code, invoice_id, amount, payment_date, payment_method, status) FROM stdin;
\.


--
-- TOC entry 5161 (class 0 OID 17008)
-- Dependencies: 262
-- Data for Name: product_categories; Type: TABLE DATA; Schema: shop; Owner: postgres
--

COPY shop.product_categories (id, name) FROM stdin;
\.


--
-- TOC entry 5171 (class 0 OID 17069)
-- Dependencies: 272
-- Data for Name: products_shop; Type: TABLE DATA; Schema: shop; Owner: postgres
--

COPY shop.products_shop (id, product_code, name, price, category_id, description, quantity) FROM stdin;
\.


--
-- TOC entry 5167 (class 0 OID 17041)
-- Dependencies: 268
-- Data for Name: staff_shop; Type: TABLE DATA; Schema: shop; Owner: postgres
--

COPY shop.staff_shop (id, staff_code, first_name, last_name, job_title, city, state, address, phone_number, dob, email, created_at, employee_status) FROM stdin;
\.


--
-- TOC entry 5169 (class 0 OID 17056)
-- Dependencies: 270
-- Data for Name: suppliers_shop; Type: TABLE DATA; Schema: shop; Owner: postgres
--

COPY shop.suppliers_shop (id, supplier_code, name, city, state, address, phone_number, email) FROM stdin;
\.


--
-- TOC entry 5179 (class 0 OID 17150)
-- Dependencies: 280
-- Data for Name: supplies_shop; Type: TABLE DATA; Schema: shop; Owner: postgres
--

COPY shop.supplies_shop (id, supply_date, unit_cost, quantity, supplier_id, product_id) FROM stdin;
\.


--
-- TOC entry 5195 (class 0 OID 0)
-- Dependencies: 265
-- Name: customers_shop_id_seq; Type: SEQUENCE SET; Schema: shop; Owner: postgres
--

SELECT pg_catalog.setval('shop.customers_shop_id_seq', 1, false);


--
-- TOC entry 5196 (class 0 OID 0)
-- Dependencies: 275
-- Name: invoice_items_shop_id_seq; Type: SEQUENCE SET; Schema: shop; Owner: postgres
--

SELECT pg_catalog.setval('shop.invoice_items_shop_id_seq', 1, false);


--
-- TOC entry 5197 (class 0 OID 0)
-- Dependencies: 263
-- Name: invoice_status_id_seq; Type: SEQUENCE SET; Schema: shop; Owner: postgres
--

SELECT pg_catalog.setval('shop.invoice_status_id_seq', 1, false);


--
-- TOC entry 5198 (class 0 OID 0)
-- Dependencies: 273
-- Name: invoices_shop_id_seq; Type: SEQUENCE SET; Schema: shop; Owner: postgres
--

SELECT pg_catalog.setval('shop.invoices_shop_id_seq', 1, false);


--
-- TOC entry 5199 (class 0 OID 0)
-- Dependencies: 277
-- Name: payments_shop_id_seq; Type: SEQUENCE SET; Schema: shop; Owner: postgres
--

SELECT pg_catalog.setval('shop.payments_shop_id_seq', 1, false);


--
-- TOC entry 5200 (class 0 OID 0)
-- Dependencies: 261
-- Name: product_categories_id_seq; Type: SEQUENCE SET; Schema: shop; Owner: postgres
--

SELECT pg_catalog.setval('shop.product_categories_id_seq', 1, false);


--
-- TOC entry 5201 (class 0 OID 0)
-- Dependencies: 271
-- Name: products_shop_id_seq; Type: SEQUENCE SET; Schema: shop; Owner: postgres
--

SELECT pg_catalog.setval('shop.products_shop_id_seq', 1, false);


--
-- TOC entry 5202 (class 0 OID 0)
-- Dependencies: 267
-- Name: staff_shop_id_seq; Type: SEQUENCE SET; Schema: shop; Owner: postgres
--

SELECT pg_catalog.setval('shop.staff_shop_id_seq', 1, false);


--
-- TOC entry 5203 (class 0 OID 0)
-- Dependencies: 269
-- Name: suppliers_shop_id_seq; Type: SEQUENCE SET; Schema: shop; Owner: postgres
--

SELECT pg_catalog.setval('shop.suppliers_shop_id_seq', 1, false);


--
-- TOC entry 5204 (class 0 OID 0)
-- Dependencies: 279
-- Name: supplies_shop_id_seq; Type: SEQUENCE SET; Schema: shop; Owner: postgres
--

SELECT pg_catalog.setval('shop.supplies_shop_id_seq', 1, false);


--
-- TOC entry 4964 (class 2606 OID 17035)
-- Name: customers_shop customers_shop_customer_code_key; Type: CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.customers_shop
    ADD CONSTRAINT customers_shop_customer_code_key UNIQUE (customer_code);


--
-- TOC entry 4966 (class 2606 OID 17039)
-- Name: customers_shop customers_shop_email_key; Type: CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.customers_shop
    ADD CONSTRAINT customers_shop_email_key UNIQUE (email);


--
-- TOC entry 4968 (class 2606 OID 17037)
-- Name: customers_shop customers_shop_phone_number_key; Type: CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.customers_shop
    ADD CONSTRAINT customers_shop_phone_number_key UNIQUE (phone_number);


--
-- TOC entry 4970 (class 2606 OID 17033)
-- Name: customers_shop customers_shop_pkey; Type: CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.customers_shop
    ADD CONSTRAINT customers_shop_pkey PRIMARY KEY (id);


--
-- TOC entry 4996 (class 2606 OID 17120)
-- Name: invoice_items_shop invoice_items_shop_invoice_id_product_id_key; Type: CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.invoice_items_shop
    ADD CONSTRAINT invoice_items_shop_invoice_id_product_id_key UNIQUE (invoice_id, product_id);


--
-- TOC entry 4998 (class 2606 OID 17118)
-- Name: invoice_items_shop invoice_items_shop_pkey; Type: CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.invoice_items_shop
    ADD CONSTRAINT invoice_items_shop_pkey PRIMARY KEY (id);


--
-- TOC entry 4960 (class 2606 OID 17022)
-- Name: invoice_status invoice_status_pkey; Type: CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.invoice_status
    ADD CONSTRAINT invoice_status_pkey PRIMARY KEY (id);


--
-- TOC entry 4962 (class 2606 OID 17024)
-- Name: invoice_status invoice_status_status_key; Type: CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.invoice_status
    ADD CONSTRAINT invoice_status_status_key UNIQUE (status);


--
-- TOC entry 4992 (class 2606 OID 17094)
-- Name: invoices_shop invoices_shop_invoice_number_key; Type: CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.invoices_shop
    ADD CONSTRAINT invoices_shop_invoice_number_key UNIQUE (invoice_number);


--
-- TOC entry 4994 (class 2606 OID 17092)
-- Name: invoices_shop invoices_shop_pkey; Type: CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.invoices_shop
    ADD CONSTRAINT invoices_shop_pkey PRIMARY KEY (id);


--
-- TOC entry 5000 (class 2606 OID 17143)
-- Name: payments_shop payments_shop_payment_code_key; Type: CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.payments_shop
    ADD CONSTRAINT payments_shop_payment_code_key UNIQUE (payment_code);


--
-- TOC entry 5002 (class 2606 OID 17141)
-- Name: payments_shop payments_shop_pkey; Type: CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.payments_shop
    ADD CONSTRAINT payments_shop_pkey PRIMARY KEY (id);


--
-- TOC entry 4956 (class 2606 OID 17015)
-- Name: product_categories product_categories_name_key; Type: CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.product_categories
    ADD CONSTRAINT product_categories_name_key UNIQUE (name);


--
-- TOC entry 4958 (class 2606 OID 17013)
-- Name: product_categories product_categories_pkey; Type: CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.product_categories
    ADD CONSTRAINT product_categories_pkey PRIMARY KEY (id);


--
-- TOC entry 4988 (class 2606 OID 17077)
-- Name: products_shop products_shop_pkey; Type: CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.products_shop
    ADD CONSTRAINT products_shop_pkey PRIMARY KEY (id);


--
-- TOC entry 4990 (class 2606 OID 17079)
-- Name: products_shop products_shop_product_code_key; Type: CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.products_shop
    ADD CONSTRAINT products_shop_product_code_key UNIQUE (product_code);


--
-- TOC entry 4972 (class 2606 OID 17054)
-- Name: staff_shop staff_shop_email_key; Type: CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.staff_shop
    ADD CONSTRAINT staff_shop_email_key UNIQUE (email);


--
-- TOC entry 4974 (class 2606 OID 17052)
-- Name: staff_shop staff_shop_phone_number_key; Type: CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.staff_shop
    ADD CONSTRAINT staff_shop_phone_number_key UNIQUE (phone_number);


--
-- TOC entry 4976 (class 2606 OID 17048)
-- Name: staff_shop staff_shop_pkey; Type: CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.staff_shop
    ADD CONSTRAINT staff_shop_pkey PRIMARY KEY (id);


--
-- TOC entry 4978 (class 2606 OID 17050)
-- Name: staff_shop staff_shop_staff_code_key; Type: CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.staff_shop
    ADD CONSTRAINT staff_shop_staff_code_key UNIQUE (staff_code);


--
-- TOC entry 4980 (class 2606 OID 17067)
-- Name: suppliers_shop suppliers_shop_email_key; Type: CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.suppliers_shop
    ADD CONSTRAINT suppliers_shop_email_key UNIQUE (email);


--
-- TOC entry 4982 (class 2606 OID 17065)
-- Name: suppliers_shop suppliers_shop_phone_number_key; Type: CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.suppliers_shop
    ADD CONSTRAINT suppliers_shop_phone_number_key UNIQUE (phone_number);


--
-- TOC entry 4984 (class 2606 OID 17061)
-- Name: suppliers_shop suppliers_shop_pkey; Type: CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.suppliers_shop
    ADD CONSTRAINT suppliers_shop_pkey PRIMARY KEY (id);


--
-- TOC entry 4986 (class 2606 OID 17063)
-- Name: suppliers_shop suppliers_shop_supplier_code_key; Type: CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.suppliers_shop
    ADD CONSTRAINT suppliers_shop_supplier_code_key UNIQUE (supplier_code);


--
-- TOC entry 5004 (class 2606 OID 17158)
-- Name: supplies_shop supplies_shop_pkey; Type: CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.supplies_shop
    ADD CONSTRAINT supplies_shop_pkey PRIMARY KEY (id);


--
-- TOC entry 5009 (class 2606 OID 17126)
-- Name: invoice_items_shop invoice_items_shop_invoice_id_fkey; Type: FK CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.invoice_items_shop
    ADD CONSTRAINT invoice_items_shop_invoice_id_fkey FOREIGN KEY (invoice_id) REFERENCES shop.invoices_shop(id);


--
-- TOC entry 5010 (class 2606 OID 17121)
-- Name: invoice_items_shop invoice_items_shop_product_id_fkey; Type: FK CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.invoice_items_shop
    ADD CONSTRAINT invoice_items_shop_product_id_fkey FOREIGN KEY (product_id) REFERENCES shop.products_shop(id);


--
-- TOC entry 5006 (class 2606 OID 17095)
-- Name: invoices_shop invoices_shop_customer_id_fkey; Type: FK CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.invoices_shop
    ADD CONSTRAINT invoices_shop_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES shop.customers_shop(id);


--
-- TOC entry 5007 (class 2606 OID 17105)
-- Name: invoices_shop invoices_shop_invoice_status_id_fkey; Type: FK CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.invoices_shop
    ADD CONSTRAINT invoices_shop_invoice_status_id_fkey FOREIGN KEY (invoice_status_id) REFERENCES shop.invoice_status(id);


--
-- TOC entry 5008 (class 2606 OID 17100)
-- Name: invoices_shop invoices_shop_staff_id_fkey; Type: FK CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.invoices_shop
    ADD CONSTRAINT invoices_shop_staff_id_fkey FOREIGN KEY (staff_id) REFERENCES shop.staff_shop(id);


--
-- TOC entry 5011 (class 2606 OID 17144)
-- Name: payments_shop payments_shop_invoice_id_fkey; Type: FK CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.payments_shop
    ADD CONSTRAINT payments_shop_invoice_id_fkey FOREIGN KEY (invoice_id) REFERENCES shop.invoices_shop(id);


--
-- TOC entry 5005 (class 2606 OID 17080)
-- Name: products_shop products_shop_category_id_fkey; Type: FK CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.products_shop
    ADD CONSTRAINT products_shop_category_id_fkey FOREIGN KEY (category_id) REFERENCES shop.product_categories(id);


--
-- TOC entry 5012 (class 2606 OID 17164)
-- Name: supplies_shop supplies_shop_product_id_fkey; Type: FK CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.supplies_shop
    ADD CONSTRAINT supplies_shop_product_id_fkey FOREIGN KEY (product_id) REFERENCES shop.products_shop(id);


--
-- TOC entry 5013 (class 2606 OID 17159)
-- Name: supplies_shop supplies_shop_supplier_id_fkey; Type: FK CONSTRAINT; Schema: shop; Owner: postgres
--

ALTER TABLE ONLY shop.supplies_shop
    ADD CONSTRAINT supplies_shop_supplier_id_fkey FOREIGN KEY (supplier_id) REFERENCES shop.suppliers_shop(id);


-- Completed on 2026-11-14 21:26:13

--
-- PostgreSQL database dump complete
--

\unrestrict 8ZnXjgPMrAKYBtKV1Lqu0UUjee9udaWQUbyHzZfv9UsbtPHQIQu11ysy8vHW2FA

