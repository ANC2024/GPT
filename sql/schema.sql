CREATE TABLE IF NOT EXISTS config_audit (
  id SERIAL PRIMARY KEY,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updates JSONB NOT NULL
);

CREATE TABLE IF NOT EXISTS raw_events (
  id SERIAL PRIMARY KEY,
  timestamp TIMESTAMPTZ NOT NULL,
  source TEXT NOT NULL,
  latency_ms INTEGER NOT NULL,
  quality JSONB NOT NULL,
  payload JSONB NOT NULL
);

CREATE TABLE IF NOT EXISTS features (
  id SERIAL PRIMARY KEY,
  computed_at TIMESTAMPTZ NOT NULL,
  symbol TEXT NOT NULL,
  timeframe TEXT NOT NULL,
  features JSONB NOT NULL
);

CREATE TABLE IF NOT EXISTS regime_history (
  id SERIAL PRIMARY KEY,
  computed_at TIMESTAMPTZ NOT NULL,
  symbol TEXT NOT NULL,
  regime TEXT NOT NULL,
  confirmations INTEGER NOT NULL,
  changed BOOLEAN NOT NULL
);

CREATE TABLE IF NOT EXISTS signals (
  id SERIAL PRIMARY KEY,
  generated_at TIMESTAMPTZ NOT NULL,
  symbol TEXT NOT NULL,
  strategy TEXT NOT NULL,
  side TEXT NOT NULL,
  confidence NUMERIC NOT NULL,
  payload JSONB NOT NULL
);

CREATE TABLE IF NOT EXISTS strategy_stats_daily (
  id SERIAL PRIMARY KEY,
  date DATE NOT NULL,
  strategy TEXT NOT NULL,
  expectancy_r NUMERIC NOT NULL,
  profit_factor NUMERIC NOT NULL,
  win_rate NUMERIC NOT NULL,
  drawdown_pct NUMERIC NOT NULL,
  slippage_bps NUMERIC NOT NULL,
  rule_compliance NUMERIC NOT NULL
);

CREATE TABLE IF NOT EXISTS strategy_state_changes (
  id SERIAL PRIMARY KEY,
  changed_at TIMESTAMPTZ NOT NULL,
  strategy TEXT NOT NULL,
  old_state TEXT NOT NULL,
  new_state TEXT NOT NULL,
  reason TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS orders (
  id SERIAL PRIMARY KEY,
  created_at TIMESTAMPTZ NOT NULL,
  symbol TEXT NOT NULL,
  side TEXT NOT NULL,
  order_type TEXT NOT NULL,
  qty NUMERIC NOT NULL,
  price NUMERIC,
  status TEXT NOT NULL,
  exchange TEXT NOT NULL,
  idempotency_key TEXT NOT NULL,
  payload JSONB NOT NULL
);

CREATE TABLE IF NOT EXISTS trades (
  id SERIAL PRIMARY KEY,
  executed_at TIMESTAMPTZ NOT NULL,
  symbol TEXT NOT NULL,
  side TEXT NOT NULL,
  qty NUMERIC NOT NULL,
  price NUMERIC NOT NULL,
  fee NUMERIC NOT NULL,
  order_id INTEGER REFERENCES orders(id)
);

CREATE TABLE IF NOT EXISTS positions (
  id SERIAL PRIMARY KEY,
  opened_at TIMESTAMPTZ NOT NULL,
  closed_at TIMESTAMPTZ,
  symbol TEXT NOT NULL,
  side TEXT NOT NULL,
  qty NUMERIC NOT NULL,
  entry_price NUMERIC NOT NULL,
  exit_price NUMERIC,
  pnl NUMERIC,
  strategy TEXT NOT NULL,
  payload JSONB NOT NULL
);

CREATE TABLE IF NOT EXISTS equity (
  id SERIAL PRIMARY KEY,
  recorded_at TIMESTAMPTZ NOT NULL,
  equity NUMERIC NOT NULL,
  mode TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS incidents (
  id SERIAL PRIMARY KEY,
  occurred_at TIMESTAMPTZ NOT NULL,
  state TEXT NOT NULL,
  severity TEXT NOT NULL,
  reason TEXT NOT NULL,
  payload JSONB NOT NULL
);
