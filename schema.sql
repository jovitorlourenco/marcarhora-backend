-- Supabase / PostgreSQL schema

CREATE TABLE IF NOT EXISTS estabelecimentos (
  id SERIAL PRIMARY KEY,
  nome VARCHAR(100),
  nome_link VARCHAR(50) UNIQUE,
  telefone VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS profissionais (
  id SERIAL PRIMARY KEY,
  estabelecimento_id INT REFERENCES estabelecimentos(id),
  nome VARCHAR(100),
  email VARCHAR(100) UNIQUE,
  senha_hash TEXT,
  criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS horarios_disponiveis (
  id SERIAL PRIMARY KEY,
  profissional_id INT REFERENCES profissionais(id),
  data DATE,
  hora TIME,
  reservado BOOLEAN DEFAULT FALSE
);

CREATE TABLE IF NOT EXISTS agendamentos (
  id SERIAL PRIMARY KEY,
  profissional_id INT REFERENCES profissionais(id),
  nome_cliente VARCHAR(100),
  telefone_cliente VARCHAR(20),
  email_cliente VARCHAR(100),
  data DATE,
  hora TIME,
  criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Assinaturas (recorrência Mercado Pago)
CREATE TABLE IF NOT EXISTS assinaturas (
  id SERIAL PRIMARY KEY,
  estabelecimento_id INT REFERENCES estabelecimentos(id),
  mp_preapproval_id TEXT,
  status VARCHAR(30) DEFAULT 'pendente', -- pendente, authorized, cancelled, paused
  valor NUMERIC(10,2),
  next_charge_date TIMESTAMP NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE OR REPLACE FUNCTION trigger_set_timestamp()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS set_timestamp_assinaturas ON assinaturas;
CREATE TRIGGER set_timestamp_assinaturas
BEFORE UPDATE ON assinaturas
FOR EACH ROW EXECUTE FUNCTION trigger_set_timestamp();