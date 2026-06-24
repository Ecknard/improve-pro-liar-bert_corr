-- docker/init.sql
-- Exécuté automatiquement au premier démarrage du conteneur PostgreSQL
-- Crée les extensions utiles

CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pg_trgm";  -- Pour la recherche full-text rapide

-- Index GIN pour la recherche dans les textes
-- (sera créé après la création des tables par db_connector.py)

-- Migration : si energy_tracking existe déjà sans la colonne 'operation'
-- (table créée par une version antérieure du schéma), on l'ajoute.
DO $$
BEGIN
    IF EXISTS (SELECT 1 FROM information_schema.tables WHERE table_name = 'energy_tracking')
       AND NOT EXISTS (
           SELECT 1 FROM information_schema.columns
           WHERE table_name = 'energy_tracking' AND column_name = 'operation'
       )
    THEN
        ALTER TABLE energy_tracking ADD COLUMN operation TEXT;
    END IF;
END;
$$;
