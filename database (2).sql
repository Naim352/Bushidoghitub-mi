-- ══════════════════════════════════════════════
-- BUSHIDO STORE — Création des tables
-- ══════════════════════════════════════════════

CREATE TABLE IF NOT EXISTS clients (
  id            SERIAL PRIMARY KEY,
  prenom        VARCHAR(100) NOT NULL,
  nom           VARCHAR(100) NOT NULL,
  email         VARCHAR(255) UNIQUE NOT NULL,
  mot_de_passe  VARCHAR(255) NOT NULL,
  discipline    VARCHAR(100),
  telephone     VARCHAR(20),
  adresse       VARCHAR(255),
  code_postal   VARCHAR(10),
  ville         VARCHAR(100),
  avatar        VARCHAR(10) DEFAULT '🥋',
  points        INTEGER DEFAULT 0,
  total_depense DECIMAL(10,2) DEFAULT 0,
  created_at    TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS commandes (
  id         SERIAL PRIMARY KEY,
  client_id  INTEGER REFERENCES clients(id) ON DELETE CASCADE,
  stripe_id  VARCHAR(255),
  montant    DECIMAL(10,2) NOT NULL,
  articles   TEXT,
  statut     VARCHAR(50) DEFAULT 'En traitement',
  created_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_clients_email   ON clients(email);
CREATE INDEX IF NOT EXISTS idx_commandes_client ON commandes(client_id);
CREATE INDEX IF NOT EXISTS idx_commandes_stripe ON commandes(stripe_id);
