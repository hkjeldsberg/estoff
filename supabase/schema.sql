-- estoff schema: run this in the Supabase SQL editor before seed.sql

CREATE SCHEMA IF NOT EXISTS estoff;

CREATE TABLE estoff.topics (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    slug VARCHAR(255) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    e_number VARCHAR(50),
    category VARCHAR(100) NOT NULL,
    short_description TEXT NOT NULL,
    main_takeaway TEXT,
    safety_rating VARCHAR(20) CHECK (safety_rating IN ('green', 'yellow', 'red')),
    safety_rationale_short TEXT NOT NULL,
    chemical_formula VARCHAR(100),
    thumbnail_url TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE estoff.breakdown_components (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    topic_id UUID REFERENCES estoff.topics(id) ON DELETE CASCADE,
    component_name VARCHAR(255) NOT NULL,
    percentage_or_ratio VARCHAR(50),
    biological_role TEXT NOT NULL,
    natural_sources_comparison TEXT
);

CREATE TABLE estoff.harm_thresholds (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    topic_id UUID REFERENCES estoff.topics(id) ON DELETE CASCADE,
    adi_value VARCHAR(100),
    norwegian_food_reference VARCHAR(255) NOT NULL,
    amount_needed_value NUMERIC NOT NULL,
    amount_needed_unit VARCHAR(50) NOT NULL,
    context_note TEXT
);

CREATE TABLE estoff.references (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    topic_id UUID REFERENCES estoff.topics(id) ON DELETE CASCADE,
    title TEXT NOT NULL,
    authors VARCHAR(255),
    journal_or_organization VARCHAR(255) NOT NULL,
    pub_year INT,
    url TEXT NOT NULL
);

-- Row Level Security: the app reads with the public anon key, so allow
-- public SELECT on all four tables. Writes stay locked to the service role
-- (no INSERT/UPDATE/DELETE policy is created for anon).
ALTER TABLE estoff.topics ENABLE ROW LEVEL SECURITY;
ALTER TABLE estoff.breakdown_components ENABLE ROW LEVEL SECURITY;
ALTER TABLE estoff.harm_thresholds ENABLE ROW LEVEL SECURITY;
ALTER TABLE estoff.references ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Public read access" ON estoff.topics
    FOR SELECT USING (true);
CREATE POLICY "Public read access" ON estoff.breakdown_components
    FOR SELECT USING (true);
CREATE POLICY "Public read access" ON estoff.harm_thresholds
    FOR SELECT USING (true);
CREATE POLICY "Public read access" ON estoff.references
    FOR SELECT USING (true);

-- PostgREST only exposes schemas listed in the API settings. In the
-- Supabase dashboard: Project Settings -> API -> Exposed schemas -> add "estoff".
-- Also grant the API roles usage on the schema and its tables:
GRANT USAGE ON SCHEMA estoff TO anon, authenticated;
GRANT SELECT ON ALL TABLES IN SCHEMA estoff TO anon, authenticated;
ALTER DEFAULT PRIVILEGES IN SCHEMA estoff GRANT SELECT ON TABLES TO anon, authenticated;
