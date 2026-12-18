-- Modelo relacional P1, versión 1.
CREATE SCHEMA IF NOT EXISTS crm_p1 AUTHORIZATION p1_owner;
REVOKE CREATE ON SCHEMA public FROM PUBLIC;
CREATE TABLE IF NOT EXISTS crm_p1.accounts (
 account text PRIMARY KEY CHECK(btrim(account)<>''),
 sector text NOT NULL CHECK(btrim(sector)<>''),
 year_established smallint NOT NULL CHECK(year_established BETWEEN 1 AND 9999),
 revenue numeric(20,2) NOT NULL CHECK(revenue>=0),
 employees bigint NOT NULL CHECK(employees>=0),
 office_location text NOT NULL CHECK(btrim(office_location)<>''),
 subsidiary_of text REFERENCES crm_p1.accounts(account) DEFERRABLE INITIALLY DEFERRED,
 CHECK(subsidiary_of IS NULL OR subsidiary_of<>account)
);
CREATE TABLE IF NOT EXISTS crm_p1.products (
 product text PRIMARY KEY CHECK(btrim(product)<>''),series text NOT NULL CHECK(btrim(series)<>''),
 sales_price numeric(20,2) NOT NULL CHECK(sales_price>0)
);
CREATE TABLE IF NOT EXISTS crm_p1.sales_teams (
 sales_agent text PRIMARY KEY CHECK(btrim(sales_agent)<>''),manager text NOT NULL CHECK(btrim(manager)<>''),
 regional_office text NOT NULL CHECK(btrim(regional_office)<>'')
);
CREATE TABLE IF NOT EXISTS crm_p1.opportunities (
 opportunity_id text PRIMARY KEY CHECK(btrim(opportunity_id)<>''),
 sales_agent text NOT NULL REFERENCES crm_p1.sales_teams(sales_agent),
 product text NOT NULL REFERENCES crm_p1.products(product),account text REFERENCES crm_p1.accounts(account),
 deal_stage text NOT NULL CHECK(deal_stage IN('Prospecting','Engaging','Won','Lost')),
 engage_date date,close_date date,close_value numeric(20,2) CHECK(close_value>=0),
 CHECK(deal_stage='Prospecting' OR engage_date IS NOT NULL),
 CHECK(deal_stage NOT IN('Won','Lost') OR (account IS NOT NULL AND close_date IS NOT NULL AND close_value IS NOT NULL)),
 CHECK(close_date IS NULL OR engage_date IS NULL OR close_date>=engage_date)
);
CREATE TABLE IF NOT EXISTS crm_p1.source_fields (
 table_name text NOT NULL CHECK(btrim(table_name)<>''),field_name text NOT NULL CHECK(btrim(field_name)<>''),
 description text NOT NULL CHECK(btrim(description)<>''),PRIMARY KEY(table_name,field_name)
);
CREATE TABLE IF NOT EXISTS crm_p1.load_registry (
 delivery_id text PRIMARY KEY,dataset_version text NOT NULL,
 schema_version integer NOT NULL CHECK(schema_version=1),manifest jsonb NOT NULL
);
CREATE INDEX IF NOT EXISTS ix_opportunity_account ON crm_p1.opportunities(account);
CREATE INDEX IF NOT EXISTS ix_opportunity_product ON crm_p1.opportunities(product);
CREATE INDEX IF NOT EXISTS ix_opportunity_agent ON crm_p1.opportunities(sales_agent);
COMMENT ON SCHEMA crm_p1 IS 'P1 CRM B2B relational model v1';
COMMENT ON COLUMN crm_p1.accounts.revenue IS 'Annual account revenue in millions of USD';
COMMENT ON COLUMN crm_p1.opportunities.close_value IS 'Source units; currency not explicitly confirmed';
COMMENT ON COLUMN crm_p1.products.sales_price IS 'Source units; currency not explicitly confirmed';
GRANT USAGE ON SCHEMA crm_p1 TO p1_lectura;
GRANT SELECT ON ALL TABLES IN SCHEMA crm_p1 TO p1_lectura;
