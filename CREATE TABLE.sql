CREATE TABLE IF NOT EXISTS public.correspodens
(
    code_type serial NOT NULL,
    name_type character varying(100) COLLATE pg_catalog."default" NOT NULL,
    packaging character varying(50) COLLATE pg_catalog."default" NOT NULL,
    min_weight numeric(10,2) NOT NULL,
    max_weight numeric(10,2) NOT NULL,
    min_length integer NOT NULL,
    min_width integer NOT NULL,
    min_height integer NOT NULL,
    max_length integer NOT NULL,
    max_width integer NOT NULL,
    max_height integer NOT NULL,
    CONSTRAINT correspodens_pkey PRIMARY KEY (code_type)
)

CREATE TABLE IF NOT EXISTS public.stoim_otpravki
(
    code_type integer NOT NULL,
    distance character varying(50) COLLATE pg_catalog."default" NOT NULL,
    price_gramm numeric(10,2) NOT NULL,
    packaging_price numeric(10,2) NOT NULL,
    urgency numeric(10,2) NOT NULL,
    value_announcement boolean NOT NULL,
    CONSTRAINT stoim_otpravki_code_type_fkey FOREIGN KEY (code_type)
        REFERENCES public.correspodens (code_type) MATCH SIMPLE
        ON UPDATE CASCADE
        ON DELETE CASCADE
        NOT VALID
)