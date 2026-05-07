CREATE VIEW patient_fact AS
SELECT 
    name,
    age,
    gender,
    blood_type,
    medical_condition,
    hospital,
    doctor,
    insurance_provider,
    admission_type,
    medication,
    test_results,

    -- clean dates
    STR_TO_DATE(date_of_admission, '%Y-%m-%d') AS admission_date,
    STR_TO_DATE(discharge_date, '%Y-%m-%d') AS discharge_date,

    -- derived: length of stay (NOW valid)
    DATEDIFF(
        STR_TO_DATE(discharge_date, '%Y-%m-%d'),
        STR_TO_DATE(date_of_admission, '%Y-%m-%d')
    ) AS length_of_stay,

    -- clean billing
    CASE 
        WHEN billing_amount < 0 THEN NULL
        ELSE billing_amount
    END AS billing_amount,

    -- age group
    CASE 
        WHEN age <= 18 THEN 'Child'
        WHEN age <= 40 THEN 'Adult'
        WHEN age <= 60 THEN 'Mid-age'
        ELSE 'Senior'
    END AS age_group

FROM patient_data;

CREATE VIEW patient_kpi_view AS
SELECT 
    COUNT(*) AS total_patients,
    SUM(billing_amount) AS total_revenue,
    AVG(billing_amount) AS avg_cost,
    AVG(length_of_stay) AS avg_stay
FROM patient_fact;

alter VIEW revenue_by_condition AS
SELECT 
    medical_condition,
    COUNT(*) AS total_patients,
    SUM(billing_amount) AS total_revenue,
    Avg(length_of_stay) As avg_stay_per_condition
FROM patient_fact
GROUP BY medical_condition;

CREATE VIEW Test_Results_kpi_view AS
Select test_results , count(*) as total_patients from patient_fact
GROUP BY test_results;

CREATE VIEW patients_views AS
Select age_group , count(*) as patients_per_age from patient_fact
GROUP BY age_group;

select gender , count(*) as gender_distribution from patient_fact group by gender;

CREATE OR REPLACE VIEW blood_type_distribution AS
SELECT 
    blood_type,
    COUNT(*) AS patient_count
FROM patient_data
GROUP BY blood_type;


select doctor,name from patient_fact where doctor like '%michael johnson%'; 


select * from blood_type_distribution;
select * from Test_Results_kpi_view;
use healthcare_db;
select * from patient_fact;
select hospital,avg(length_of_stay) as avg_stay from patient_fact group by hospital order by avg_stay desc;
select medical_condition ,count(*) as medication_count from patient_data group by medical_condition order by medication_count desc;
