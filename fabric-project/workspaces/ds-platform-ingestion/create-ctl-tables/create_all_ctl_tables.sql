-- ============================================================
-- CAA DS Platform Ingestion — sqldb_plt Control Table DDLs
-- Run once on a fresh SQL DB environment.
-- Safe to re-run: each CREATE is guarded with IF NOT EXISTS.
-- ============================================================

-- 1. ctl_batch
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'ctl_batch' AND schema_id = SCHEMA_ID('dbo'))
CREATE TABLE [dbo].[ctl_batch] (
    [batch_id]       UNIQUEIDENTIFIER NOT NULL,
    [domain_code]    VARCHAR (10)     NOT NULL,
    [layer]          VARCHAR (10)     NOT NULL,
    [correlation_id] UNIQUEIDENTIFIER NULL,
    [pipeline_name]  VARCHAR (200)    NOT NULL,
    [load_group]     VARCHAR (200)    NULL,
    [trigger_type]   VARCHAR (20)     NOT NULL,
    [start_ts]       DATETIME2 (0)    NOT NULL,
    [end_ts]         DATETIME2 (0)    NULL,
    [status]         VARCHAR (20)     NOT NULL,
    [retry_id]       UNIQUEIDENTIFIER NULL,
    [error_summary]  VARCHAR (2000)   NULL,
    [ingested_ts]    DATETIME2 (0)    NOT NULL,
    [updated_by]     VARCHAR (128)    NOT NULL
);
GO

-- 2. ctl_run_log
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'ctl_run_log' AND schema_id = SCHEMA_ID('dbo'))
CREATE TABLE [dbo].[ctl_run_log] (
    [batch_id]         UNIQUEIDENTIFIER NOT NULL,
    [domain_code]      VARCHAR (10)     NOT NULL,
    [object]           VARCHAR (200)    NOT NULL,
    [layer]            VARCHAR (10)     NOT NULL,
    [rows_read]        BIGINT           NULL,
    [rows_written]     BIGINT           NULL,
    [rows_quarantined] BIGINT           NULL,
    [watermark_from]   DATETIME2 (0)    NULL,
    [watermark_to]     DATETIME2 (0)    NULL,
    [status]           VARCHAR (20)     NOT NULL,
    [error_detail]     VARCHAR (MAX)    NULL,
    [ingested_ts]      DATETIME2 (0)    NOT NULL,
    [updated_by]       VARCHAR (128)    NOT NULL
);
GO

-- 3. ctl_source_registry
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'ctl_source_registry' AND schema_id = SCHEMA_ID('dbo'))
CREATE TABLE [dbo].[ctl_source_registry] (
    [source_system]          VARCHAR (20)  NOT NULL,
    [source_object]          VARCHAR (200) NOT NULL,
    [target_bronze_table]    VARCHAR (200) NOT NULL,
    [load_type]              VARCHAR (20)  NOT NULL,
    [change_tracking_column] VARCHAR (128) NULL,
    [key_columns]            VARCHAR (500) NOT NULL,
    [load_group]             VARCHAR (100) NOT NULL,
    [overlap_minutes]        INT           NOT NULL,
    [is_active]              BIT           NOT NULL,
    [configured_ts]          DATETIME2 (0) NOT NULL,
    [updated_by]             VARCHAR (128) NOT NULL,
    [domain_code]            VARCHAR (10)  NULL
);
GO

-- 4. ctl_watermark
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'ctl_watermark' AND schema_id = SCHEMA_ID('dbo'))
CREATE TABLE [dbo].[ctl_watermark] (
    [domain_code]             VARCHAR (10)     NOT NULL,
    [object]                  VARCHAR (200)    NOT NULL,
    [layer]                   VARCHAR (10)     NOT NULL,
    [watermark_value]         DATETIME2 (0)    NULL,
    [last_committed_batch_id] UNIQUEIDENTIFIER NULL,
    [ingested_ts]             DATETIME2 (0)    NOT NULL,
    [updated_by]              VARCHAR (128)    NOT NULL
);
GO

-- 5. ctl_load_group
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'ctl_load_group' AND schema_id = SCHEMA_ID('dbo'))
CREATE TABLE [dbo].[ctl_load_group] (
    [load_group]    VARCHAR (100) NOT NULL,
    [schedule_ref]  VARCHAR (100) NULL,
    [retry_limit]   INT           NOT NULL,
    [timeout_min]   INT           NULL,
    [is_active]     BIT           NOT NULL,
    [configured_ts] DATETIME2 (0) NOT NULL,
    [updated_by]    VARCHAR (128) NOT NULL
);
GO

-- 6. ctl_target_object
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'ctl_target_object' AND schema_id = SCHEMA_ID('dbo'))
CREATE TABLE [dbo].[ctl_target_object] (
    [domain_code]   VARCHAR (10)  NOT NULL,
    [layer]         VARCHAR (10)  NOT NULL,
    [target_table]  VARCHAR (200) NOT NULL,
    [load_pattern]  VARCHAR (20)  NOT NULL,
    [business_key]  VARCHAR (500) NOT NULL,
    [is_active]     BIT           NOT NULL,
    [load_order]    INT           NULL,
    [configured_ts] DATETIME2 (0) NOT NULL,
    [updated_by]    VARCHAR (128) NOT NULL
);
GO

-- 7. ctl_object_dependency
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'ctl_object_dependency' AND schema_id = SCHEMA_ID('dbo'))
CREATE TABLE [dbo].[ctl_object_dependency] (
    [domain_code]   VARCHAR (10)  NOT NULL,
    [target_table]  VARCHAR (200) NOT NULL,
    [input_table]   VARCHAR (200) NOT NULL,
    [configured_ts] DATETIME2 (0) NOT NULL,
    [updated_by]    VARCHAR (128) NOT NULL
);
GO

-- 8. ctl_column_mapping
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'ctl_column_mapping' AND schema_id = SCHEMA_ID('dbo'))
CREATE TABLE [dbo].[ctl_column_mapping] (
    [domain_code]      VARCHAR (10)  NOT NULL,
    [target_table]     VARCHAR (200) NOT NULL,
    [source_column]    VARCHAR (200) NULL,
    [target_column]    VARCHAR (200) NOT NULL,
    [data_type]        VARCHAR (50)  NOT NULL,
    [sensitivity_flag] CHAR (1)      NOT NULL,
    [configured_ts]    DATETIME2 (0) NOT NULL,
    [updated_by]       VARCHAR (128) NOT NULL
);
GO

-- 9. ctl_dq_rules
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'ctl_dq_rules' AND schema_id = SCHEMA_ID('dbo'))
CREATE TABLE [dbo].[ctl_dq_rules] (
    [domain_code]     VARCHAR (10)  NOT NULL,
    [rule_id]         VARCHAR (100) NOT NULL,
    [target_table]    VARCHAR (200) NOT NULL,
    [rule_expression] VARCHAR (MAX) NULL,
    [severity]        VARCHAR (20)  NOT NULL,
    [is_active]       BIT           NOT NULL,
    [configured_ts]   DATETIME2 (0) NOT NULL,
    [updated_by]      VARCHAR (128) NOT NULL
);
GO

-- 10. ctl_quarantine_log
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'ctl_quarantine_log' AND schema_id = SCHEMA_ID('dbo'))
CREATE TABLE [dbo].[ctl_quarantine_log] (
    [batch_id]         UNIQUEIDENTIFIER NOT NULL,
    [domain_code]      VARCHAR (10)     NOT NULL,
    [layer]            VARCHAR (10)     NOT NULL,
    [object]           VARCHAR (200)    NOT NULL,
    [rule_id]          VARCHAR (100)    NOT NULL,
    [quarantine_table] VARCHAR (200)    NOT NULL,
    [row_count]        BIGINT           NOT NULL,
    [ingested_ts]      DATETIME2 (0)    NOT NULL,
    [updated_by]       VARCHAR (128)    NOT NULL
);
GO

-- 11. ctl_recon_rule
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'ctl_recon_rule' AND schema_id = SCHEMA_ID('dbo'))
CREATE TABLE [dbo].[ctl_recon_rule] (
    [domain_code]   VARCHAR (10)    NOT NULL,
    [rule_id]       VARCHAR (100)   NOT NULL,
    [source_table]  VARCHAR (200)   NOT NULL,
    [target_table]  VARCHAR (200)   NOT NULL,
    [measure]       VARCHAR (200)   NOT NULL,
    [tolerance]     DECIMAL (18, 4) NOT NULL,
    [configured_ts] DATETIME2 (0)   NOT NULL,
    [updated_by]    VARCHAR (128)   NOT NULL,
    [layer]         VARCHAR (10)    NULL,
    [source_key]    VARCHAR (500)   NULL,
    [target_key]    VARCHAR (500)   NULL,
    [source_filter] VARCHAR (2000)  NULL,
    [is_active]     BIT             CONSTRAINT [DF_ctl_recon_rule_is_active] DEFAULT ((1)) NOT NULL
);
GO

-- 12. ctl_recon_log
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'ctl_recon_log' AND schema_id = SCHEMA_ID('dbo'))
CREATE TABLE [dbo].[ctl_recon_log] (
    [recon_run_id]      UNIQUEIDENTIFIER NOT NULL,
    [mode]              VARCHAR (10)     NOT NULL,
    [domain_code]       VARCHAR (10)     NOT NULL,
    [layer]             VARCHAR (10)     NOT NULL,
    [rule_id]           VARCHAR (100)    NOT NULL,
    [source_table]      VARCHAR (200)    NULL,
    [target_table]      VARCHAR (200)    NULL,
    [measure]           VARCHAR (200)    NOT NULL,
    [tolerance]         DECIMAL (18, 4)  NULL,
    [source_count]      BIGINT           NULL,
    [target_count]      BIGINT           NULL,
    [missing_in_target] BIGINT           NULL,
    [missing_in_source] BIGINT           NULL,
    [status]            VARCHAR (20)     NOT NULL,
    [message]           VARCHAR (4000)   NULL,
    [recon_ts]          DATETIME2 (0)    NOT NULL,
    [updated_by]        VARCHAR (128)    NOT NULL
);
GO

SELECT
    t.name AS table_name,
    SUM(p.rows) AS row_count
FROM sys.tables t
JOIN sys.partitions p ON p.object_id = t.object_id AND p.index_id IN (0,1)
WHERE t.schema_id = SCHEMA_ID('dbo')
  AND t.name LIKE 'ctl_%'
GROUP BY t.name
ORDER BY t.name;
GO
