-- Idempotent migration: add per-branch stamping targets to ZZ_WF_Lines
DO $$
BEGIN
  -- Who approved/submitted (will store AD_User_ID on the document)
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_schema='adempiere' AND table_name='zz_wf_lines' AND column_name='zz_approved_user_col_id'
  ) THEN
    ALTER TABLE adempiere.zz_wf_lines
      ADD COLUMN ZZ_Approved_User_Col_ID INTEGER
        REFERENCES adempiere.ad_column(ad_column_id);
    COMMENT ON COLUMN adempiere.zz_wf_lines.ZZ_Approved_User_Col_ID
      IS 'AD_Column_ID on the action table to receive the user who approved/submitted';
  END IF;

  -- Who rejected (will store AD_User_ID on the document)
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_schema='adempiere' AND table_name='zz_wf_lines' AND column_name='zz_rejected_user_col_id'
  ) THEN
    ALTER TABLE adempiere.zz_wf_lines
      ADD COLUMN ZZ_Rejected_User_Col_ID INTEGER
        REFERENCES adempiere.ad_column(ad_column_id);
    COMMENT ON COLUMN adempiere.zz_wf_lines.ZZ_Rejected_User_Col_ID
      IS 'AD_Column_ID on the action table to receive the user who rejected';
  END IF;

  -- Approved/submitted date-time (will store Timestamp on the document)
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_schema='adempiere' AND table_name='zz_wf_lines' AND column_name='zz_approved_ts_col_id'
  ) THEN
    ALTER TABLE adempiere.zz_wf_lines
      ADD COLUMN ZZ_Approved_TS_Col_ID INTEGER
        REFERENCES adempiere.ad_column(ad_column_id);
    COMMENT ON COLUMN adempiere.zz_wf_lines.ZZ_Approved_TS_Col_ID
      IS 'AD_Column_ID on the action table to receive the approval/submission timestamp';
  END IF;

  -- Rejected date-time (will store Timestamp on the document)
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_schema='adempiere' AND table_name='zz_wf_lines' AND column_name='zz_rejected_ts_col_id'
  ) THEN
    ALTER TABLE adempiere.zz_wf_lines
      ADD COLUMN ZZ_Rejected_TS_Col_ID INTEGER
        REFERENCES adempiere.ad_column(ad_column_id);
    COMMENT ON COLUMN adempiere.zz_wf_lines.ZZ_Rejected_TS_Col_ID
      IS 'AD_Column_ID on the action table to receive the rejection timestamp';
  END IF;
END$$;
