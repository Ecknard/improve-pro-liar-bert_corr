-- ============================================================
-- Thumalien — Initialisation du schéma PostgreSQL
-- Exécuté automatiquement par Docker au premier démarrage
--
-- Ce fichier est le miroir exact de SCHEMA_SQL défini dans
-- src/database/db_connector.py (seule couche de persistance
-- réellement utilisée par le projet). Les deux doivent rester
-- synchronisés si tu ajoutes une colonne.
-- ============================================================

-- ------------------------------------------------------------
-- Posts collectés depuis Bluesky
-- (id TEXT : URI ATProto, ex. at://did:plc:.../app.bsky.feed.post/...)
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS posts (
    id              TEXT PRIMARY KEY,
    author          TEXT NOT NULL,
    author_name     TEXT,
    text_original   TEXT NOT NULL,
    text_clean      TEXT,
    language        TEXT,
    like_count      INTEGER DEFAULT 0,
    reply_count     INTEGER DEFAULT 0,
    repost_count    INTEGER DEFAULT 0,
    created_at      TEXT,
    extracted_at    TIMESTAMPTZ DEFAULT NOW(),
    processed_at    TIMESTAMPTZ,
    is_analyzed     BOOLEAN DEFAULT FALSE
);

-- ------------------------------------------------------------
-- Prédictions fake news
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS predictions (
    id                  SERIAL PRIMARY KEY,
    post_id             TEXT REFERENCES posts(id) ON DELETE CASCADE,
    credibility_score   FLOAT NOT NULL,
    is_fake             BOOLEAN NOT NULL,
    confidence          FLOAT NOT NULL,
    model_version       TEXT DEFAULT 'v1',
    predicted_at        TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(post_id)
);

-- ------------------------------------------------------------
-- Analyses émotionnelles
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS emotion_analyses (
    id              SERIAL PRIMARY KEY,
    post_id         TEXT REFERENCES posts(id) ON DELETE CASCADE,
    emotion_label   TEXT NOT NULL,
    emotion_score   FLOAT NOT NULL,
    vader_compound  FLOAT,
    analyzed_at     TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(post_id)
);

-- ------------------------------------------------------------
-- Monitoring énergétique
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS energy_tracking (
    id              SERIAL PRIMARY KEY,
    operation       TEXT NOT NULL,
    emissions_kg    FLOAT,
    energy_kwh      FLOAT,
    duration_sec    FLOAT,
    model_name      TEXT,
    n_samples       INTEGER,
    tracked_at      TIMESTAMPTZ DEFAULT NOW()
);

-- ------------------------------------------------------------
-- Index pour les requêtes fréquentes
-- ------------------------------------------------------------
CREATE INDEX IF NOT EXISTS idx_posts_language        ON posts(language);
CREATE INDEX IF NOT EXISTS idx_posts_is_analyzed      ON posts(is_analyzed);
CREATE INDEX IF NOT EXISTS idx_predictions_is_fake    ON predictions(is_fake);
CREATE INDEX IF NOT EXISTS idx_predictions_credibility ON predictions(credibility_score);

-- Recherche full-text sur le texte brut (extension pg_trgm créée par
-- docker/init.sql, exécuté avant ce fichier)
CREATE INDEX IF NOT EXISTS idx_posts_text_trgm ON posts USING gin(text_original gin_trgm_ops);
