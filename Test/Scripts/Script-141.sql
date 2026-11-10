CREATE TABLE adempiere.zz_bg_job_queue (
  zz_bg_job_queue_id numeric(10) NOT NULL,
  ad_client_id        numeric(10) NOT NULL,
  ad_org_id           numeric(10) NOT NULL,
  ad_user_id          numeric(10) NOT NULL,

  ad_process_id       numeric(10) NOT NULL,     -- the process you want to run (Validate/Import)
  record_id           numeric(10) NOT NULL,     -- submittedId

  status              varchar(2)  NOT NULL DEFAULT 'Q',  -- Q=Queued, R=Running, D=Done, E=Error
  created             timestamp   NOT NULL DEFAULT now(),
  started             timestamp   NULL,
  finished            timestamp   NULL,

  ad_pinstance_id     numeric(10) NULL,
  summary             text        NULL,

  isactive            bpchar(1)   NOT NULL DEFAULT 'Y',
  createdby           numeric(10) NOT NULL DEFAULT 100,
  updated             timestamp   NOT NULL DEFAULT now(),
  updatedby           numeric(10) NOT NULL DEFAULT 100,

  CONSTRAINT zz_bg_job_queue_pk PRIMARY KEY (zz_bg_job_queue_id)
);

CREATE INDEX zz_bg_job_queue_i1
ON adempiere.zz_bg_job_queue (ad_client_id, ad_process_id, status, created);

