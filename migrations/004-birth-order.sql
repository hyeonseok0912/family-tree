ALTER TABLE family_members ADD COLUMN IF NOT EXISTS birth_order integer
 CHECK (birth_order IS NULL OR birth_order > 0);
INSERT INTO schema_migrations(version) VALUES ('004-birth-order') ON CONFLICT DO NOTHING;
