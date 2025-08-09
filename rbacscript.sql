--for admin
-- Grant all privileges on the entire database
GRANT ALL PRIVILEGES ON DATABASE dvdrental TO admin;

-- Grant all privileges on the schema
GRANT ALL PRIVILEGES ON SCHEMA dvddw TO admin;

-- Grant all privileges on all tables in the schema
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA dvddw TO admin;

-- Grant all privileges on sequences (for SERIAL/BIGSERIAL)
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA dvddw TO admin;

--for data engineer
-- Usage on schema
GRANT USAGE ON SCHEMA dvddw TO data_engineer;

-- Create, insert, update, and delete permissions on all tables
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA dvddw TO data_engineer;

-- Allow usage and updates of sequences
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA dvddw TO data_engineer;


--for data analyst
-- Usage on schema
GRANT USAGE ON SCHEMA dvddw TO data_analyst;

-- Select access on all tables
GRANT SELECT ON ALL TABLES IN SCHEMA dvddw TO data_analyst;

-- Select access on sequences if needed for analysis (e.g., row counts via currval)
GRANT SELECT ON ALL SEQUENCES IN SCHEMA dvddw TO data_analyst;

