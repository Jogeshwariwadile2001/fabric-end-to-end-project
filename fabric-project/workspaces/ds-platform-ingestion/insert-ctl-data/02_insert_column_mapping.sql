-- ============================================================
-- CAA DS Platform Ingestion — ctl_column_mapping inserts
-- Source: local-files/control-tables/column_mapping.csv
-- 398 rows (SP: 192, PRO: 206)
-- Idempotent: WHERE NOT EXISTS on (domain_code, target_table, target_column)
-- Run after insert_all_ctl_data.sql
-- ============================================================

-- source_column is NULL for surrogate/derived columns — allow NULLs
IF EXISTS (
    SELECT 1 FROM sys.columns
    WHERE object_id = OBJECT_ID('dbo.ctl_column_mapping')
      AND name = 'source_column' AND is_nullable = 0
)
    ALTER TABLE [dbo].[ctl_column_mapping] ALTER COLUMN [source_column] VARCHAR(200) NULL;
GO

INSERT INTO [dbo].[ctl_column_mapping]
    (domain_code, target_table, source_column, target_column, data_type, sensitivity_flag, configured_ts, updated_by)
SELECT v.d, v.t, NULLIF(v.sc, 'NULL'), v.tc, v.dt, v.sf, v.ts, v.upd
FROM (VALUES
    -- ================================================================
    -- SP slv_sp_service_provider (24 rows)
    -- ================================================================
    ('sp','slv_sp_service_provider','NULL','service_provider_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service_provider','vt.Id','source_key','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service_provider','vt.accountnum','d365_service_provider_accountnum','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service_provider','vt.caamdmid','legacy_mdm_id','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service_provider','vt.caasalesforceaccountid','salesforce_account_id','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service_provider','dpt.name','name','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service_provider','dpt.knownas','legal_name','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service_provider','coalesce(vgg.Id, vg.Id)','sp_type_id','bigint','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_service_provider','pvt.Id','parent_service_provider_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service_provider','pdpt.name','parent_service_provider_name','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service_provider','vt.caaspstatus','status','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service_provider','NULL','onboarding_status','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service_provider','vt.caacompanydetailsstatus','company_details_status','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service_provider','NULL','workday_supplier_id','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service_provider','NULL','financial_onboarding_status','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service_provider','NULL','procurement_review_status','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service_provider','NULL','financial_synced_on','timestamp','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service_provider','tr.registrationnumber','tax_id_number','string','Y','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service_provider','trt.taxregstrationtype','tax_id_type','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service_provider','lea.locator','website','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service_provider','concat_ws('', '', lpa.street, lpa.city, lpa.state, lpa.zipcode, lpa.countryregionid)','company_address','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service_provider','vt.createddatetime','created_on','timestamp','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service_provider','vt.modifieddatetime','modified_on','timestamp','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service_provider','vt.caacorrelationid','correlation_id','string','N','2026-12-14 06:50:49','platform_admin'),
    -- ================================================================
    -- SP slv_sp_type (9 rows)
    -- ================================================================
    ('sp','slv_sp_type','NULL','sp_type_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_type','vg.Id','source_key','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_type','vg.vendgroup','code','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_type','vg.name','name','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_type','pvg.Id','parent_sp_type_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_type','vg.caadescription','description','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_type','vg.createddatetime','created_on','timestamp','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_type','vg.modifieddatetime','modified_on','timestamp','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_type','NULL','correlation_id','string','N','2026-12-14 06:50:49','platform_admin'),
    -- ================================================================
    -- SP slv_sp_state (9 rows)
    -- ================================================================
    ('sp','slv_sp_state','NULL','state_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_state','las.Id','source_key','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_state','lower(las.stateid)','state_code','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_state','las.name','name','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_state','las.countryregionid','country_code','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_state','NULL','is_sp_enabled','boolean','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_state','las.createddatetime','created_on','timestamp','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_state','las.modifieddatetime','modified_on','timestamp','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_state','NULL','correlation_id','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_state','NULL','is_visible','boolean','N','2026-12-14 06:50:49','platform_admin'),
    -- ================================================================
    -- SP slv_sp_operating_state (9 rows)
    -- ================================================================
    ('sp','slv_sp_operating_state','NULL','operating_state_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_operating_state','cso.Id','source_key','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_operating_state','vt.Id','service_provider_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_operating_state','las.Id','state_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_operating_state','cso.externalrefid','salesforce_ref_id','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_operating_state','cso.createddatetime','created_on','timestamp','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_operating_state','cso.modifieddatetime','modified_on','timestamp','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_operating_state','cso.correlationid','correlation_id','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_operating_state','lower(cso.stateid)','state_code','string','N','2026-12-14 06:50:49','platform_admin'),
    -- ================================================================
    -- SP slv_sp_service (11 rows)
    -- ================================================================
    ('sp','slv_sp_service','NULL','service_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service','csa.Id','source_key','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service','csa.servicename','name','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service','csa.hastransactions','has_transactions','boolean','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service','csa.details','details','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service','csa.howtoapply','how_to_apply','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service','csa.active','status','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service','csa.createddatetime','created_on','timestamp','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service','csa.modifieddatetime','modified_on','timestamp','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service','csa.correlationid','correlation_id','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service','csa.isvisibleonportal','is_visible','boolean','N','2026-12-14 06:50:49','platform_admin'),
    -- ================================================================
    -- SP slv_sp_state_service (12 rows)
    -- ================================================================
    ('sp','slv_sp_state_service','NULL','state_service_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_state_service','cas.Id','source_key','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_state_service','csa.Id','service_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_state_service','las.Id','state_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_state_service','cas.version','version','int','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_state_service','cas.validfrom','source_valid_from','date','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_state_service','cas.validto','source_valid_to','date','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_state_service','cas.active','status','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_state_service','cas.createddatetime','created_on','timestamp','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_state_service','cas.modifieddatetime','modified_on','timestamp','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_state_service','NULL','correlation_id','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_state_service','lower(cas.stateid)','state_code','string','N','2026-12-14 06:50:49','platform_admin'),
    -- ================================================================
    -- SP slv_sp_service_application (23 rows)
    -- ================================================================
    ('sp','slv_sp_service_application','NULL','service_application_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service_application','coalesce(arsline.Id, ars.Id)','source_key','string','N','2026-12-15 06:36:53','usp_ctl_register_object'),
    ('sp','slv_sp_service_application','ars.stateoperationid','application_number','string','N','2026-12-15 06:36:53','usp_ctl_register_object'),
    ('sp','slv_sp_service_application','vt.Id','service_provider_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service_application','cas.Id','state_service_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service_application','ars.status','status','string','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_service_application','NULL','submitted_by_contact_id','bigint','N','2026-12-15 06:36:53','usp_ctl_register_object'),
    ('sp','slv_sp_service_application','ars.validfrom','submitted_on','timestamp','N','2026-12-15 06:36:53','usp_ctl_register_object'),
    ('sp','slv_sp_service_application','NULL','reviewed_by','string','N','2026-12-15 06:36:53','usp_ctl_register_object'),
    ('sp','slv_sp_service_application','NULL','reviewed_on','timestamp','N','2026-12-15 06:36:53','usp_ctl_register_object'),
    ('sp','slv_sp_service_application','NULL','decision_reason','string','N','2026-12-15 06:36:53','usp_ctl_register_object'),
    ('sp','slv_sp_service_application','NULL','withdrawn_reason','string','N','2026-12-15 06:36:53','usp_ctl_register_object'),
    ('sp','slv_sp_service_application','NULL','expected_tons','decimal(14,2)','N','2026-12-15 06:36:53','usp_ctl_register_object'),
    ('sp','slv_sp_service_application','NULL','households_served','int','N','2026-12-15 06:36:53','usp_ctl_register_object'),
    ('sp','slv_sp_service_application','NULL','estimated_reimbursement_value','decimal(14,2)','N','2026-12-15 06:36:53','usp_ctl_register_object'),
    ('sp','slv_sp_service_application','NULL','assessment','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service_application','NULL','expiration_date','date','N','2026-12-15 06:36:53','usp_ctl_register_object'),
    ('sp','slv_sp_service_application','NULL','renewal_date','date','N','2026-12-15 06:36:53','usp_ctl_register_object'),
    ('sp','slv_sp_service_application','NULL','questionnaire_result','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service_application','ars.createddatetime','created_on','timestamp','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_service_application','greatest(ars.modifieddatetime, arsline.modifieddatetime)','modified_on','timestamp','N','2026-12-15 06:36:53','usp_ctl_register_object'),
    ('sp','slv_sp_service_application','NULL','correlation_id','string','N','2026-12-15 06:36:53','usp_ctl_register_object'),
    ('sp','slv_sp_service_application','lower(ars.stateid)','state_code','string','N','2026-12-14 06:50:49','platform_admin'),
    -- ================================================================
    -- SP slv_sp_transaction_type (11 rows)
    -- ================================================================
    ('sp','slv_sp_transaction_type','NULL','transaction_type_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_transaction_type','tt.Id','source_key','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_transaction_type','csa.Id','service_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_transaction_type','tt.code','code','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_transaction_type','tt.name','name','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_transaction_type','tt.structureversion','structure_version','int','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_transaction_type','tt.description','description','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_transaction_type','tt.status','status','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_transaction_type','tt.createddatetime','created_on','timestamp','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_transaction_type','tt.modifieddatetime','modified_on','timestamp','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_transaction_type','NULL','correlation_id','string','N','2026-12-14 06:50:49','platform_admin'),
    -- ================================================================
    -- SP slv_sp_transaction (22 rows)
    -- ================================================================
    ('sp','slv_sp_transaction','NULL','transaction_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_transaction','cll.Id','source_key','string','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_transaction','concat(cl.claimid, ''/'', cll.linenum)','transaction_number','string','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_transaction','cll.providerreference','sp_reference','string','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_transaction','vt.Id','service_provider_id','bigint','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_transaction','NULL','state_service_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_transaction','tt.Id','transaction_type_id','bigint','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_transaction','cll.fromlocationid','from_facility_id','string','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_transaction','cll.tolocationid','to_facility_id','string','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_transaction','cll.communityid','community_id','string','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_transaction','NULL','truck_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_transaction','NULL','route_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_transaction','cll.loadid','load_id','string','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_transaction','cll.eventdate','event_date','timestamp','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_transaction','cl.status','status','string','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_transaction','CASE WHEN cl.status = 5 THEN cl.reviewcomment END','rejection_reason','string','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_transaction','cl.createdby','attested_by','string','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_transaction','cl.submitteddatetime','attested_on','timestamp','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_transaction','cl.createddatetime','created_on','timestamp','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_transaction','cl.modifieddatetime','modified_on','timestamp','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_transaction','NULL','correlation_id','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_transaction','lower(cl.stateid)','state_code','string','N','2026-12-14 14:57:10','platform_admin'),
    -- ================================================================
    -- SP slv_sp_transaction_line (13 rows)
    -- ================================================================
    ('sp','slv_sp_transaction_line','NULL','transaction_line_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_transaction_line','cll.Id','source_key','string','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_transaction_line','cll.Id','transaction_id','bigint','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_transaction_line','NULL','lot_id','string','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_transaction_line','NULL','direction','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_transaction_line','it.Id','material_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_transaction_line','cll.quantity','shipped_qty','decimal(14,3)','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_transaction_line','cll.pricedqty','accepted_net_qty','decimal(14,3)','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_transaction_line','cll.unitid','uom','string','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_transaction_line','cl.createddatetime','created_on','timestamp','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_transaction_line','cl.modifieddatetime','modified_on','timestamp','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_transaction_line','NULL','correlation_id','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_transaction_line','lower(cl.stateid)','state_code','string','N','2026-12-14 14:57:10','platform_admin'),
    -- ================================================================
    -- SP slv_sp_material (19 rows)
    -- ================================================================
    ('sp','slv_sp_material','NULL','material_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_material','it.Id','source_key','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_material','it.caamdmid','legacy_mdm_id','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_material','it.itemid','code','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_material','ept.name','name','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_material','NULL','parent_material_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_material','mll.ismixed','is_mixed','boolean','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_material','las.Id','state_id','bigint','N','2026-12-15 06:29:31','platform_admin'),
    ('sp','slv_sp_material','it.createddatetime','created_on','timestamp','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_material','it.modifieddatetime','modified_on','timestamp','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_material','NULL','correlation_id','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_material','lower(it.caastateid)','state_code','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_material','nullif(trim(mll.categoryname),'''')','category_name','string','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_material','nullif(trim(mll.gradename),'''')','grade_name','string','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_material','mll.isactive','is_active','boolean','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_material','mll.statematerialid','state_material_id','string','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_material','nullif(trim(mll.subcategoryname),'''')','sub_category_name','string','N','2026-12-14 14:57:10','platform_admin'),
    ('sp','slv_sp_material','mll.unitid','unit_id','string','N','2026-12-14 14:57:10','platform_admin'),
    -- ================================================================
    -- SP slv_sp_claim (19 rows)
    -- ================================================================
    ('sp','slv_sp_claim','NULL','claim_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim','cl.Id','source_key','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim','cl.claimid','claim_number','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim','vt.Id','service_provider_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim','NULL','state_service_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim','pah.recid','contract_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim','NULL','transaction_linked','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim','NULL','claim_period','date','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim','cl.calculatedtotal','calculated_amount','decimal(14,2)','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim','NULL','requested_amount','decimal(14,2)','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim','NULL','approved_amount','decimal(14,2)','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim','cl.status','status','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim','NULL','phase','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim','NULL','workday_invoice_id','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim','cl.createddatetime','created_on','timestamp','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim','cl.modifieddatetime','modified_on','timestamp','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim','NULL','correlation_id','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim','lower(cl.stateid)','state_code','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim','tt.Id','transaction_type_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    -- ================================================================
    -- SP slv_sp_claim_line (14 rows)
    -- ================================================================
    ('sp','slv_sp_claim_line','NULL','claim_line_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim_line','cll.Id','source_key','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim_line','cl.Id','claim_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim_line','NULL','transaction_line_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim_line','pr.ruleid','parameter_id','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim_line','cll.pricingmethod','basis','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim_line','cll.quantity','quantity','decimal(14,3)','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim_line','cll.rate','rate','decimal(14,4)','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim_line','cll.calculatedamount','amount','decimal(14,2)','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim_line','cll.createddatetime','created_on','timestamp','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim_line','cll.modifieddatetime','modified_on','timestamp','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim_line','NULL','correlation_id','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim_line','lower(cl.stateid)','state_code','string','N','2026-12-14 06:50:49','platform_admin'),
    ('sp','slv_sp_claim_line','it.Id','material_id','bigint','N','2026-12-14 06:50:49','platform_admin'),
    -- ================================================================
    -- PRO slv_pro_state (12 rows)
    -- ================================================================
    ('pro','slv_pro_state','NULL','state_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_state','las.Id','source_key','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_state','lower(las.stateid)','state_code','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_state','las.name','name','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_state','las.countryregionid','country_code','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_state','NULL','is_producer_enabled','boolean','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_state','NULL','visible_for_registration','boolean','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_state','NULL','visible_for_reporting','boolean','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_state','NULL','allow_bulk_validate_reject','boolean','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_state','las.createddatetime','created_on','timestamp','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_state','las.modifieddatetime','modified_on','timestamp','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_state','NULL','correlation_id','string','N','2026-12-14 06:51:07','platform_admin'),
    -- ================================================================
    -- PRO slv_pro_producer (28 rows)
    -- ================================================================
    ('pro','slv_pro_producer','NULL','producer_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer','ct.Id','source_key','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer','ct.caalegacymdmid','legacy_mdm_id','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer','ct.caasalesforceaccountid','salesforce_account_id','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer','dpt.name','company_name','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer','dpt.knownas','dba_name','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer','pct.Id','parent_producer_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer','ct.caaultimateparentlegalname','ultimate_parent_legal_name','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer','ct.caaultimateparentein','ultimate_parent_ein','string','Y','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer','ct.caaproducertype','producer_type','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer','ct.caalegalentitytype','legal_entity_type','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer','ct.caataxidnumber','tax_id_number','string','Y','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer','dd.dunsnumber','duns_number','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer','ct.caaannualgrossrevenue','annual_gross_revenue','decimal(18,2)','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer','ct.caaindustries','industries','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer','lea.locator','website','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer','ct.caaproducerstatus','status','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer','ct.caamsastatus','msa_status','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer','CASE WHEN ct.caamsasigneddate > DATE''1900-01-01'' THEN ct.caamsasigneddate END','msa_signed_on','date','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer','ct.caapurchaseorderrequired','purchase_order_required','boolean','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer','ct.caanobrandprovided','no_brand_provided','boolean','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer','ct.caaworkdaycustomerid','workday_customer_id','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer','NULL','invoice_contact_email','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer','ct.caataxexemptionstatus','tax_exemption_status','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer','ct.createddatetime','created_on','timestamp','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer','ct.modifieddatetime','modified_on','timestamp','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer','dpt.caacorrelationid','correlation_id','string','N','2026-12-14 06:51:07','platform_admin'),
    -- ================================================================
    -- PRO slv_pro_program_year (18 rows)
    -- ================================================================
    ('pro','slv_pro_program_year','NULL','program_year_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_program_year','py.Id','source_key','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_program_year','las.Id','state_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_program_year','py.programyear','program_year','int','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_program_year','py.name','name','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_program_year','py.periodstartdate','period_start_date','date','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_program_year','py.periodenddate','period_end_date','date','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_program_year','py.windowopendate','registration_window_start_date','date','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_program_year','py.windowclosedate','registration_window_end_date','date','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_program_year','py.periodlabel','period_label','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_program_year','py.status','status','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_program_year','NULL','cmc_version_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_program_year','py.legacymdmid','legacy_mdm_id','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_program_year','cpy.Id','copied_from_program_year_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_program_year','py.createddatetime','created_on','timestamp','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_program_year','py.modifieddatetime','modified_on','timestamp','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_program_year','NULL','correlation_id','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_program_year','lower(py.stateid)','state_code','string','N','2026-12-14 06:51:07','platform_admin'),
    -- ================================================================
    -- PRO slv_pro_registration (25 rows)
    -- ================================================================
    ('pro','slv_pro_registration','NULL','registration_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration','r.Id','source_key','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration','ct.Id','producer_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration','las.Id','state_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration','r.externalrefid','salesforce_account_state_id','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration','NULL','registration_status','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration','NULL','assigned_by','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration','NULL','submitted_on','timestamp','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration','NULL','completed_on','timestamp','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration','NULL','reviewed_by','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration','NULL','decision_reason','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration','NULL','reporting_obligation_start_date','date','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration','NULL','reporting_obligation_end_date','date','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration','NULL','exit_date','date','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration','NULL','is_exempt','boolean','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration','NULL','exemption_status','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration','NULL','compliance_status','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration','NULL','non_compliance_reasons','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration','NULL','terms_accepted_on','timestamp','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration','NULL','terms_accepted_by','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration','NULL','docusign_status','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration','r.createddatetime','created_on','timestamp','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration','r.modifieddatetime','modified_on','timestamp','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration','r.correlationid','correlation_id','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration','lower(r.stateid)','state_code','string','N','2026-12-14 06:51:07','platform_admin'),
    -- ================================================================
    -- PRO slv_pro_registration_period (10 rows)
    -- ================================================================
    ('pro','slv_pro_registration_period','NULL','registration_period_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration_period','p.Id','source_key','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration_period','r.Id','registration_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration_period','p.startdate','start_date','date','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration_period','p.enddate','end_date','date','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration_period','p.periodtype','period_type','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration_period','p.createddatetime','created_on','timestamp','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration_period','p.modifieddatetime','modified_on','timestamp','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration_period','p.caacorrelationid','correlation_id','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration_period','lower(r.stateid)','state_code','string','N','2026-12-14 06:51:07','platform_admin'),
    -- ================================================================
    -- PRO slv_pro_registration_detail (12 rows)
    -- ================================================================
    ('pro','slv_pro_registration_detail','NULL','registration_detail_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration_detail','d.Id','source_key','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration_detail','r.Id','registration_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration_detail','d.attributecode','attribute_code','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration_detail','d.attributelabel','attribute_label','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration_detail','d.valuetype','value_type','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration_detail','d.value','value','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration_detail','d.formversion','form_version','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration_detail','d.createddatetime','created_on','timestamp','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration_detail','d.modifieddatetime','modified_on','timestamp','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration_detail','d.caacorrelationid','correlation_id','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_registration_detail','lower(r.stateid)','state_code','string','N','2026-12-14 06:51:07','platform_admin'),
    -- ================================================================
    -- PRO slv_pro_report_type (15 rows)
    -- ================================================================
    ('pro','slv_pro_report_type','NULL','report_type_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report_type','rt.Id','source_key','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report_type','py.Id','program_year_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report_type','rt.code','code','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report_type','rt.name','name','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report_type','rt.category','category','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report_type','rt.invoiceable','invoiceable','boolean','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report_type','rt.windowstartdate','window_start_date','date','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report_type','rt.windowenddate','window_end_date','date','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report_type','rt.isvisible','is_visible','boolean','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report_type','rt.formid','form_id','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report_type','rt.sequence','sequence','int','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report_type','rt.salesforcereportingyearforstateid','salesforce_reporting_year_for_state_id','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report_type','rt.createddatetime','created_on','timestamp','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report_type','rt.modifieddatetime','modified_on','timestamp','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report_type','rt.correlationid','correlation_id','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report_type','lower(py.stateid)','state_code','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report_type','py.year','program_year','int','N','2026-12-14 06:51:07','platform_admin'),
    -- ================================================================
    -- PRO slv_pro_producer_class (11 rows)
    -- ================================================================
    ('pro','slv_pro_producer_class','NULL','producer_class_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer_class','pc.Id','source_key','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer_class','py.Id','program_year_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer_class','pc.code','code','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer_class','pc.name','name','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer_class','pc.criteria','criteria','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer_class','pc.createddatetime','created_on','timestamp','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer_class','pc.modifieddatetime','modified_on','timestamp','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer_class','pc.correlationid','correlation_id','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer_class','lower(py.stateid)','state_code','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_producer_class','py.year','program_year','int','N','2026-12-14 06:51:07','platform_admin'),
    -- ================================================================
    -- PRO slv_pro_reporting_determination (17 rows)
    -- ================================================================
    ('pro','slv_pro_reporting_determination','NULL','reporting_determination_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_reporting_determination','rd.Id','source_key','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_reporting_determination','ct.Id','producer_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_reporting_determination','r.Id','registration_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_reporting_determination','py.Id','program_year_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_reporting_determination','pc.Id','producer_class_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_reporting_determination','NULL','reporting_type_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_reporting_determination','rd.basis','basis','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_reporting_determination','rd.exemptionoptions','exemption_options','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_reporting_determination','rd.determinedon','determined_on','date','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_reporting_determination','rd.determinedby','determined_by','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_reporting_determination','rd.status','status','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_reporting_determination','rd.createddatetime','created_on','timestamp','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_reporting_determination','rd.modifieddatetime','modified_on','timestamp','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_reporting_determination','rd.correlationid','correlation_id','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_reporting_determination','lower(py.stateid)','state_code','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_reporting_determination','py.year','program_year','int','N','2026-12-14 06:51:07','platform_admin'),
    -- ================================================================
    -- PRO slv_pro_report (31 rows)
    -- ================================================================
    ('pro','slv_pro_report','NULL','report_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','rp.Id','source_key','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','rp.reportnumber','report_number','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','rp.version','report_version','int','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','prp.Id','previous_report_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','rp.iscurrentversion','is_current_version','boolean','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','ct.Id','producer_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','r.Id','registration_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','py.Id','program_year_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','rt.Id','report_type_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','NULL','reporting_type_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','rd.Id','reporting_determination_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','rp.status','status','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','rp.formversion','form_version','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','rp.formresult','form_result','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','rp.totalpackagingweight','total_packaging_weight','decimal(18,3)','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','rp.materialvolumesmethodology','material_volumes_methodology','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','rp.salespathway','sales_pathway','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','rp.submittedby','submitted_by','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','rp.submittedon','submitted_on','timestamp','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','rp.submittedonbehalf','submitted_on_behalf','boolean','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','rp.reviewedby','reviewed_by','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','rp.reviewedon','reviewed_on','timestamp','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','rp.rejectionreason','rejection_reason','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','rp.reviewcomments','review_comments','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','NULL','submitted_copy_document_id','bigint','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','rp.createddatetime','created_on','timestamp','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','rp.modifieddatetime','modified_on','timestamp','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','rp.correlationid','correlation_id','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','lower(py.stateid)','state_code','string','N','2026-12-14 06:51:07','platform_admin'),
    ('pro','slv_pro_report','py.year','program_year','int','N','2026-12-14 06:51:07','platform_admin'),
    -- ================================================================
    -- PRO slv_pro_material (18 rows)
    -- ================================================================
    ('pro','slv_pro_material','nullif(trim(mll.categoryname),'''')','category_name','string','N','2026-12-14 14:57:10','platform_admin'),
    ('pro','slv_pro_material','it.itemid','code','string','N','2026-12-14 14:57:10','platform_admin'),
    ('pro','slv_pro_material','NULL','correlation_id','string','N','2026-12-14 14:57:10','platform_admin'),
    ('pro','slv_pro_material','it.createddatetime','created_on','timestamp','N','2026-12-14 14:57:10','platform_admin'),
    ('pro','slv_pro_material','nullif(trim(mll.gradename),'''')','grade_name','string','N','2026-12-14 14:57:10','platform_admin'),
    ('pro','slv_pro_material','mll.isactive','is_active','boolean','N','2026-12-14 14:57:10','platform_admin'),
    ('pro','slv_pro_material','mll.ismixed','is_mixed','boolean','N','2026-12-14 14:57:10','platform_admin'),
    ('pro','slv_pro_material','it.caamdmid','legacy_mdm_id','string','N','2026-12-14 14:57:10','platform_admin'),
    ('pro','slv_pro_material','NULL','material_id','bigint','N','2026-12-14 14:57:10','platform_admin'),
    ('pro','slv_pro_material','it.modifieddatetime','modified_on','timestamp','N','2026-12-14 14:57:10','platform_admin'),
    ('pro','slv_pro_material','ept.name','name','string','N','2026-12-14 14:57:10','platform_admin'),
    ('pro','slv_pro_material','NULL','parent_material_id','bigint','N','2026-12-14 14:57:10','platform_admin'),
    ('pro','slv_pro_material','it.Id','source_key','string','N','2026-12-14 14:57:10','platform_admin'),
    ('pro','slv_pro_material','lower(it.caastateid)','state_code','string','N','2026-12-14 14:57:10','platform_admin'),
    ('pro','slv_pro_material','NULL','state_id','bigint','N','2026-12-14 14:57:10','platform_admin'),
    ('pro','slv_pro_material','mll.statematerialid','state_material_id','string','N','2026-12-14 14:57:10','platform_admin'),
    ('pro','slv_pro_material','nullif(trim(mll.subcategoryname),'''')','sub_category_name','string','N','2026-12-14 14:57:10','platform_admin'),
    ('pro','slv_pro_material','mll.unitid','unit_id','string','N','2026-12-14 14:57:10','platform_admin')
) AS v(d, t, sc, tc, dt, sf, ts, upd)
WHERE NOT EXISTS (
    SELECT 1 FROM [dbo].[ctl_column_mapping] x
    WHERE x.domain_code = v.d AND x.target_table = v.t AND x.target_column = v.tc
);
PRINT CONCAT('ctl_column_mapping rows inserted: ', @@ROWCOUNT);

-- ================================================================
-- Rows with embedded single quotes in source_column — inserted separately
-- ================================================================

INSERT INTO [dbo].[ctl_column_mapping] (domain_code, target_table, source_column, target_column, data_type, sensitivity_flag, configured_ts, updated_by)
SELECT 'sp', 'slv_sp_material',
    'CASE WHEN nullif(trim(mll.gradename),'''') IS NOT NULL THEN ''2'' WHEN nullif(trim(mll.subcategoryname),'''') IS NOT NULL THEN ''1'' WHEN mll.itemid IS NOT NULL THEN ''0'' END',
    'material_level', 'string', 'N', '2026-12-14 14:57:10', 'platform_admin'
WHERE NOT EXISTS (SELECT 1 FROM [dbo].[ctl_column_mapping] WHERE domain_code='sp' AND target_table='slv_sp_material' AND target_column='material_level');

INSERT INTO [dbo].[ctl_column_mapping] (domain_code, target_table, source_column, target_column, data_type, sensitivity_flag, configured_ts, updated_by)
SELECT 'pro', 'slv_pro_producer',
    'CASE WHEN lpa.recid IS NOT NULL THEN to_json(named_struct(''street'', lpa.street, ''city'', lpa.city, ''state'', lpa.state, ''zip_code'', lpa.zipcode, ''country_code'', lpa.countryregionid)) END',
    'company_address', 'string', 'N', '2026-12-14 06:51:07', 'platform_admin'
WHERE NOT EXISTS (SELECT 1 FROM [dbo].[ctl_column_mapping] WHERE domain_code='pro' AND target_table='slv_pro_producer' AND target_column='company_address');

INSERT INTO [dbo].[ctl_column_mapping] (domain_code, target_table, source_column, target_column, data_type, sensitivity_flag, configured_ts, updated_by)
SELECT 'pro', 'slv_pro_material',
    'CASE WHEN nullif(trim(mll.gradename),'''') IS NOT NULL THEN ''2'' WHEN nullif(trim(mll.subcategoryname),'''') IS NOT NULL THEN ''1'' WHEN mll.itemid IS NOT NULL THEN ''0'' END',
    'material_level', 'string', 'N', '2026-12-14 14:57:10', 'platform_admin'
WHERE NOT EXISTS (SELECT 1 FROM [dbo].[ctl_column_mapping] WHERE domain_code='pro' AND target_table='slv_pro_material' AND target_column='material_level');

PRINT CONCAT('Long source_column rows inserted: ', @@ROWCOUNT);

SELECT domain_code, target_table, COUNT(*) AS cols
FROM [dbo].[ctl_column_mapping]
GROUP BY domain_code, target_table
ORDER BY domain_code, target_table;
GO
