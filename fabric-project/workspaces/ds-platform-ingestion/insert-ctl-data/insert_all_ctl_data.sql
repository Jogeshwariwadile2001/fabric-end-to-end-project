-- ============================================================
-- CAA DS Platform Ingestion — sqldb_plt Reference Data Inserts
-- Source: local-files/control-tables CSV exports (2026-12-14/15)
-- All inserts are idempotent (WHERE NOT EXISTS).
-- Run after create_all_ctl_tables.sql.
-- Execution order: load_group → source_registry + watermark →
--   target_object → object_dependency → dq_rules → recon_rule
-- column_mapping is in a separate file (02_insert_column_mapping.sql)
-- ============================================================


-- ============================================================
-- SECTION 1: ctl_load_group  (6 rows)
-- ============================================================

INSERT INTO [dbo].[ctl_load_group] (load_group, schedule_ref, retry_limit, timeout_min, is_active, configured_ts, updated_by)
SELECT 'lg_brz_sp', NULL, 0, 60, 1, '2026-12-14 15:11:13', 'platform_admin'
WHERE NOT EXISTS (SELECT 1 FROM [dbo].[ctl_load_group] WHERE load_group = 'lg_brz_sp');

INSERT INTO [dbo].[ctl_load_group] (load_group, schedule_ref, retry_limit, timeout_min, is_active, configured_ts, updated_by)
SELECT 'lg_brz_pro', NULL, 0, 60, 1, '2026-12-14 15:11:13', 'platform_admin'
WHERE NOT EXISTS (SELECT 1 FROM [dbo].[ctl_load_group] WHERE load_group = 'lg_brz_pro');

INSERT INTO [dbo].[ctl_load_group] (load_group, schedule_ref, retry_limit, timeout_min, is_active, configured_ts, updated_by)
SELECT 'lg_slv_sp', NULL, 0, 120, 1, '2026-12-14 06:48:03', 'platform_admin'
WHERE NOT EXISTS (SELECT 1 FROM [dbo].[ctl_load_group] WHERE load_group = 'lg_slv_sp');

INSERT INTO [dbo].[ctl_load_group] (load_group, schedule_ref, retry_limit, timeout_min, is_active, configured_ts, updated_by)
SELECT 'lg_slv_pro', NULL, 0, 120, 1, '2026-12-14 06:48:03', 'platform_admin'
WHERE NOT EXISTS (SELECT 1 FROM [dbo].[ctl_load_group] WHERE load_group = 'lg_slv_pro');

INSERT INTO [dbo].[ctl_load_group] (load_group, schedule_ref, retry_limit, timeout_min, is_active, configured_ts, updated_by)
SELECT 'lg_gld_sp', NULL, 0, 240, 1, '2026-12-14 06:48:03', 'platform_admin'
WHERE NOT EXISTS (SELECT 1 FROM [dbo].[ctl_load_group] WHERE load_group = 'lg_gld_sp');

INSERT INTO [dbo].[ctl_load_group] (load_group, schedule_ref, retry_limit, timeout_min, is_active, configured_ts, updated_by)
SELECT 'lg_gld_pro', NULL, 0, 240, 1, '2026-12-14 06:48:03', 'platform_admin'
WHERE NOT EXISTS (SELECT 1 FROM [dbo].[ctl_load_group] WHERE load_group = 'lg_gld_pro');

SELECT load_group, retry_limit, timeout_min, is_active FROM [dbo].[ctl_load_group] ORDER BY load_group;
GO


-- ============================================================
-- SECTION 2: ctl_source_registry + ctl_watermark  (97 rows)
-- ============================================================

DECLARE @src TABLE (
    source_system VARCHAR(20), source_object VARCHAR(200), target_bronze_table VARCHAR(200),
    load_type VARCHAR(20), change_tracking_column VARCHAR(128), key_columns VARCHAR(500),
    load_group VARCHAR(100), overlap_minutes INT, is_active BIT,
    configured_ts DATETIME2(0), updated_by VARCHAR(128), domain_code VARCHAR(10)
);
INSERT INTO @src VALUES
-- SP active
('d365','caaactivityreportsubmission','sp.brz_caaactivityreportsubmission','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','caaserviceactivity','sp.brz_caaserviceactivity','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','caaserviceactivitystate','sp.brz_caaserviceactivitystate','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','caaspclaim','sp.brz_caaspclaim','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','caaspclaimline','sp.brz_caaspclaimline','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','caaspcommunity','sp.brz_caaspcommunity','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','caaspfacilitymaterial','sp.brz_caaspfacilitymaterial','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','caasppricingrule','sp.brz_caasppricingrule','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','caasproute','sp.brz_caasproute','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','caasptransactiontype','sp.brz_caasptransactiontype','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','caasptruck','sp.brz_caasptruck','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','caastateoperating','sp.brz_caastateoperating','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','contactperson','sp.brz_contactperson','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','dirpartytable','sp.brz_dirpartytable','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','dirperson','sp.brz_dirperson','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','dirpersonname','sp.brz_dirpersonname','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','docuref','sp.brz_docuref','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','docutype','sp.brz_docutype','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','docuvalue','sp.brz_docuvalue','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','ecorescategory','sp.brz_ecorescategory','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','ecoresproductcategory','sp.brz_ecoresproductcategory','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','ecoresproducttranslation','sp.brz_ecoresproducttranslation','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','inventbatch','sp.brz_inventbatch','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','inventlocation','sp.brz_inventlocation','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','inventtable','sp.brz_inventtable','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','inventtransferline','sp.brz_inventtransferline','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','logisticsaddressstate','sp.brz_logisticsaddressstate','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','logisticselectronicaddress','sp.brz_logisticselectronicaddress','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','logisticspostaladdress','sp.brz_logisticspostaladdress','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','pdsbatchattributes','sp.brz_pdsbatchattributes','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','purchagreementheader','sp.brz_purchagreementheader','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','purchline','sp.brz_purchline','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','sysdatabaselog','sp.brz_sysdatabaselog','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','taxregistration','sp.brz_taxregistration','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','taxregistrationtype','sp.brz_taxregistrationtype','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','vendgroup','sp.brz_vendgroup','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','vendtable','sp.brz_vendtable','incremental','SinkModifiedOn','accountnum,dataareaid','lg_brz_sp',5,1,'2026-12-14 14:38:34','platform_admin','sp'),
-- SP active additions (2026-12-15)
('d365','agreementheader','sp.brz_agreementheader','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-15 10:17:12','platform_admin','sp'),
('d365','caasphauler','sp.brz_caasphauler','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-15 10:17:12','platform_admin','sp'),
('d365','caaspproviderhauler','sp.brz_caaspproviderhauler','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-15 10:17:12','platform_admin','sp'),
('d365','caasptransactiontypestate','sp.brz_caasptransactiontypestate','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-15 10:17:12','platform_admin','sp'),
('d365','caaspparameters','sp.brz_caaspparameters','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 12:14:55','platform_admin','sp'),
('d365','caasppricingruleline','sp.brz_caasppricingruleline','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 12:14:55','platform_admin','sp'),
('d365','caamateriallist','sp.brz_caamateriallist','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 14:38:34','platform_admin','sp'),
('d365','caamateriallistline','sp.brz_caamateriallistline','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 14:38:34','platform_admin','sp'),
('d365','caarejectreason','sp.brz_caarejectreason','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 14:38:34','platform_admin','sp'),
('d365','caavendstateoperation','sp.brz_caavendstateoperation','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 14:38:34','platform_admin','sp'),
('d365','caavendstateoperationline','sp.brz_caavendstateoperationline','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 14:38:34','platform_admin','sp'),
('d365','dirpartylocation','sp.brz_dirpartylocation','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 14:38:34','platform_admin','sp'),
('d365','dirpartyrelationship','sp.brz_dirpartyrelationship','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 14:38:34','platform_admin','sp'),
('d365','dlvmode','sp.brz_dlvmode','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 14:38:34','platform_admin','sp'),
('d365','ecorescategoryhierarchy','sp.brz_ecorescategoryhierarchy','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 14:38:34','platform_admin','sp'),
('d365','ecorescategoryhierarchyrole','sp.brz_ecorescategoryhierarchyrole','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 14:38:34','platform_admin','sp'),
('d365','ecorescategoryhierarchytranslation','sp.brz_ecorescategoryhierarchytranslation','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 14:38:34','platform_admin','sp'),
('d365','ecorescategorytranslation','sp.brz_ecorescategorytranslation','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 14:38:34','platform_admin','sp'),
('d365','inventdim','sp.brz_inventdim','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 14:38:34','platform_admin','sp'),
('d365','logisticsaddresscountryregion','sp.brz_logisticsaddresscountryregion','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 14:38:34','platform_admin','sp'),
('d365','purchtable','sp.brz_purchtable','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 14:38:34','platform_admin','sp'),
('d365','taxgroupheading','sp.brz_taxgroupheading','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 14:38:34','platform_admin','sp'),
('d365','taxregistrationtypeapplicabilityrule','sp.brz_taxregistrationtypeapplicabilityrule','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 14:38:34','platform_admin','sp'),
('d365','vendinvoiceinfoline','sp.brz_vendinvoiceinfoline','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 14:38:34','platform_admin','sp'),
('d365','vendinvoiceinfotable','sp.brz_vendinvoiceinfotable','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 14:38:34','platform_admin','sp'),
('d365','vendpackingslipjour','sp.brz_vendpackingslipjour','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,1,'2026-12-14 14:38:34','platform_admin','sp'),
-- SP inactive
('d365','serviceprovidercontractpo','sp.brz_serviceprovidercontractpo','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,0,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','serviceprovidercustodycheckpoint','sp.brz_serviceprovidercustodycheckpoint','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,0,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','serviceproviderfacilityattestation','sp.brz_serviceproviderfacilityattestation','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,0,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','serviceproviderlotlineage','sp.brz_serviceproviderlotlineage','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,0,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','serviceproviderserviceapplication','sp.brz_serviceproviderserviceapplication','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,0,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','serviceprovidertransaction','sp.brz_serviceprovidertransaction','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,0,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','serviceprovidertransactiondetail','sp.brz_serviceprovidertransactiondetail','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,0,'2026-12-14 06:48:21','platform_admin','sp'),
('d365','serviceprovidertransportationsegment','sp.brz_serviceprovidertransportationsegment','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_sp',5,0,'2026-12-14 06:48:21','platform_admin','sp'),
-- PRO active
('d365','caappprogramyear','pro.brz_caappprogramyear','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_pro',5,1,'2026-12-14 06:48:21','platform_admin','pro'),
('d365','caappstateoperating','pro.brz_caappstateoperating','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_pro',5,1,'2026-12-14 06:48:21','platform_admin','pro'),
('d365','contactperson','pro.brz_contactperson','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_pro',5,1,'2026-12-14 06:48:21','platform_admin','pro'),
('d365','custtable','pro.brz_custtable','incremental','SinkModifiedOn','accountnum,dataareaid','lg_brz_pro',5,1,'2026-12-14 14:38:34','platform_admin','pro'),
('d365','dirdunsnumber','pro.brz_dirdunsnumber','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_pro',5,1,'2026-12-14 06:48:21','platform_admin','pro'),
('d365','dirorganizationbase','pro.brz_dirorganizationbase','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_pro',5,1,'2026-12-14 06:48:21','platform_admin','pro'),
('d365','dirpartytable','pro.brz_dirpartytable','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_pro',5,1,'2026-12-14 06:48:21','platform_admin','pro'),
('d365','dirperson','pro.brz_dirperson','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_pro',5,1,'2026-12-14 06:48:21','platform_admin','pro'),
('d365','dirpersonname','pro.brz_dirpersonname','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_pro',5,1,'2026-12-14 06:48:21','platform_admin','pro'),
('d365','logisticsaddressstate','pro.brz_logisticsaddressstate','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_pro',5,1,'2026-12-14 06:48:21','platform_admin','pro'),
('d365','logisticselectronicaddress','pro.brz_logisticselectronicaddress','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_pro',5,1,'2026-12-14 06:48:21','platform_admin','pro'),
('d365','logisticspostaladdress','pro.brz_logisticspostaladdress','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_pro',5,1,'2026-12-14 06:48:21','platform_admin','pro'),
('d365','caaproducerbrand','pro.brz_caaproducerbrand','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_pro',5,1,'2026-12-15 10:17:12','platform_admin','pro'),
('d365','caamateriallist','pro.brz_caamateriallist','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_pro',5,1,'2026-12-14 14:38:34','platform_admin','pro'),
('d365','caamateriallistline','pro.brz_caamateriallistline','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_pro',5,1,'2026-12-14 14:38:34','platform_admin','pro'),
('d365','caaproducerbrandstate','pro.brz_caaproducerbrandstate','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_pro',5,1,'2026-12-14 14:38:34','platform_admin','pro'),
('d365','custgroup','pro.brz_custgroup','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_pro',5,1,'2026-12-14 14:38:34','platform_admin','pro'),
('d365','dirorganization','pro.brz_dirorganization','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_pro',5,1,'2026-12-14 14:38:34','platform_admin','pro'),
('d365','dirpartyrelationship','pro.brz_dirpartyrelationship','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_pro',5,1,'2026-12-14 14:38:34','platform_admin','pro'),
('d365','ecoresproducttranslation','pro.brz_ecoresproducttranslation','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_pro',5,1,'2026-12-14 14:38:34','platform_admin','pro'),
('d365','inventtable','pro.brz_inventtable','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_pro',5,1,'2026-12-14 14:38:34','platform_admin','pro'),
('d365','logisticsaddresscountryregion','pro.brz_logisticsaddresscountryregion','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_pro',5,1,'2026-12-14 14:38:34','platform_admin','pro'),
('d365','logisticselectronicaddressrole','pro.brz_logisticselectronicaddressrole','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_pro',5,1,'2026-12-14 14:38:34','platform_admin','pro'),
-- PRO inactive
('d365','caaproduceraffiliation','pro.brz_caaproduceraffiliation','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_pro',5,0,'2026-12-14 06:48:21','platform_admin','pro'),
('d365','caappregistrationdetail','pro.brz_caappregistrationdetail','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_pro',5,0,'2026-12-14 06:48:21','platform_admin','pro'),
('d365','caappregistrationperiod','pro.brz_caappregistrationperiod','incremental','SinkModifiedOn','recid,dataareaid','lg_brz_pro',5,0,'2026-12-14 06:48:21','platform_admin','pro');

INSERT INTO [dbo].[ctl_source_registry]
    (source_system, source_object, target_bronze_table, load_type, change_tracking_column,
     key_columns, load_group, overlap_minutes, is_active, configured_ts, updated_by, domain_code)
SELECT s.source_system, s.source_object, s.target_bronze_table, s.load_type, s.change_tracking_column,
       s.key_columns, s.load_group, s.overlap_minutes, s.is_active, s.configured_ts, s.updated_by, s.domain_code
FROM @src s
WHERE NOT EXISTS (SELECT 1 FROM [dbo].[ctl_source_registry] r
                  WHERE r.domain_code = s.domain_code AND r.source_object = s.source_object
                    AND r.target_bronze_table = s.target_bronze_table);
PRINT CONCAT('ctl_source_registry rows inserted: ', @@ROWCOUNT);

INSERT INTO [dbo].[ctl_watermark] (domain_code, object, layer, watermark_value, last_committed_batch_id, ingested_ts, updated_by)
SELECT s.domain_code, s.source_object, 'brz', NULL, NULL, CONVERT(datetime2(0), SYSUTCDATETIME()), 'platform_admin'
FROM @src s
WHERE NOT EXISTS (SELECT 1 FROM [dbo].[ctl_watermark] w
                  WHERE w.domain_code = s.domain_code AND w.object = s.source_object AND w.layer = 'brz');
PRINT CONCAT('ctl_watermark rows inserted: ', @@ROWCOUNT);

SELECT domain_code, is_active, COUNT(*) AS tables
FROM [dbo].[ctl_source_registry]
GROUP BY domain_code, is_active
ORDER BY domain_code, is_active DESC;
GO


-- ============================================================
-- SECTION 3: ctl_target_object  (45 rows)
-- ============================================================

INSERT INTO [dbo].[ctl_target_object]
    (domain_code, layer, target_table, load_pattern, business_key, is_active, load_order, configured_ts, updated_by)
SELECT v.d, v.l, v.t, v.p, v.k, v.a, v.o, v.ts, 'platform_admin'
FROM (VALUES
    -- SP silver
    ('sp','slv','slv_sp_service_provider','SCD2','source_key',1,2,'2026-12-14 06:48:44'),
    ('sp','slv','slv_sp_type','SCD1','source_key',1,1,'2026-12-14 06:48:44'),
    ('sp','slv','slv_sp_state','SCD2','source_key',1,1,'2026-12-14 06:48:44'),
    ('sp','slv','slv_sp_operating_state','SCD2','source_key',1,3,'2026-12-14 06:48:44'),
    ('sp','slv','slv_sp_service','SCD2','source_key',1,1,'2026-12-14 06:48:44'),
    ('sp','slv','slv_sp_state_service','SCD2','source_key',1,2,'2026-12-14 06:48:44'),
    ('sp','slv','slv_sp_service_application','SCD1','source_key',1,3,'2026-12-14 06:48:44'),
    ('sp','slv','slv_sp_transaction_type','SCD1','source_key',1,2,'2026-12-14 06:48:44'),
    ('sp','slv','slv_sp_transaction','SCD1','source_key',1,3,'2026-12-14 15:15:35'),
    ('sp','slv','slv_sp_transaction_line','SCD1','source_key',1,4,'2026-12-14 15:15:35'),
    ('sp','slv','slv_sp_material','SCD2','source_key',1,2,'2026-12-14 06:48:44'),
    ('sp','slv','slv_sp_claim','SCD1','source_key',1,3,'2026-12-14 06:48:44'),
    ('sp','slv','slv_sp_claim_line','APPEND','source_key',1,5,'2026-12-14 06:48:44'),
    -- PRO silver
    ('pro','slv','slv_pro_state','SCD2','source_key',1,1,'2026-12-14 06:49:04'),
    ('pro','slv','slv_pro_producer','SCD2','source_key',1,1,'2026-12-14 06:49:04'),
    ('pro','slv','slv_pro_program_year','SCD2','source_key',1,2,'2026-12-14 06:49:04'),
    ('pro','slv','slv_pro_registration','SCD2','source_key',1,2,'2026-12-14 06:49:04'),
    ('pro','slv','slv_pro_registration_period','SCD2','source_key',1,3,'2026-12-14 06:49:04'),
    ('pro','slv','slv_pro_registration_detail','SCD2','source_key',1,3,'2026-12-14 06:49:04'),
    ('pro','slv','slv_pro_report_type','SCD2','source_key',1,3,'2026-12-14 06:49:04'),
    ('pro','slv','slv_pro_producer_class','SCD1','source_key',1,3,'2026-12-14 06:49:04'),
    ('pro','slv','slv_pro_reporting_determination','SCD2','source_key',1,4,'2026-12-14 06:49:04'),
    ('pro','slv','slv_pro_report','SCD1','source_key',1,5,'2026-12-14 06:49:04'),
    ('pro','slv','slv_pro_material','SCD2','source_key',1,NULL,'2026-12-14 15:15:35'),
    -- SP gold
    ('sp','gld','dim_date','SCD1','date_sk',1,1,'2026-12-14 06:49:33'),
    ('sp','gld','dim_state','SCD1','state_id',1,1,'2026-12-14 06:49:33'),
    ('sp','gld','dim_service_provider','SCD2','service_provider_id,valid_from',1,2,'2026-12-14 06:49:33'),
    ('sp','gld','dim_service','SCD2','state_service_id,valid_from',1,2,'2026-12-14 06:49:33'),
    ('sp','gld','dim_transaction_type','SCD1','transaction_type_id',1,2,'2026-12-14 06:49:33'),
    ('sp','gld','dim_material','SCD2','material_id,valid_from',1,2,'2026-12-14 06:49:33'),
    ('sp','gld','fact_provider_coverage','SCD1','operating_state_id',1,3,'2026-12-14 06:49:33'),
    ('sp','gld','fact_claim','SCD1','claim_id',1,3,'2026-12-14 06:49:33'),
    ('sp','gld','fact_claim_line','APPEND','claim_line_id',1,4,'2026-12-14 06:49:33'),
    ('sp','gld','fact_transaction','APPEND','transaction_id',1,4,'2026-12-14 06:49:33'),
    ('sp','gld','fact_transaction_line','APPEND','transaction_line_id',1,5,'2026-12-14 06:49:33'),
    -- PRO gold
    ('pro','gld','dim_date','SCD1','date_sk',1,1,'2026-12-14 06:50:00'),
    ('pro','gld','dim_state','SCD1','state_id',1,1,'2026-12-14 06:50:00'),
    ('pro','gld','dim_producer','SCD2','producer_id,valid_from',1,2,'2026-12-14 06:50:00'),
    ('pro','gld','dim_program_year','SCD2','program_year_id,valid_from',1,2,'2026-12-14 06:50:00'),
    ('pro','gld','dim_report_type','SCD2','report_type_id,valid_from',1,2,'2026-12-14 06:50:00'),
    ('pro','gld','dim_producer_class','SCD1','producer_class_id',1,2,'2026-12-14 06:50:00'),
    ('pro','gld','fact_producer_registration','SCD1','registration_id',1,3,'2026-12-14 06:50:00'),
    ('pro','gld','fact_reporting_obligation','SCD1','registration_id,program_year_id,report_type_id',1,4,'2026-12-14 06:50:00'),
    ('pro','gld','dim_material','SCD2','material_id,valid_from',1,2,'2026-12-14 15:15:35')
) AS v(d, l, t, p, k, a, o, ts)
WHERE NOT EXISTS (SELECT 1 FROM [dbo].[ctl_target_object] x
                  WHERE x.domain_code = v.d AND x.layer = v.l AND x.target_table = v.t);
PRINT CONCAT('ctl_target_object rows inserted: ', @@ROWCOUNT);

SELECT domain_code, layer, COUNT(*) AS cnt FROM [dbo].[ctl_target_object]
GROUP BY domain_code, layer ORDER BY domain_code, layer;
GO


-- ============================================================
-- SECTION 4: ctl_object_dependency  (149 rows)
-- ============================================================

INSERT INTO [dbo].[ctl_object_dependency] (domain_code, target_table, input_table, configured_ts, updated_by)
SELECT v.d, v.t, v.i, v.ts, 'platform_admin'
FROM (VALUES
    -- SP silver (bronze inputs)
    ('sp','slv_sp_service_provider','sp.brz_vendtable','2026-12-14 06:50:21'),
    ('sp','slv_sp_service_provider','sp.brz_dirpartytable','2026-12-14 06:50:21'),
    ('sp','slv_sp_service_provider','sp.brz_dirpartylocation','2026-12-14 06:50:21'),
    ('sp','slv_sp_service_provider','sp.brz_taxregistration','2026-12-14 06:50:21'),
    ('sp','slv_sp_service_provider','sp.brz_taxregistrationtypeapplicabilityrule','2026-12-14 06:50:21'),
    ('sp','slv_sp_service_provider','sp.brz_taxregistrationtype','2026-12-14 06:50:21'),
    ('sp','slv_sp_service_provider','sp.brz_logisticselectronicaddress','2026-12-14 06:50:21'),
    ('sp','slv_sp_service_provider','sp.brz_logisticspostaladdress','2026-12-14 06:50:21'),
    ('sp','slv_sp_service_provider','sp.brz_vendgroup','2026-12-14 06:50:21'),
    ('sp','slv_sp_type','sp.brz_vendgroup','2026-12-14 06:50:21'),
    ('sp','slv_sp_state','sp.brz_logisticsaddressstate','2026-12-14 06:50:21'),
    ('sp','slv_sp_operating_state','sp.brz_caastateoperating','2026-12-14 06:50:21'),
    ('sp','slv_sp_operating_state','sp.brz_vendtable','2026-12-14 06:50:21'),
    ('sp','slv_sp_operating_state','sp.brz_logisticsaddressstate','2026-12-14 06:50:21'),
    ('sp','slv_sp_service','sp.brz_caaserviceactivity','2026-12-14 06:50:21'),
    ('sp','slv_sp_service','sp.brz_ecorescategory','2026-12-14 06:50:21'),
    ('sp','slv_sp_state_service','sp.brz_caaserviceactivitystate','2026-12-14 06:50:21'),
    ('sp','slv_sp_state_service','sp.brz_caaserviceactivity','2026-12-14 06:50:21'),
    ('sp','slv_sp_state_service','sp.brz_logisticsaddressstate','2026-12-14 06:50:21'),
    ('sp','slv_sp_service_application','sp.brz_caavendstateoperation','2026-12-14 06:50:21'),
    ('sp','slv_sp_service_application','sp.brz_vendtable','2026-12-14 06:50:21'),
    ('sp','slv_sp_service_application','sp.brz_caaserviceactivity','2026-12-14 06:50:21'),
    ('sp','slv_sp_service_application','sp.brz_caaserviceactivitystate','2026-12-14 06:50:21'),
    ('sp','slv_sp_service_application','sp.brz_caavendstateoperationline','2026-12-15 06:36:53'),
    ('sp','slv_sp_transaction_type','sp.brz_caasptransactiontype','2026-12-14 06:50:21'),
    ('sp','slv_sp_transaction_type','sp.brz_caaserviceactivity','2026-12-14 06:50:21'),
    ('sp','slv_sp_material','sp.brz_logisticsaddressstate','2026-12-15 06:29:31'),
    ('sp','slv_sp_transaction_line','sp.brz_inventtable','2026-12-14 06:50:21'),
    ('sp','slv_sp_material','sp.brz_inventtable','2026-12-14 06:50:21'),
    ('sp','slv_sp_material','sp.brz_ecoresproducttranslation','2026-12-14 06:50:21'),
    ('sp','slv_sp_claim','sp.brz_caaspclaim','2026-12-14 06:50:21'),
    ('sp','slv_sp_claim','sp.brz_vendtable','2026-12-14 06:50:21'),
    ('sp','slv_sp_claim','sp.brz_caasptransactiontype','2026-12-14 06:50:21'),
    ('sp','slv_sp_claim','sp.brz_purchagreementheader','2026-12-14 06:50:21'),
    ('sp','slv_sp_claim_line','sp.brz_caaspclaimline','2026-12-14 06:50:21'),
    ('sp','slv_sp_claim_line','sp.brz_caaspclaim','2026-12-14 06:50:21'),
    ('sp','slv_sp_claim_line','sp.brz_caasppricingrule','2026-12-14 06:50:21'),
    ('sp','slv_sp_claim_line','sp.brz_inventtable','2026-12-14 06:50:21'),
    ('sp','slv_sp_transaction','sp.brz_caaspclaim','2026-12-14 14:51:08'),
    ('sp','slv_sp_transaction','sp.brz_caaspclaimline','2026-12-14 14:51:08'),
    ('sp','slv_sp_transaction','sp.brz_caasptransactiontype','2026-12-14 14:51:08'),
    ('sp','slv_sp_transaction','sp.brz_vendtable','2026-12-14 14:51:08'),
    ('sp','slv_sp_transaction_line','sp.brz_caaspclaim','2026-12-14 14:51:08'),
    ('sp','slv_sp_transaction_line','sp.brz_caaspclaimline','2026-12-14 14:51:08'),
    ('sp','slv_sp_material','sp.brz_caamateriallist','2026-12-14 14:51:08'),
    ('sp','slv_sp_material','sp.brz_caamateriallistline','2026-12-14 14:51:08'),
    -- SP silver (silver parents)
    ('sp','slv_sp_claim','slv_sp_service_provider','2026-12-14 14:51:08'),
    ('sp','slv_sp_claim','slv_sp_state_service','2026-12-14 14:51:08'),
    ('sp','slv_sp_claim','slv_sp_transaction_type','2026-12-14 14:51:08'),
    ('sp','slv_sp_claim_line','slv_sp_claim','2026-12-14 14:51:08'),
    ('sp','slv_sp_claim_line','slv_sp_material','2026-12-14 14:51:08'),
    ('sp','slv_sp_claim_line','slv_sp_transaction_line','2026-12-14 14:51:08'),
    ('sp','slv_sp_material','slv_sp_state','2026-12-14 14:51:08'),
    ('sp','slv_sp_operating_state','slv_sp_service_provider','2026-12-14 14:51:08'),
    ('sp','slv_sp_operating_state','slv_sp_state','2026-12-14 14:51:08'),
    ('sp','slv_sp_service_application','slv_sp_service_provider','2026-12-14 14:51:08'),
    ('sp','slv_sp_service_application','slv_sp_state_service','2026-12-14 14:51:08'),
    ('sp','slv_sp_service_provider','slv_sp_type','2026-12-14 14:51:08'),
    ('sp','slv_sp_state_service','slv_sp_service','2026-12-14 14:51:08'),
    ('sp','slv_sp_state_service','slv_sp_state','2026-12-14 14:51:08'),
    ('sp','slv_sp_transaction','slv_sp_service_provider','2026-12-14 14:51:08'),
    ('sp','slv_sp_transaction','slv_sp_state_service','2026-12-14 14:51:08'),
    ('sp','slv_sp_transaction','slv_sp_transaction_type','2026-12-14 14:51:08'),
    ('sp','slv_sp_transaction_line','slv_sp_material','2026-12-14 14:51:08'),
    ('sp','slv_sp_transaction_line','slv_sp_transaction','2026-12-14 14:51:08'),
    ('sp','slv_sp_transaction_type','slv_sp_service','2026-12-14 14:51:08'),
    -- SP gold
    ('sp','dim_date','lh_gld_sp.dim_date','2026-12-14 06:50:21'),
    ('sp','dim_state','lh_slv_sp.slv_sp_state','2026-12-14 06:50:21'),
    ('sp','dim_service_provider','lh_slv_sp.slv_sp_service_provider','2026-12-14 06:50:21'),
    ('sp','dim_service_provider','lh_slv_sp.slv_sp_type','2026-12-14 06:50:21'),
    ('sp','dim_service','lh_slv_sp.slv_sp_state_service','2026-12-14 06:50:21'),
    ('sp','dim_service','lh_slv_sp.slv_sp_service','2026-12-14 06:50:21'),
    ('sp','dim_service','lh_slv_sp.slv_sp_state','2026-12-14 06:50:21'),
    ('sp','dim_transaction_type','lh_slv_sp.slv_sp_transaction_type','2026-12-14 06:50:21'),
    ('sp','dim_material','lh_slv_sp.slv_sp_material','2026-12-14 06:50:21'),
    ('sp','fact_provider_coverage','lh_slv_sp.slv_sp_operating_state','2026-12-14 06:50:21'),
    ('sp','fact_provider_coverage','lh_slv_sp.slv_sp_service_application','2026-12-14 06:50:21'),
    ('sp','fact_claim','lh_slv_sp.slv_sp_claim','2026-12-14 06:50:21'),
    ('sp','fact_claim','lh_slv_sp.slv_sp_claim_line','2026-12-14 06:50:21'),
    ('sp','fact_claim_line','lh_slv_sp.slv_sp_claim_line','2026-12-14 06:50:21'),
    ('sp','fact_claim_line','lh_slv_sp.slv_sp_claim','2026-12-14 06:50:21'),
    ('sp','fact_transaction','lh_slv_sp.slv_sp_claim_line','2026-12-14 14:51:08'),
    ('sp','fact_transaction','lh_slv_sp.slv_sp_transaction','2026-12-14 14:51:08'),
    ('sp','fact_transaction','lh_slv_sp.slv_sp_transaction_line','2026-12-14 14:51:08'),
    ('sp','fact_transaction_line','lh_slv_sp.slv_sp_claim_line','2026-12-14 14:51:08'),
    ('sp','fact_transaction_line','lh_slv_sp.slv_sp_transaction','2026-12-14 14:51:08'),
    ('sp','fact_transaction_line','lh_slv_sp.slv_sp_transaction_line','2026-12-14 14:51:08'),
    -- PRO silver (bronze inputs)
    ('pro','slv_pro_state','pro.brz_logisticsaddressstate','2026-12-14 06:50:21'),
    ('pro','slv_pro_producer','pro.brz_custtable','2026-12-14 06:50:21'),
    ('pro','slv_pro_producer','pro.brz_dirpartytable','2026-12-14 06:50:21'),
    ('pro','slv_pro_producer','pro.brz_logisticselectronicaddress','2026-12-14 06:50:21'),
    ('pro','slv_pro_producer','pro.brz_logisticspostaladdress','2026-12-14 06:50:21'),
    ('pro','slv_pro_producer','pro.brz_dirorganizationbase','2026-12-14 06:50:21'),
    ('pro','slv_pro_producer','pro.brz_dirdunsnumber','2026-12-14 06:50:21'),
    ('pro','slv_pro_program_year','pro.brz_caappprogramyear','2026-12-14 06:50:21'),
    ('pro','slv_pro_program_year','pro.brz_logisticsaddressstate','2026-12-14 06:50:21'),
    ('pro','slv_pro_registration','pro.brz_caappstateoperating','2026-12-14 06:50:21'),
    ('pro','slv_pro_registration','pro.brz_custtable','2026-12-14 06:50:21'),
    ('pro','slv_pro_registration','pro.brz_logisticsaddressstate','2026-12-14 06:50:21'),
    ('pro','slv_pro_registration_period','pro.brz_caappregistrationperiod','2026-12-14 06:50:21'),
    ('pro','slv_pro_registration_period','pro.brz_caappstateoperating','2026-12-14 06:50:21'),
    ('pro','slv_pro_registration_detail','pro.brz_caappregistrationdetail','2026-12-14 06:50:21'),
    ('pro','slv_pro_registration_detail','pro.brz_caappstateoperating','2026-12-14 06:50:21'),
    ('pro','slv_pro_report_type','pro.brz_caareporttype','2026-12-14 06:50:21'),
    ('pro','slv_pro_report_type','pro.brz_caappprogramyear','2026-12-14 06:50:21'),
    ('pro','slv_pro_producer_class','pro.brz_caaproducerclass','2026-12-14 06:50:21'),
    ('pro','slv_pro_producer_class','pro.brz_caappprogramyear','2026-12-14 06:50:21'),
    ('pro','slv_pro_reporting_determination','pro.brz_caaproducerreportingdetermination','2026-12-14 06:50:21'),
    ('pro','slv_pro_reporting_determination','pro.brz_custtable','2026-12-14 06:50:21'),
    ('pro','slv_pro_reporting_determination','pro.brz_caappstateoperating','2026-12-14 06:50:21'),
    ('pro','slv_pro_reporting_determination','pro.brz_caappprogramyear','2026-12-14 06:50:21'),
    ('pro','slv_pro_reporting_determination','pro.brz_caaproducerclass','2026-12-14 06:50:21'),
    ('pro','slv_pro_report','pro.brz_caaproducerreport','2026-12-14 06:50:21'),
    ('pro','slv_pro_report','pro.brz_custtable','2026-12-14 06:50:21'),
    ('pro','slv_pro_report','pro.brz_caappstateoperating','2026-12-14 06:50:21'),
    ('pro','slv_pro_report','pro.brz_caappprogramyear','2026-12-14 06:50:21'),
    ('pro','slv_pro_report','pro.brz_caareporttype','2026-12-14 06:50:21'),
    ('pro','slv_pro_report','pro.brz_caaproducerreportingdetermination','2026-12-14 06:50:21'),
    ('pro','slv_pro_material','pro.brz_caamateriallist','2026-12-14 14:51:08'),
    ('pro','slv_pro_material','pro.brz_caamateriallistline','2026-12-14 14:51:08'),
    ('pro','slv_pro_material','pro.brz_ecoresproducttranslation','2026-12-14 14:51:08'),
    ('pro','slv_pro_material','pro.brz_inventtable','2026-12-14 14:51:08'),
    -- PRO silver (silver parents)
    ('pro','slv_pro_producer_class','slv_pro_program_year','2026-12-14 14:51:08'),
    ('pro','slv_pro_program_year','slv_pro_state','2026-12-14 14:51:08'),
    ('pro','slv_pro_registration','slv_pro_producer','2026-12-14 14:51:08'),
    ('pro','slv_pro_registration','slv_pro_state','2026-12-14 14:51:08'),
    ('pro','slv_pro_registration_detail','slv_pro_registration','2026-12-14 14:51:08'),
    ('pro','slv_pro_registration_period','slv_pro_registration','2026-12-14 14:51:08'),
    ('pro','slv_pro_report','slv_pro_producer','2026-12-14 14:51:08'),
    ('pro','slv_pro_report','slv_pro_program_year','2026-12-14 14:51:08'),
    ('pro','slv_pro_report','slv_pro_registration','2026-12-14 14:51:08'),
    ('pro','slv_pro_report','slv_pro_report_type','2026-12-14 14:51:08'),
    ('pro','slv_pro_report','slv_pro_reporting_determination','2026-12-14 14:51:08'),
    ('pro','slv_pro_report_type','slv_pro_program_year','2026-12-14 14:51:08'),
    ('pro','slv_pro_reporting_determination','slv_pro_producer','2026-12-14 14:51:08'),
    ('pro','slv_pro_reporting_determination','slv_pro_producer_class','2026-12-14 14:51:08'),
    ('pro','slv_pro_reporting_determination','slv_pro_program_year','2026-12-14 14:51:08'),
    ('pro','slv_pro_reporting_determination','slv_pro_registration','2026-12-14 14:51:08'),
    -- PRO gold
    ('pro','dim_date','lh_gld_pro.dim_date','2026-12-14 06:50:21'),
    ('pro','dim_state','lh_slv_pro.slv_pro_state','2026-12-14 06:50:21'),
    ('pro','dim_producer','lh_slv_pro.slv_pro_producer','2026-12-14 06:50:21'),
    ('pro','dim_program_year','lh_slv_pro.slv_pro_program_year','2026-12-14 06:50:21'),
    ('pro','dim_report_type','lh_slv_pro.slv_pro_report_type','2026-12-14 06:50:21'),
    ('pro','dim_producer_class','lh_slv_pro.slv_pro_producer_class','2026-12-14 06:50:21'),
    ('pro','fact_producer_registration','lh_slv_pro.slv_pro_registration','2026-12-14 06:50:21'),
    ('pro','fact_reporting_obligation','lh_slv_pro.slv_pro_reporting_determination','2026-12-14 06:50:21'),
    ('pro','fact_reporting_obligation','lh_slv_pro.slv_pro_report','2026-12-14 06:50:21'),
    ('pro','dim_material','lh_slv_pro.slv_pro_material','2026-12-14 14:51:08')
) AS v(d, t, i, ts)
WHERE NOT EXISTS (SELECT 1 FROM [dbo].[ctl_object_dependency] x
                  WHERE x.domain_code = v.d AND x.target_table = v.t AND x.input_table = v.i);
PRINT CONCAT('ctl_object_dependency rows inserted: ', @@ROWCOUNT);

SELECT domain_code, COUNT(*) AS dependencies FROM [dbo].[ctl_object_dependency] GROUP BY domain_code;
GO


-- ============================================================
-- SECTION 5: ctl_dq_rules  (13 rows)
-- ============================================================

INSERT INTO [dbo].[ctl_dq_rules]
    (domain_code, rule_id, target_table, rule_expression, severity, is_active, configured_ts, updated_by)
SELECT v.d, v.r, v.t, v.e, v.s, v.a, v.ts, 'platform_admin'
FROM (VALUES
    -- Generic platform rules (plt / *)
    ('plt','DQ01_schema',       '*', NULL,                                                                                                           'reject',     1,'2026-12-14 09:11:48'),
    ('plt','DQ02_type_cast',    '*', NULL,                                                                                                           'quarantine', 1,'2026-12-14 09:11:48'),
    ('plt','DQ03_key_not_null', '*', NULL,                                                                                                           'quarantine', 1,'2026-12-14 09:11:48'),
    ('plt','DQ05_key_unique',   '*', NULL,                                                                                                           'reject',     1,'2026-12-14 09:11:48'),
    ('plt','DQ07_fk_unresolved','*', NULL,                                                                                                           'warn',       1,'2026-12-14 06:51:30'),
    ('plt','DQ09_fk_parent_missing','*', NULL,                                                                                                       'quarantine', 1,'2026-12-15 11:22:23'),
    ('plt','DQ14_reconcile',    '*', NULL,                                                                                                           'reject',     1,'2026-12-14 15:01:34'),
    -- SP table-specific
    ('sp', 'DQ04_salesforce_account_id_required','slv_sp_service_provider', 'nullif(trim(salesforce_account_id), '''') IS NOT NULL',                 'quarantine', 1,'2026-12-14 06:51:31'),
    ('sp', 'DQ06_salesforce_account_id_unique',  'slv_sp_service_provider', 'nullif(trim(salesforce_account_id), '''') IS NULL OR count(1) OVER (PARTITION BY salesforce_account_id) = 1', 'quarantine', 1,'2026-12-14 06:51:31'),
    -- PRO table-specific
    ('pro','DQ04_salesforce_account_id_required','slv_pro_producer',        'nullif(trim(salesforce_account_id), '''') IS NOT NULL',                 'quarantine', 1,'2026-12-14 06:51:31'),
    ('pro','DQ06_salesforce_account_id_unique',  'slv_pro_producer',        'nullif(trim(salesforce_account_id), '''') IS NULL OR count(1) OVER (PARTITION BY salesforce_account_id) = 1', 'quarantine', 1,'2026-12-14 06:51:31'),
    ('pro','DQ08_one_current_version',           'slv_pro_report',          'NOT COALESCE(is_current_version, false) OR count(1) OVER (PARTITION BY report_number, is_current_version) = 1', 'quarantine', 1,'2026-12-14 06:51:31')
) AS v(d, r, t, e, s, a, ts)
WHERE NOT EXISTS (SELECT 1 FROM [dbo].[ctl_dq_rules] x
                  WHERE x.domain_code = v.d AND x.rule_id = v.r AND x.target_table = v.t);
PRINT CONCAT('ctl_dq_rules rows inserted: ', @@ROWCOUNT);

SELECT domain_code, rule_id, target_table, severity, is_active
FROM [dbo].[ctl_dq_rules]
ORDER BY CASE WHEN target_table = '*' THEN 0 ELSE 1 END, domain_code, target_table, rule_id;
GO


-- ============================================================
-- SECTION 6: ctl_recon_rule  (38 rows)
-- ============================================================

INSERT INTO [dbo].[ctl_recon_rule]
    (domain_code, rule_id, source_table, target_table, measure, tolerance, layer, source_key, target_key, source_filter, is_active, configured_ts, updated_by)
SELECT v.d, v.r, v.src, v.tgt, v.m, v.tol, v.lyr, v.sk, v.tk, NULLIF(v.sf,''), v.a, v.ts, 'platform_admin'
FROM (VALUES
    -- SP silver
    ('sp','RC_slv_slv_sp_claim',              'sp.brz_caaspclaim',                 'slv_sp_claim',              'key_match',   0.0,'slv','Id','source_key','',                                                                              1,'2026-12-14 06:51:49'),
    ('sp','RC_slv_slv_sp_claim_line',         'sp.brz_caaspclaimline',             'slv_sp_claim_line',         'key_match',   0.0,'slv','Id','source_key','',                                                                              1,'2026-12-14 06:51:49'),
    ('sp','RC_slv_slv_sp_material',           'sp.brz_inventtable',                'slv_sp_material',           'key_match',   0.0,'slv','Id','source_key','caaisspmaterial = 1',                                                           1,'2026-12-14 06:51:49'),
    ('sp','RC_slv_slv_sp_operating_state',    'sp.brz_caastateoperating',          'slv_sp_operating_state',    'key_match',   0.0,'slv','Id','source_key','active = 1',                                                                    1,'2026-12-14 06:51:49'),
    ('sp','RC_slv_slv_sp_service',            'sp.brz_caaserviceactivity',         'slv_sp_service',            'key_match',   0.0,'slv','Id','source_key','',                                                                              1,'2026-12-14 06:51:49'),
    ('sp','RC_slv_slv_sp_service_application','sp.brz_caaactivityreportsubmission','slv_sp_service_application','key_match',   0.0,'slv','Id','source_key','',                                                                              0,'2026-12-15 06:36:53'),
    ('sp','RC_slv_slv_sp_service_provider',   'sp.brz_vendtable',                  'slv_sp_service_provider',   'key_match',   0.0,'slv','Id','source_key','',                                                                              1,'2026-12-14 06:51:49'),
    ('sp','RC_slv_slv_sp_state',              'sp.brz_logisticsaddressstate',      'slv_sp_state',              'key_match',   0.0,'slv','Id','source_key','',                                                                              1,'2026-12-14 06:51:49'),
    ('sp','RC_slv_slv_sp_state_service',      'sp.brz_caaserviceactivitystate',    'slv_sp_state_service',      'key_match',   0.0,'slv','Id','source_key','',                                                                              1,'2026-12-14 06:51:49'),
    ('sp','RC_slv_slv_sp_transaction',        'sp.brz_caaspclaimline',             'slv_sp_transaction',        'key_match',   0.0,'slv','Id','source_key','',                                                                              1,'2026-12-14 15:05:06'),
    ('sp','RC_slv_slv_sp_transaction_line',   'sp.brz_caaspclaimline',             'slv_sp_transaction_line',   'key_match',   0.0,'slv','Id','source_key','',                                                                              1,'2026-12-14 15:05:06'),
    ('sp','RC_slv_slv_sp_transaction_type',   'sp.brz_caasptransactiontype',       'slv_sp_transaction_type',   'key_match',   0.0,'slv','Id','source_key','',                                                                              1,'2026-12-14 06:51:49'),
    ('sp','RC_slv_slv_sp_type',               'sp.brz_vendgroup',                  'slv_sp_type',               'key_match',   0.0,'slv','Id','source_key','',                                                                              1,'2026-12-14 06:51:49'),
    -- PRO silver
    ('pro','RC_slv_slv_pro_producer',               'pro.brz_custtable',                      'slv_pro_producer',              'key_match',0.0,'slv','Id','source_key','',1,'2026-12-14 06:51:49'),
    ('pro','RC_slv_slv_pro_producer_class',          'pro.brz_caaproducerclass',               'slv_pro_producer_class',        'key_match',0.0,'slv','Id','source_key','',1,'2026-12-14 06:51:49'),
    ('pro','RC_slv_slv_pro_program_year',            'pro.brz_caappprogramyear',               'slv_pro_program_year',          'key_match',0.0,'slv','Id','source_key','',1,'2026-12-14 06:51:49'),
    ('pro','RC_slv_slv_pro_registration',            'pro.brz_caappstateoperating',            'slv_pro_registration',          'key_match',0.0,'slv','Id','source_key','',1,'2026-12-14 06:51:49'),
    ('pro','RC_slv_slv_pro_registration_detail',     'pro.brz_caappregistrationdetail',        'slv_pro_registration_detail',   'key_match',0.0,'slv','Id','source_key','',1,'2026-12-14 06:51:49'),
    ('pro','RC_slv_slv_pro_registration_period',     'pro.brz_caappregistrationperiod',        'slv_pro_registration_period',   'key_match',0.0,'slv','Id','source_key','',1,'2026-12-14 06:51:49'),
    ('pro','RC_slv_slv_pro_report',                  'pro.brz_caaproducerreport',              'slv_pro_report',                'key_match',0.0,'slv','Id','source_key','',1,'2026-12-14 06:51:49'),
    ('pro','RC_slv_slv_pro_report_type',             'pro.brz_caareporttype',                  'slv_pro_report_type',           'key_match',0.0,'slv','Id','source_key','',1,'2026-12-14 06:51:49'),
    ('pro','RC_slv_slv_pro_reporting_determination', 'pro.brz_caaproducerreportingdetermination','slv_pro_reporting_determination','key_match',0.0,'slv','Id','source_key','',1,'2026-12-14 06:51:49'),
    ('pro','RC_slv_slv_pro_state',                   'pro.brz_logisticsaddressstate',          'slv_pro_state',                 'key_match',0.0,'slv','Id','source_key','',1,'2026-12-14 06:51:49'),
    -- SP gold
    ('sp','RC_gld_dim_material',         'slv_sp_material',         'dim_material',         'key_coverage',0.0,'gld','material_id,valid_from',       'material_id,valid_from',       'is_deleted = false',                              1,'2026-12-14 06:51:49'),
    ('sp','RC_gld_dim_service',          'slv_sp_state_service',    'dim_service',          'key_coverage',0.0,'gld','state_service_id,valid_from',   'state_service_id,valid_from',  'is_deleted = false',                              1,'2026-12-14 06:51:49'),
    ('sp','RC_gld_dim_service_provider', 'slv_sp_service_provider', 'dim_service_provider', 'key_coverage',0.0,'gld','service_provider_id,valid_from','service_provider_id,valid_from','is_deleted = false',                             1,'2026-12-14 06:51:49'),
    ('sp','RC_gld_dim_state',            'slv_sp_state',            'dim_state',            'key_coverage',0.0,'gld','state_id',                      'state_id',                     'is_deleted = false AND is_current = true',         1,'2026-12-14 06:51:49'),
    ('sp','RC_gld_dim_transaction_type', 'slv_sp_transaction_type', 'dim_transaction_type', 'key_coverage',0.0,'gld','transaction_type_id',           'transaction_type_id',          'is_deleted = false',                              1,'2026-12-14 06:51:49'),
    ('sp','RC_gld_fact_claim',           'slv_sp_claim',            'fact_claim',           'key_coverage',0.0,'gld','claim_id',                      'claim_id',                     'is_deleted = false',                              1,'2026-12-14 06:51:49'),
    ('sp','RC_gld_fact_claim_line',      'slv_sp_claim_line',       'fact_claim_line',      'key_coverage',0.0,'gld','claim_line_id',                 'claim_line_id',                'is_deleted = false AND claim_id IN (SELECT claim_id FROM silver.slv_sp_claim WHERE NOT is_deleted)', 1,'2026-12-14 06:51:49'),
    ('sp','RC_gld_fact_provider_coverage','slv_sp_operating_state', 'fact_provider_coverage','key_coverage',0.0,'gld','operating_state_id',           'operating_state_id',           'is_deleted = false AND is_current = true',         1,'2026-12-14 06:51:49'),
    -- PRO gold
    ('pro','RC_gld_dim_producer',              'slv_pro_producer',       'dim_producer',              'key_coverage',0.0,'gld','producer_id,valid_from',     'producer_id,valid_from',     'is_deleted = false',                     1,'2026-12-14 06:51:49'),
    ('pro','RC_gld_dim_producer_class',        'slv_pro_producer_class', 'dim_producer_class',        'key_coverage',0.0,'gld','producer_class_id',          'producer_class_id',          'is_deleted = false',                     1,'2026-12-14 06:51:49'),
    ('pro','RC_gld_dim_program_year',          'slv_pro_program_year',   'dim_program_year',          'key_coverage',0.0,'gld','program_year_id,valid_from',  'program_year_id,valid_from',  'is_deleted = false',                    1,'2026-12-14 06:51:49'),
    ('pro','RC_gld_dim_report_type',           'slv_pro_report_type',    'dim_report_type',           'key_coverage',0.0,'gld','report_type_id,valid_from',   'report_type_id,valid_from',   'is_deleted = false',                    1,'2026-12-14 06:51:49'),
    ('pro','RC_gld_dim_state',                 'slv_pro_state',          'dim_state',                 'key_coverage',0.0,'gld','state_id',                    'state_id',                    'is_deleted = false AND is_current = true',1,'2026-12-14 06:51:49'),
    ('pro','RC_gld_fact_producer_registration','slv_pro_registration',   'fact_producer_registration','key_coverage',0.0,'gld','registration_id',             'registration_id',             'is_deleted = false AND is_current = true',1,'2026-12-14 06:51:49')
) AS v(d, r, src, tgt, m, tol, lyr, sk, tk, sf, a, ts)
WHERE NOT EXISTS (SELECT 1 FROM [dbo].[ctl_recon_rule] x
                  WHERE x.domain_code = v.d AND x.rule_id = v.r);
PRINT CONCAT('ctl_recon_rule rows inserted: ', @@ROWCOUNT);

SELECT domain_code, layer, COUNT(*) AS rules FROM [dbo].[ctl_recon_rule]
GROUP BY domain_code, layer ORDER BY domain_code, layer;
GO


-- ============================================================
-- NOTE: ctl_column_mapping is in a separate file.
-- Run: insert-ctl-data/02_insert_column_mapping.sql
-- (column_mapping.csv has 400+ rows — kept in its own file)
-- ============================================================
