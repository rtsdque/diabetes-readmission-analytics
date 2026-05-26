-- Diabetes 130-US Hospitals Readmission Project
-- Schema Design: Phase 1

DROP TABLE IF EXISTS patient_encounters;
DROP TABLE IF EXISTS readmission_labels;

CREATE TABLE readmission_labels (
    label               VARCHAR(5) PRIMARY KEY,
    is_readmitted_early INTEGER NOT NULL
);

INSERT INTO readmission_labels (label, is_readmitted_early) VALUES
    ('<30', 1),
    ('>30', 0),
    ('NO',  0);

CREATE TABLE patient_encounters (
    encounter_id                INTEGER PRIMARY KEY,
    patient_nbr                 INTEGER NOT NULL,
    race                        VARCHAR(50),
    gender                      VARCHAR(20),
    age                         VARCHAR(10),
    weight                      VARCHAR(20),
    admission_type_id           INTEGER,
    discharge_disposition_id    INTEGER,
    admission_source_id         INTEGER,
    time_in_hospital            INTEGER,
    payer_code                  VARCHAR(10),
    medical_specialty           VARCHAR(100),
    num_lab_procedures          INTEGER,
    num_procedures              INTEGER,
    num_medications             INTEGER,
    number_outpatient           INTEGER,
    number_emergency            INTEGER,
    number_inpatient            INTEGER,
    diag_1                      VARCHAR(20),
    diag_2                      VARCHAR(20),
    diag_3                      VARCHAR(20),
    number_diagnoses            INTEGER,
    max_glu_serum               VARCHAR(10),
    A1Cresult                   VARCHAR(10),
    metformin                   VARCHAR(10),
    repaglinide                 VARCHAR(10),
    nateglinide                 VARCHAR(10),
    chlorpropamide              VARCHAR(10),
    glimepiride                 VARCHAR(10),
    acetohexamide               VARCHAR(10),
    glipizide                   VARCHAR(10),
    glyburide                   VARCHAR(10),
    tolbutamide                 VARCHAR(10),
    pioglitazone                VARCHAR(10),
    rosiglitazone               VARCHAR(10),
    acarbose                    VARCHAR(10),
    miglitol                    VARCHAR(10),
    troglitazone                VARCHAR(10),
    tolazamide                  VARCHAR(10),
    examide                     VARCHAR(10),
    citoglipton                 VARCHAR(10),
    insulin                     VARCHAR(10),
    glyburide_metformin         VARCHAR(10),
    glipizide_metformin         VARCHAR(10),
    glimepiride_pioglitazone    VARCHAR(10),
    metformin_rosiglitazone     VARCHAR(10),
    metformin_pioglitazone      VARCHAR(10),
    change                      VARCHAR(10),
    diabetesMed                 VARCHAR(5),
    readmitted                  VARCHAR(5),
    FOREIGN KEY (readmitted) REFERENCES readmission_labels(label)
);