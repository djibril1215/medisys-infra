-- ===== AUTH =====
CREATE DATABASE medisys_auth;
CREATE USER medisys_user WITH PASSWORD 'Djibril.12';
GRANT ALL PRIVILEGES ON DATABASE medisys_auth TO medisys_user;
ALTER DATABASE medisys_auth OWNER TO medisys_user;

\c medisys_auth
CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  email VARCHAR(150) UNIQUE NOT NULL,
  mot_de_passe VARCHAR(255) NOT NULL,
  role VARCHAR(50) DEFAULT 'personnel',
  created_at TIMESTAMP DEFAULT NOW()
);
GRANT ALL ON SCHEMA public TO medisys_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO medisys_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO medisys_user;

-- ===== PATIENTS =====
\c postgres
CREATE DATABASE medisys_patients;
CREATE USER medisys_patients_user WITH PASSWORD 'Djibril.12';
GRANT ALL PRIVILEGES ON DATABASE medisys_patients TO medisys_patients_user;
ALTER DATABASE medisys_patients OWNER TO medisys_patients_user;

\c medisys_patients
CREATE TABLE patients (
  id SERIAL PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  prenom VARCHAR(100) NOT NULL,
  date_naissance DATE,
  sexe VARCHAR(10),
  telephone VARCHAR(20),
  adresse TEXT,
  antecedents_medicaux TEXT,
  allergies TEXT,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);
GRANT ALL ON SCHEMA public TO medisys_patients_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO medisys_patients_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO medisys_patients_user;

-- ===== PERSONNEL =====
\c postgres
CREATE DATABASE medisys_personnel;
CREATE USER medisys_personnel_user WITH PASSWORD 'Djibril.12';
GRANT ALL PRIVILEGES ON DATABASE medisys_personnel TO medisys_personnel_user;
ALTER DATABASE medisys_personnel OWNER TO medisys_personnel_user;

\c medisys_personnel
CREATE TABLE personnel (
  id SERIAL PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  prenom VARCHAR(100) NOT NULL,
  email VARCHAR(150) UNIQUE NOT NULL,
  telephone VARCHAR(20),
  poste VARCHAR(100),
  role VARCHAR(50) DEFAULT 'personnel',
  equipe VARCHAR(100),
  date_embauche DATE,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);
GRANT ALL ON SCHEMA public TO medisys_personnel_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO medisys_personnel_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO medisys_personnel_user;

-- ===== CONSULTATIONS =====
\c postgres
CREATE DATABASE medisys_consultations;
CREATE USER medisys_consultations_user WITH PASSWORD 'Djibril.12';
GRANT ALL PRIVILEGES ON DATABASE medisys_consultations TO medisys_consultations_user;
ALTER DATABASE medisys_consultations OWNER TO medisys_consultations_user;

\c medisys_consultations
CREATE TABLE consultations (
  id SERIAL PRIMARY KEY,
  patient_id INTEGER NOT NULL,
  personnel_id INTEGER NOT NULL,
  date_consultation TIMESTAMP NOT NULL,
  motif TEXT,
  statut VARCHAR(20) DEFAULT 'confirme',
  notes TEXT,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);
GRANT ALL ON SCHEMA public TO medisys_consultations_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO medisys_consultations_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO medisys_consultations_user;

-- ===== HOPITAUX =====
\c postgres
CREATE DATABASE medisys_hopitaux;
CREATE USER medisys_hopitaux_user WITH PASSWORD 'Djibril.12';
GRANT ALL PRIVILEGES ON DATABASE medisys_hopitaux TO medisys_hopitaux_user;
ALTER DATABASE medisys_hopitaux OWNER TO medisys_hopitaux_user;

\c medisys_hopitaux
CREATE TABLE hopitaux (
  id SERIAL PRIMARY KEY,
  nom VARCHAR(150) NOT NULL,
  adresse TEXT,
  ville VARCHAR(100),
  telephone VARCHAR(20),
  specialites TEXT,
  capacite_lits INTEGER,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE transferts (
  id SERIAL PRIMARY KEY,
  patient_id INTEGER NOT NULL,
  hopital_source_id INTEGER NOT NULL,
  hopital_destination_id INTEGER NOT NULL,
  motif TEXT,
  statut VARCHAR(20) DEFAULT 'en_attente',
  donnees_patient JSONB,
  created_at TIMESTAMP DEFAULT NOW()
);
GRANT ALL ON SCHEMA public TO medisys_hopitaux_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO medisys_hopitaux_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO medisys_hopitaux_user;
