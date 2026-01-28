# Institutional Crypto Trading System (n8n + Postgres)

## Overview
This package provides a local NAS-ready, Docker-based n8n workflow that monitors crypto markets, evaluates regime/strategy selection, and enforces strict risk-first controls. Live trading is disabled by default, and the workflow is designed for auditability and safe degradation. 

### Key safety defaults
- `mode=MONITOR` (no trade execution)
- `futures_enabled=false`
- Kill-switch state machine defaults to GREEN with conservative thresholds

## Quick Start (English)
1. **Set secrets and tokens**
   - Update `docker-compose.yml` with strong values for:
     - `N8N_ENCRYPTION_KEY`
     - `N8N_ADMIN_TOKEN`
2. **Start services**
   ```bash
   docker compose up -d
   ```
3. **Apply database schema**
   ```bash
   docker exec -i n8n_postgres psql -U n8n -d n8n < sql/schema.sql
   ```
4. **Import the workflow**
   - Open `http://localhost:5678`
   - Import `workflow.json`
5. **Configure credentials**
   - Postgres credentials for the `[ADMIN]`, `[QUALITY]`, `[FEATURE]`, and `[REGIME]` nodes.
   - Set environment variables for:
     - `TELEGRAM_WEBHOOK_URL`
     - `DISCORD_WEBHOOK_URL`
6. **Activate the workflow**
   - Keep in `MONITOR` mode until validation is complete.

## Runtime Configuration
Use the Admin webhook to update config at runtime.

```
POST http://localhost:5678/webhook/admin/config
Headers:
  x-admin-token: <N8N_ADMIN_TOKEN>
Body (JSON):
  {
    "mode": "SIMULATE",
    "futures_enabled": false,
    "risk_limits": { "risk_per_trade_pct": 0.2 }
  }
```

All updates are appended to `config_audit`.

## Operational Safety
- **Kill-switch**: The `[RISK] Kill-Switch FSM` node enforces GREEN/YELLOW/ORANGE/RED.
- **Risk budgets**: Enforced in the `[PORTFOLIO] Risk Parity & Correlation` node.
- **Execution guardrails**: The `[EXEC] Execution Scoring` node enforces maker/taker thresholds and slippage caps.

## French Quick Guide (Guide court en français)
1. **Lancer les services**
   ```bash
   docker compose up -d
   ```
2. **Appliquer le schéma SQL**
   ```bash
   docker exec -i n8n_postgres psql -U n8n -d n8n < sql/schema.sql
   ```
3. **Importer le workflow**
   - Ouvrir `http://localhost:5678` puis importer `workflow.json`.
4. **Configurer les tokens**
   - Mettre `N8N_ADMIN_TOKEN`, `N8N_ENCRYPTION_KEY`, Telegram/Discord.

## Notes
- The OMS nodes are in `MONITOR` default mode; switch to `SIMULATE` or `LIVE` only after full validation.
- Keep audit tables append-only for governance and compliance.
