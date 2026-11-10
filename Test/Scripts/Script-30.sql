-- ===============================================
-- iDempiere Custom Workflow: Core Tables (PostgreSQL)
-- Schema: adempiere
-- ===============================================

-- 1) Workflow Header
CREATE TABLE IF NOT EXISTS adempiere.ZZ_WF_Header (
    ZZ_WF_Header_ID      SERIAL PRIMARY KEY,
    AD_Client_ID         INTEGER NOT NULL,
    AD_Org_ID            INTEGER NOT NULL,
    IsActive             CHAR(1) NOT NULL DEFAULT 'Y' CHECK (IsActive IN ('Y','N')),
    Created              TIMESTAMP NOT NULL DEFAULT now(),
    CreatedBy            INTEGER NOT NULL,
    Updated              TIMESTAMP NOT NULL DEFAULT now(),
    UpdatedBy            INTEGER NOT NULL,

    AD_Table_ID          INTEGER NOT NULL,                 -- the action table controlled by this workflow
    Name                 VARCHAR(120) NOT NULL,
    Description          VARCHAR(255),

    ZZ_StartStatus       VARCHAR(2),                       -- optional default start state (e.g. 'DR')
    ZZ_FinalStatus       VARCHAR(2),                       -- optional final state     (e.g. 'AP' or 'CO')
    ZZ_NotifyMode        VARCHAR(1) NOT NULL DEFAULT 'B'   -- E=Email, N=Notice, B=Both
        CHECK (ZZ_NotifyMode IN ('E','N','B'))
);

-- 2) Workflow Lines (steps)
CREATE TABLE IF NOT EXISTS adempiere.ZZ_WF_Lines (
    ZZ_WF_Lines_ID       SERIAL PRIMARY KEY,
    AD_Client_ID         INTEGER NOT NULL,
    AD_Org_ID            INTEGER NOT NULL,
    IsActive             CHAR(1) NOT NULL DEFAULT 'Y' CHECK (IsActive IN ('Y','N')),
    Created              TIMESTAMP NOT NULL DEFAULT now(),
    CreatedBy            INTEGER NOT NULL,
    Updated              TIMESTAMP NOT NULL DEFAULT now(),
    UpdatedBy            INTEGER NOT NULL,

    ZZ_WF_Header_ID      INTEGER NOT NULL,
    SeqNo                INTEGER NOT NULL,

    Name                 VARCHAR(120) NOT NULL,
    Description          VARCHAR(255),

    AllowedFromStatus    VARCHAR(2) NOT NULL,              -- status required to enter this step
    SetDocAction         VARCHAR(2) NOT NULL,              -- action to wait on while this step is active
    NextStatusOnApprove  VARCHAR(2) NOT NULL,
    NextStatusOnReject   VARCHAR(2) NOT NULL,

    ZZ_Specific_Responsible_Col_ID INTEGER,                -- AD_Column_ID on action table (FK to a user column)

    MMailText_Request_ID  INTEGER,                         -- optional mail templates
    MMailText_Approved_ID INTEGER,
    MMailText_Rejected_ID INTEGER
);

-- 3) Roles allowed to action a step (many-to-many)
CREATE TABLE IF NOT EXISTS adempiere.ZZ_WF_Line_Role (
    ZZ_WF_Line_Role_ID   SERIAL PRIMARY KEY,
    AD_Client_ID         INTEGER NOT NULL,
    AD_Org_ID            INTEGER NOT NULL,
    IsActive             CHAR(1) NOT NULL DEFAULT 'Y' CHECK (IsActive IN ('Y','N')),
    Created              TIMESTAMP NOT NULL DEFAULT now(),
    CreatedBy            INTEGER NOT NULL,
    Updated              TIMESTAMP NOT NULL DEFAULT now(),
    UpdatedBy            INTEGER NOT NULL,

    ZZ_WF_Lines_ID       INTEGER NOT NULL,
    AD_Role_ID           INTEGER NOT NULL
);

-- 4) Per-record Audit Trail
CREATE TABLE IF NOT EXISTS adempiere.ZZ_WF_Audit (
    ZZ_WF_Audit_ID       SERIAL PRIMARY KEY,
    AD_Client_ID         INTEGER NOT NULL,
    AD_Org_ID            INTEGER NOT NULL,
    Created              TIMESTAMP NOT NULL DEFAULT now(),
    CreatedBy            INTEGER NOT NULL,
    AD_Table_ID          INTEGER NOT NULL,     -- action table
    Record_ID            INTEGER NOT NULL,     -- record in action table
    ZZ_WF_Lines_ID       INTEGER NOT NULL,     -- step executed
    Actor_AD_User_ID     INTEGER NOT NULL,     -- who performed the action
    ActionTaken          VARCHAR(20) NOT NULL, -- REQUEST / APPROVE / REJECT / AUTO
    OldStatus            VARCHAR(2) NOT NULL,
    NewStatus            VARCHAR(2) NOT NULL,
    OldAction            VARCHAR(2),
    NewAction            VARCHAR(2),
    Comment              TEXT
);