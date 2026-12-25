CREATE TABLE india_cancer_patients (
    Patient_id VARCHAR(50) PRIMARY KEY,
    Year INT NOT NULL,
    State VARCHAR(20),
    Cancer_Type VARCHAR(100),
    Gender VARCHAR(100) NOT NULL,
    Age_group VARCHAR(20),
    Area_type VARCHAR(50),
    Tabacco_use VARCHAR(100),
    Diagnosis_stage INT,
    Screening VARCHAR(50),
    Treatment_type VARCHAR(150),
    Outcome Varchar(30)
);
