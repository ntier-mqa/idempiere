





-- 
drop function zz_is_levy_paying(numeric,timestamp without time zone)

```sql
CREATE OR REPLACE FUNCTION zz_is_levy_paying(p_bpartner_id numeric, p_date timestamp without time zone)
RETURNS CHAR(1) AS $$
DECLARE
    v_prev_year_id numeric;
BEGIN
    SELECT y2.C_Year_ID INTO v_prev_year_id
    FROM C_Year y2
    WHERE SPLIT_PART(y2.description, '-', 2) = (
        EXTRACT(YEAR FROM p_date)::INTEGER - 1
    )::VARCHAR
    AND y2.AD_Client_ID = 1000000;

    IF EXISTS (
        SELECT 1 FROM ZZ_Levy_Paying lp
        WHERE lp.C_BPartner_ID = p_bpartner_id
        AND lp.C_Year_ID = v_prev_year_id
    ) THEN
        RETURN 'Y';
    ELSE
        RETURN 'N';
    END IF;
END;
$$ LANGUAGE plpgsql STABLE;
```

The inner subquery looking up `p_year_id` in `C_Year` is no longer needed — we extract the year directly from `p_date`, subtract 1, and match against the description. For example, if `p_date` is in 2025, it looks for a description ending in `2024`.

drop function zz_is_wsp_atr_exists(p_bpartner_id numeric, p_date timestamp without time zone)

CREATE OR REPLACE FUNCTION zz_is_wsp_atr_exists(p_bpartner_id numeric, p_date timestamp without time zone)
RETURNS CHAR(1) AS $$
DECLARE
    v_fiscalyear varchar;
BEGIN
    SELECT y2.fiscalyear INTO v_fiscalyear
    FROM C_Year y2
    WHERE SPLIT_PART(y2.description, '-', 2) = (
        EXTRACT(YEAR FROM p_date)::INTEGER
    )::VARCHAR
    AND y2.AD_Client_ID = 1000000;

    IF EXISTS (
        SELECT 1 FROM ZZ_WSP_ATR_Approvals ap
        WHERE ap.C_BPartner_ID = p_bpartner_id
        AND ap.ZZ_Financial_Year = v_fiscalyear
    ) THEN
        RETURN 'Y';
    ELSE
        RETURN 'N';
    END IF;
END;
$$ LANGUAGE plpgsql STABLE;


SELECT 1 FROM ZZ_WSP_ATR_Approvals ap
        WHERE ap.C_BPartner_ID = 1051883
        AND ap.ZZ_Financial_Year = '2025'



    SELECT y2.C_Year_ID 
    FROM C_Year y2
    WHERE y2.FiscalYear = (
        (SELECT y.FiscalYear::INTEGER 
         FROM C_Year y 
         WHERE y.C_Year_ID = 1000003
         AND y.AD_Client_ID = 1000000) - 1
    )::VARCHAR 
    AND y2.AD_Client_ID = 1000000
    
    
    SELECT 1 FROM ZZ_WSP_ATR_Approvals ap
        WHERE ap.C_BPartner_ID = 1061775
        AND ap.ZZ_Financial_Year::NUMERIC = 1000000
    
        
        select zz_is_wsp_atr_exists(1061775,(select a.datedoc from zz_application_form a where documentno = '1000380'))
        
        SELECT y2.description 
    FROM C_Year y2
    WHERE SPLIT_PART(y2.description, '-', 2) = (
        EXTRACT(YEAR FROM (select a.datedoc from zz_application_form a where documentno = '1000380'))::INTEGER
    )::VARCHAR
    AND y2.AD_Client_ID = 1000000;
    

