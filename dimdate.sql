CREATE SCHEMA dvddw;

CREATE TABLE dvddw.dim_date (
    date_key INT PRIMARY KEY,
    full_date DATE NOT NULL UNIQUE,
    day_of_week SMALLINT NOT NULL,
    day_name VARCHAR(9) NOT NULL,
    day_of_month SMALLINT NOT NULL,
    day_of_year SMALLINT NOT NULL,
    week_of_year SMALLINT NOT NULL,
    month SMALLINT NOT NULL,
    month_name VARCHAR(9) NOT NULL,
    quarter SMALLINT NOT NULL,
    quarter_name VARCHAR(6) NOT NULL,
    year SMALLINT NOT NULL,
    is_weekend BOOLEAN NOT NULL
);

--populate dvddw.dim_date
INSERT INTO dvddw.dim_date (
    date_key, full_date, day_of_week, day_name, day_of_month, day_of_year, week_of_year,
    month, month_name, quarter, quarter_name, year, is_weekend
)
SELECT
    TO_CHAR(day, 'YYYYMMDD')::INT AS date_key,
    day::DATE AS full_date,
    EXTRACT(DOW FROM day) AS day_of_week,
    TRIM(TO_CHAR(day, 'Day')) AS day_name,
    EXTRACT(DAY FROM day) AS day_of_month,
    EXTRACT(DOY FROM day) AS day_of_year,
    EXTRACT(WEEK FROM day) AS week_of_year,
    EXTRACT(MONTH FROM day) AS month,
    TRIM(TO_CHAR(day, 'Month')) AS month_name,
    EXTRACT(QUARTER FROM day) AS quarter,
    'Q' || EXTRACT(QUARTER FROM day) AS quarter_name,
EXTRACT(YEAR FROM day) AS year,
    CASE WHEN EXTRACT(DOW FROM day) IN (0, 6) THEN TRUE ELSE FALSE END AS is_weekend
FROM
    GENERATE_SERIES('2005-01-01'::DATE, '2030-12-31'::DATE, '1 day'::INTERVAL) AS day;

-- Create dvddw.dim_customer table
CREATE TABLE dvddw.dim_customer (
    customer_key SERIAL PRIMARY KEY,
    customer_id INT NOT NULL UNIQUE, -- Original ID for lookup in customer table
    first_name VARCHAR(45) NOT NULL,
    last_name VARCHAR(45) NOT NULL,
    email VARCHAR(50),
    address VARCHAR(50) NOT NULL,
    address2 VARCHAR(50),
    district VARCHAR(20) NOT NULL,
    city VARCHAR(50) NOT NULL,
    country VARCHAR(50) NOT NULL,
    postal_code VARCHAR(10),
    phone VARCHAR(20) NOT NULL,
    active_status VARCHAR(10) NOT NULL
);	

-- Populate dvddw.dim_customer
INSERT INTO dvddw.dim_customer (
    customer_id, first_name, last_name, email, address, address2, district,
    city, country, postal_code, phone, active_status
)

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    a.address,
    a.address2,
    a.district,
    ci.city,
    co.country,
    a.postal_code,
    a.phone,
    CASE WHEN c.activebool THEN 'active' ELSE 'inactive' END AS active_status
FROM
    public.customer AS c
JOIN
    public.address AS a ON c.address_id = a.address_id
JOIN
    public.city AS ci ON a.city_id = ci.city_id
JOIN
    public.country AS co ON ci.country_id = co.country_id;

