select * from cancer;
select count(*) from cancer;
-- number of patient per year 
select  year,count(patient_id) as patient_per_year from cancer group by year order by year;
-- number of male and female  patiet
select count(patient_id),gender from cancer group by gender;
-- number of patients from each state 
select count(patient_id) as total_cases,state from cancer group by state order by total_cases desc;
-- total number of dseah due to cancer per year
select year, count(patient_id) as total_death from cancer where outcome='Deceased' group by outcome,year order by total_death desc ;
--type of cancer prsent in male body most
SELECT CANCER_TYPE AS cancer_type,COUNT(*) AS male_cases FROM cancer WHERE GENDER  = 'Male' GROUP BY CANCER_TYPE ORDER BY male_cases DESC;
--type of cancer prsent in female body most
SELECT CANCER_TYPE AS cancer_type,COUNT(*) AS female_cases FROM cancer WHERE GENDER  = 'Female' GROUP BY CANCER_TYPE ORDER BY female_cases DESC;
-- number of male death due to which cancer type
SELECT CANCER_TYPE AS cancer_type,COUNT(*) AS male_death FROM cancer WHERE GENDER  = 'Male' and OUTCOME='Deceased'  GROUP BY CANCER_TYPE ORDER BY male_death desc;
--type of cancer prsent in female body most
SELECT CANCER_TYPE AS cancer_type,COUNT(*) AS Female_death FROM cancer WHERE GENDER  = 'Female' and OUTCOME='Deceased'  GROUP BY CANCER_TYPE ORDER BY female_death desc;
-- number of cancer presentr in different age groups 
select age_group,count(patient_id) as age_range from cancer group by age_group order by age_range desc;
-- total stages presernt in several age group 
SELECT AGE_GROUP,
       SUM(CASE WHEN DIAGNOSIS_STAGE = 'Stage I'   THEN 1 ELSE 0 END) AS stage_1,
       SUM(CASE WHEN DIAGNOSIS_STAGE = 'Stage II'  THEN 1 ELSE 0 END) AS stage_2,
       SUM(CASE WHEN DIAGNOSIS_STAGE = 'Stage III' THEN 1 ELSE 0 END) AS stage_3,
       SUM(CASE WHEN DIAGNOSIS_STAGE = 'Stage IV'  THEN 1 ELSE 0 END) AS stage_4
FROM cancer
GROUP BY AGE_GROUP
ORDER BY AGE_GROUP;
--most treatment uses --
select treatment_type as treatment, count(patient_id) from cancer group by treatment order by treatment desc;
--most treatment uses in male  --
select treatment_type as treatment, count(patient_id) from cancer where gender='Male' group by treatment order by treatment desc;
--most treatment uses in Female  --
select treatment_type as treatment, count(patient_id) from cancer where gender='Female' group by treatment order by treatment desc;
-- most death in states--
select state, count(outcome) as total_death from cancer where outcome='Deceased' group by state order by total_death desc;
--states where total patients are more than 500--
select state, count(*) as total_patients from cancer GROUP BY STATE HAVING COUNT(*) > 500 ORDER BY total_patients DESC;
--mortality rate % for each cancer type--
Select CANCER_TYPE,
    COUNT(*) AS total_patients,
    SUM(CASE WHEN OUTCOME = 'Deceased' THEN 1 ELSE 0 END) AS deceased_patients,
    ROUND(
        SUM(CASE WHEN OUTCOME = 'Deceased' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS mortality_rate_pct
FROM cancer
GROUP BY CANCER_TYPE
ORDER BY mortality_rate_pct DESC;
--mortality rate % for each screening--
Select screening,
    COUNT(*) AS total_patients,
    SUM(CASE WHEN OUTCOME = 'Deceased' THEN 1 ELSE 0 END) AS deceased_patients,
    ROUND(
        SUM(CASE WHEN OUTCOME = 'Deceased' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS mortality_rate_pct
FROM cancer
GROUP BY screening
ORDER BY mortality_rate_pct DESC;
--mortality rate % for tabboacco use --
Select tabacco_use,
    COUNT(*) AS total_patients,
    SUM(CASE WHEN OUTCOME = 'Deceased' THEN 1 ELSE 0 END) AS deceased_patients,
    ROUND(
        SUM(CASE WHEN OUTCOME = 'Deceased' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS mortality_rate_pct
FROM cancer
GROUP BY tabacco_use
ORDER BY mortality_rate_pct DESC;
--CANCER-TYPE has the highest Stage IV %--
select cancer_type, count(*) as total_patients ,
	SUM(CASE WHEN DIAGNOSIS_STAGE = 'Stage IV' THEN 1 ELSE 0 END) AS stage_iv_patients,
    ROUND(
        SUM(CASE WHEN DIAGNOSIS_STAGE = 'Stage IV' THEN 1 ELSE 0 END) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS stage_iv_pct
	FROM CANCER GROUP BY CANCER_TYPE 
	ORDER BY STAGE_IV_PATIENTS;
--Survival Rate by STATE--
select state, count (*) as total_patients,
	sum(case when OUTCOME='Alive' then 1 else 0 end) as alive_patient,
	round(
	sum(case when  OUTCOME='Alive' then 1 else 0 end)*100.0/nullif(count(*),0),2
	) as survival_rate
	from cancer group by state order by survival_rate;
--for each STATE, count of Urban vs Rural patients--
select state,
	SUM(CASE WHEN area_type='Urban' then 1 else 0 end) as urban_patients,
	SUM (CASE WHEN  area_type='Rural' then 1 else 0 end) as rural_patients,
	count(*) as total_patients
	from cancer group by state order by state;
--RISK_LEVEL using CASE: If Stage IV = 'High', Stage III = 'Medium', else 'Low'--
WITH risk_classified as ( 
	select 
	CASE 
		WHEN DIAGNOSIS_STAGE = 'Stage IV' THEN 'High'
        WHEN DIAGNOSIS_STAGE = 'Stage III' THEN 'Medium'
        ELSE 'Low'
		END AS RISK_LEVEL
		FROM cancer 
)
SELECT
    RISK_LEVEL,
    COUNT(*) AS patient_count
FROM risk_classified
GROUP BY RISK_LEVEL
ORDER BY
    CASE RISK_LEVEL
        WHEN 'High' THEN 1
        WHEN 'Medium' THEN 2
        ELSE 3
    END;
