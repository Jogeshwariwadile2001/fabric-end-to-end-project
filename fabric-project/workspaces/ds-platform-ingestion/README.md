# DS Platform Ingestion Workspace

## Purpose

Central ingestion workspace for the CAA360 Data Services platform. Responsible for:

- Receiving raw D365 data into the **landing lakehouse** (`lh_landing_d365`)
- Promoting landing data to the **bronze lakehouse** (`lh_brz_plt`) via watermark-driven incremental loads
- Hosting all **control tables** (`sqldb_plt`) that orchestrate every pipeline across all domain workspaces
- Running **daily reconciliation** across Bronze, Silver, and Gold layers

## Items in this Workspace

| Item | Type | Purpose |
|---|---|---|
| `lh_landing_d365` | Lakehouse | Landing zone — raw D365 tables, append-only, no schema |
| `lh_brz_plt` | Lakehouse | Bronze — immutable append log, schemas `pro` and `sp` |
| `sqldb_plt` | SQL Database | Control tables and stored procedures for orchestration |
| `nb_brz_ingest_pro` | Notebook | Generic Bronze ingestion for Producer domain (one table per run) |
| `nb_brz_ingest_sp` | Notebook | Generic Bronze ingestion for SP domain (one table per run) |
| `nb_ops_reconcile` | Notebook | Reconciliation: compare row counts Bronze ↔ Silver ↔ Gold |
| `pl_brz_ingest_pro` | Pipeline | Loops `ctl_source_registry` and runs `nb_brz_ingest_pro` per table |
| `pl_brz_ingest_sp` | Pipeline | Loops `ctl_source_registry` and runs `nb_brz_ingest_sp` per table |
| `pl_orchestrate_pro` | Pipeline | End-to-end PRO: Bronze → Silver → Gold → model refresh |
| `pl_orchestrate_sp` | Pipeline | End-to-end SP: Bronze → Silver → Gold → model refresh |
| `pl_ctl_register_object` | Pipeline | Runs `usp_ctl_register_object` to register new tables |
| `pl_ops_reconcile_daily` | Pipeline | Scheduled daily reconciliation run |

## Lakehouses

### lh_landing_d365

Replicates the D365 / Dataverse export format. Every table has these system columns:

| Column | Type | Description |
|---|---|---|
| `Id` | STRING | Dataverse row GUID |
| `SinkModifiedOn` | TIMESTAMP | When the row was written by the Dataverse connector |
| `IsDelete` | BOOLEAN | Soft-delete flag from Dataverse change feed |
| `recid` | BIGINT | D365 internal record ID |
| `dataareaid` | STRING | D365 legal entity (company) — `usmf` in dev |
| `createddatetime` | TIMESTAMP | Row created in D365 |
| `modifieddatetime` | TIMESTAMP | Row last modified in D365 |

Tables are split into three groups:

- **Shared / Platform (11 tables):** used by both PRO and SP domains — states, parties, addresses, materials
- **PRO Domain (11 tables):** producers, program years, reports, registrations
- **SP Domain (30 tables):** vendors, services, claims, pricing rules, contracts

> **For students:** There is no live Power Platform connection in this environment. Run the notebooks in `create-tables/` to create all Delta tables, then run `insert-data/nb_insert_sample_data_common.ipynb` to load sample rows into the shared/platform tables. See the **Setup** section at the bottom of this file for the exact run order.

### lh_brz_plt

Append-only Bronze store. The ingestion notebooks read from `lh_landing_d365` using a `SinkModifiedOn` watermark, apply a 5-minute overlap to avoid missing late-arriving rows, and append to `lh_brz_plt` with added lineage columns:

| Column | Description |
|---|---|
| `source_system` | Always `d365` |
| `batch_id` | UUID of the ingestion run |
| `correlation_id` | Same as `batch_id` for Bronze |
| `lh_ingested_ts` | When the row landed in Bronze |

Tables are stored in schema `pro` (PRO domain) or `sp` (SP domain) with the prefix `brz_`, e.g. `sp.brz_caaspclaim`.

## Control Database (sqldb_plt)

Eleven tables drive every pipeline. See `07_metadata_control_tables.md` in `project-architecture/` for the full schema.

**Configuration tables (set up once, rarely change):**

| Table | Purpose |
|---|---|
| `ctl_source_registry` | One row per source table loaded into Bronze |
| `ctl_target_object` | One row per Silver or Gold table; holds `load_order`, `load_pattern` |
| `ctl_column_mapping` | Source expression → Silver/Gold column name and type |
| `ctl_dq_rules` | Data quality checks applied before Silver write |
| `ctl_object_dependency` | Which source tables each target reads |
| `ctl_load_group` | Groups tables that load together in one pipeline run |
| `ctl_recon_rule` | Reconciliation checks between layers |

**Operational tables (written every pipeline run):**

| Table | Purpose |
|---|---|
| `ctl_batch` | One row per pipeline execution |
| `ctl_run_log` | One row per object processed in a batch |
| `ctl_watermark` | Next-batch start timestamp per object + layer |
| `ctl_quarantine_log` | Pointer to rows held back by DQ rules |

## Data Flow

```
D365 / Dataverse
      │
      ▼ (Dataverse connector or manual: nb_create_landing_tables + nb_insert_sample_data)
lh_landing_d365   ← landing zone, append-only, no transformation
      │
      ▼ (pl_brz_ingest_pro / pl_brz_ingest_sp — watermark incremental)
lh_brz_plt        ← Bronze, immutable append log, schemas: pro / sp
      │
      ▼ (pl_orchestrate_pro / pl_orchestrate_sp — via DS Producer/SP Data workspaces)
lh_slv_pro / lh_slv_sp   ← Silver, SCD2 / accumulating snapshot
      │
      ▼
lh_gld_pro / lh_gld_sp   ← Gold, dimensional model (facts + dims)
      │
      ▼
Semantic models + Power BI reports
```

## Setup — Run in This Order

Follow these steps exactly when setting up the workspace for the first time (dev / course environment).

---

### Step 1 — Create landing tables (`lh_landing_d365`)

Attach each notebook to the `lh_landing_d365` lakehouse before running.

| Notebook | Tables created | Run order |
|---|---|---|
| `create-tables/nb_create_landing_common.ipynb` | 11 shared/platform tables | 1 |
| `create-tables/nb_create_landing_pro.ipynb` | 11 PRO domain tables | 2 |
| `create-tables/nb_create_landing_sp_1.ipynb` | SP tables batch 1 | 3 |
| `create-tables/nb_create_landing_sp_2.ipynb` | SP tables batch 2 | 4 |
| `create-tables/nb_create_landing_sp_3.ipynb` | SP tables batch 3 | 5 |
| `create-tables/nb_create_landing_sp_4.ipynb` | SP tables batch 4 | 6 |
| `create-tables/nb_create_landing_sp_5.ipynb` | SP tables batch 5 | 7 |

All notebooks use `CREATE TABLE IF NOT EXISTS ... USING DELTA` — safe to re-run.

---

### Step 2 — Insert sample data into landing (`lh_landing_d365`)

> **Note:** Only the common (shared/platform) notebook is stable. The PRO and SP insert notebooks have known issues and should not be run yet.

| Notebook | Action |
|---|---|
| `insert-data/nb_insert_sample_data_common.ipynb` | **Run this** — inserts 4 rows into each of the 11 shared tables |
| `insert-data/nb_insert_sample_data_pro.ipynb` | Skip — has issues |
| `insert-data/nb_insert_sample_data_sp_*.ipynb` | Skip — has issues |

---

### Step 3 — Create control tables (`sqldb_plt`)

Run against the `sqldb_plt` SQL database in Azure Data Studio or the Fabric SQL editor.

```
create-ctl-tables/create_all_ctl_tables.sql
```

Creates all 11 control tables with correct schemas, indexes, and foreign keys. Idempotent — uses `IF NOT EXISTS`.

---

### Step 4 — Insert control table reference data (`sqldb_plt`)

Run in order against `sqldb_plt`:

| File | Contents | Run order |
|---|---|---|
| `insert-ctl-data/insert_all_ctl_data.sql` | `ctl_load_group` → `ctl_source_registry` → `ctl_watermark` → `ctl_target_object` → `ctl_object_dependency` → `ctl_dq_rules` → `ctl_recon_rule` | 1 |
| `insert-ctl-data/02_insert_column_mapping.sql` | `ctl_column_mapping` (400+ rows, kept separate) | 2 |

All inserts use `WHERE NOT EXISTS` — safe to re-run. The execution order within `insert_all_ctl_data.sql` matters: `ctl_load_group` must exist before `ctl_source_registry`, and `ctl_source_registry` before `ctl_watermark`.

---

## Branch & Deployment

This workspace is connected to the `dev-ds-caa360` branch of the `caa360-ds-fabric` repository. Changes flow:

```
feature/* → dev-ds-caa360 (Dev workspace) → main → QA → UAT → Prod
```

See `06_github_repo_structure.md` in `project-architecture/` for the full branching model.
