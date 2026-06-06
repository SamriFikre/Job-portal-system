-- JOB PORTAL - SAMPLE DATA USING PROCEDURES
-- Undergraduate Assignment
-- Creation Date: 2025-05-12

/*
This script populates the job portal database with sample data.
It uses the application's own procedures to insert data, ensuring 
that all validation logic is respected and the procedures work as expected.
*/

-- First, clear existing data if present (optional, comment out if you want to keep existing data)
DELETE FROM applications;
DELETE FROM job_seeker_skills;
DELETE FROM job_posting_skills;
DELETE FROM notifications;
DELETE FROM job_postings;
DELETE FROM job_seekers;
DELETE FROM companies;
DELETE FROM skills;
DELETE FROM industries;

COMMIT;

-- 1. Inserting industries directly (no procedure for this)
INSERT INTO industries (industry_name) VALUES ('Technology');
INSERT INTO industries (industry_name) VALUES ('Healthcare');
INSERT INTO industries (industry_name) VALUES ('Finance');
INSERT INTO industries (industry_name) VALUES ('Education');
INSERT INTO industries (industry_name) VALUES ('Manufacturing');

-- 2. Register Companies (using register_company procedure)
BEGIN
    -- TechCorp Inc. (Technology)
    register_company(
        p_company_name => 'TechCorp Inc.',
        p_industry_name => 'Technology',
        p_location => 'San Francisco, CA',
        p_description => 'Leading technology company specializing in software development and cloud solutions.',
        p_website => 'https://techcorp.example.com',
        p_contact_email => 'hr@techcorp.example.com',
        p_contact_phone => '415-555-1234',
        p_username => 'techcorp',
        p_password => 'Tech@2025'
    );
    
    -- HealthPlus (Healthcare)
    register_company(
        p_company_name => 'HealthPlus',
        p_industry_name => 'Healthcare',
        p_location => 'Boston, MA',
        p_description => 'Healthcare provider focused on patient care and medical innovation.',
        p_website => 'https://healthplus.example.com',
        p_contact_email => 'careers@healthplus.example.com',
        p_contact_phone => '617-555-5678',
        p_username => 'healthplus',
        p_password => 'Health@2025'
    );
    
    -- FinTech Solutions (Finance)
    register_company(
        p_company_name => 'FinTech Solutions',
        p_industry_name => 'Finance',
        p_location => 'New York, NY',
        p_description => 'Financial technology company providing innovative solutions for banking and investment.',
        p_website => 'https://fintechsolutions.example.com',
        p_contact_email => 'jobs@fintechsolutions.example.com',
        p_contact_phone => '212-555-9012',
        p_username => 'fintech',
        p_password => 'Finance@2025'
    );
    
    -- EduLearn (Education)
    register_company(
        p_company_name => 'EduLearn',
        p_industry_name => 'Education',
        p_location => 'Chicago, IL',
        p_description => 'Educational technology company focused on online learning platforms.',
        p_website => 'https://edulearn.example.com',
        p_contact_email => 'careers@edulearn.example.com',
        p_contact_phone => '312-555-3456',
        p_username => 'edulearn',
        p_password => 'Edu@2025'
    );
    
    -- ManufacturePro (Manufacturing)
    register_company(
        p_company_name => 'ManufacturePro',
        p_industry_name => 'Manufacturing',
        p_location => 'Detroit, MI',
        p_description => 'Manufacturing company specializing in automotive components and precision engineering.',
        p_website => 'https://manufacturepro.example.com',
        p_contact_email => 'hr@manufacturepro.example.com',
        p_contact_phone => '313-555-7890',
        p_username => 'manufpro',
        p_password => 'Manuf@2025'
    );
END;
/

-- 3. Add skills directly to the skills table (no procedure for this)
INSERT INTO skills (skill_name) VALUES ('Java');
INSERT INTO skills (skill_name) VALUES ('Python');
INSERT INTO skills (skill_name) VALUES ('JavaScript');
INSERT INTO skills (skill_name) VALUES ('SQL');
INSERT INTO skills (skill_name) VALUES ('Machine Learning');
INSERT INTO skills (skill_name) VALUES ('Patient Care');
INSERT INTO skills (skill_name) VALUES ('Medical Records');
INSERT INTO skills (skill_name) VALUES ('Financial Analysis');
INSERT INTO skills (skill_name) VALUES ('Risk Management');
INSERT INTO skills (skill_name) VALUES ('Teaching');
INSERT INTO skills (skill_name) VALUES ('Curriculum Development');
INSERT INTO skills (skill_name) VALUES ('Quality Control');
INSERT INTO skills (skill_name) VALUES ('CAD Design');
INSERT INTO skills (skill_name) VALUES ('Supply Chain Management');
INSERT INTO skills (skill_name) VALUES ('Project Management');

-- 4. Register Job Seekers (using register_job_seeker procedure)
BEGIN
    -- John Smith (Software Developer)
    register_job_seeker(
        p_first_name => 'John',
        p_last_name => 'Smith',
        p_email => 'john.smith@example.com',
        p_phone => '415-555-1111',
        p_location => 'San Francisco, CA',
        p_resume_text => 'Experienced software developer with 5+ years in full-stack development.',
        p_experience_years => 5,
        p_education => 'Bachelor of Science in Computer Science',
        p_desired_salary => 110000,
        p_preferred_location => 'San Francisco, CA',
        p_username => 'johnsmith',
        p_password => 'John@2025',
        p_skills => SYS.ODCIVARCHAR2LIST('Java', 'Python', 'JavaScript', 'SQL'),
        p_proficiency => SYS.ODCINUMBERLIST(5, 4, 5, 4),
        p_experience => SYS.ODCINUMBERLIST(5, 3, 4, 4)
    );
    
    -- Emily Johnson (Nurse)
    register_job_seeker(
        p_first_name => 'Emily',
        p_last_name => 'Johnson',
        p_email => 'emily.johnson@example.com',
        p_phone => '617-555-2222',
        p_location => 'Boston, MA',
        p_resume_text => 'Registered nurse with experience in patient care and medical record management.',
        p_experience_years => 4,
        p_education => 'Bachelor of Science in Nursing',
        p_desired_salary => 85000,
        p_preferred_location => 'Boston, MA',
        p_username => 'emilyjohnson',
        p_password => 'Emily@2025',
        p_skills => SYS.ODCIVARCHAR2LIST('Patient Care', 'Medical Records'),
        p_proficiency => SYS.ODCINUMBERLIST(5, 4),
        p_experience => SYS.ODCINUMBERLIST(4, 3)
    );
    
    -- Michael Williams (Financial Analyst)
    register_job_seeker(
        p_first_name => 'Michael',
        p_last_name => 'Williams',
        p_email => 'michael.williams@example.com',
        p_phone => '212-555-3333',
        p_location => 'New York, NY',
        p_resume_text => 'Financial analyst with expertise in risk management and investment analysis.',
        p_experience_years => 7,
        p_education => 'Master of Business Administration',
        p_desired_salary => 120000,
        p_preferred_location => 'New York, NY',
        p_username => 'michaelwilliams',
        p_password => 'Michael@2025',
        p_skills => SYS.ODCIVARCHAR2LIST('Financial Analysis', 'Risk Management', 'SQL'),
        p_proficiency => SYS.ODCINUMBERLIST(5, 5, 3),
        p_experience => SYS.ODCINUMBERLIST(7, 5, 2)
    );
    
    -- Sarah Davis (Teacher)
    register_job_seeker(
        p_first_name => 'Sarah',
        p_last_name => 'Davis',
        p_email => 'sarah.davis@example.com',
        p_phone => '312-555-4444',
        p_location => 'Chicago, IL',
        p_resume_text => 'Experienced educator with a passion for curriculum development and online teaching.',
        p_experience_years => 6,
        p_education => 'Master of Education',
        p_desired_salary => 75000,
        p_preferred_location => 'Chicago, IL',
        p_username => 'sarahdavis',
        p_password => 'Sarah@2025',
        p_skills => SYS.ODCIVARCHAR2LIST('Teaching', 'Curriculum Development'),
        p_proficiency => SYS.ODCINUMBERLIST(5, 4),
        p_experience => SYS.ODCINUMBERLIST(6, 4)
    );
    
    -- Robert Brown (Manufacturing Engineer)
    register_job_seeker(
        p_first_name => 'Robert',
        p_last_name => 'Brown',
        p_email => 'robert.brown@example.com',
        p_phone => '313-555-5555',
        p_location => 'Detroit, MI',
        p_resume_text => 'Manufacturing engineer with experience in quality control and process improvement.',
        p_experience_years => 8,
        p_education => 'Bachelor of Engineering',
        p_desired_salary => 95000,
        p_preferred_location => 'Detroit, MI',
        p_username => 'robertbrown',
        p_password => 'Robert@2025',
        p_skills => SYS.ODCIVARCHAR2LIST('Quality Control', 'CAD Design', 'Project Management'),
        p_proficiency => SYS.ODCINUMBERLIST(5, 4, 3),
        p_experience => SYS.ODCINUMBERLIST(8, 5, 3)
    );
END;
/

-- 5. Get company IDs for posting jobs
DECLARE
    v_techcorp_id NUMBER;
    v_healthplus_id NUMBER;
    v_fintech_id NUMBER;
    v_edulearn_id NUMBER;
    v_manufpro_id NUMBER;
BEGIN
    -- Get company IDs
    SELECT company_id INTO v_techcorp_id FROM companies WHERE company_name = 'TechCorp Inc.';
    SELECT company_id INTO v_healthplus_id FROM companies WHERE company_name = 'HealthPlus';
    SELECT company_id INTO v_fintech_id FROM companies WHERE company_name = 'FinTech Solutions';
    SELECT company_id INTO v_edulearn_id FROM companies WHERE company_name = 'EduLearn';
    SELECT company_id INTO v_manufpro_id FROM companies WHERE company_name = 'ManufacturePro';

    -- 6. Post Job Vacancies (using post_job_vacancy procedure)
    
    -- Tech Jobs
    post_job_vacancy(
        p_company_id => v_techcorp_id,
        p_title => 'Senior Software Engineer',
        p_description => 'TechCorp is seeking a Senior Software Engineer to lead the development of our cloud-based software solutions.',
        p_location => 'San Francisco, CA',
        p_salary_min => 120000,
        p_salary_max => 150000,
        p_experience_required => 5,
        p_education_required => 'Bachelor of Science in Computer Science or related field',
        p_deadline_date => TO_DATE('2025-06-15', 'YYYY-MM-DD'),
        p_job_type => 'FULL_TIME',
        p_skills => SYS.ODCIVARCHAR2LIST('Java', 'Python', 'SQL'),
        p_importance_levels => SYS.ODCINUMBERLIST(5, 4, 3)
    );
    
    post_job_vacancy(
        p_company_id => v_techcorp_id,
        p_title => 'Machine Learning Engineer',
        p_description => 'We are looking for a Machine Learning Engineer to help develop AI-driven solutions for our clients.',
        p_location => 'San Francisco, CA',
        p_salary_min => 130000,
        p_salary_max => 160000,
        p_experience_required => 3,
        p_education_required => 'Master''s Degree in Computer Science, AI, or related field',
        p_deadline_date => TO_DATE('2025-06-20', 'YYYY-MM-DD'),
        p_job_type => 'FULL_TIME',
        p_skills => SYS.ODCIVARCHAR2LIST('Python', 'Machine Learning'),
        p_importance_levels => SYS.ODCINUMBERLIST(5, 5)
    );
    
    -- Healthcare Jobs
    post_job_vacancy(
        p_company_id => v_healthplus_id,
        p_title => 'Registered Nurse',
        p_description => 'HealthPlus is seeking a Registered Nurse to join our patient care team in our Boston facility.',
        p_location => 'Boston, MA',
        p_salary_min => 75000,
        p_salary_max => 95000,
        p_experience_required => 2,
        p_education_required => 'Bachelor of Science in Nursing',
        p_deadline_date => TO_DATE('2025-06-10', 'YYYY-MM-DD'),
        p_job_type => 'FULL_TIME',
        p_skills => SYS.ODCIVARCHAR2LIST('Patient Care', 'Medical Records'),
        p_importance_levels => SYS.ODCINUMBERLIST(5, 4)
    );
    
    -- Finance Jobs
    post_job_vacancy(
        p_company_id => v_fintech_id,
        p_title => 'Financial Analyst',
        p_description => 'FinTech Solutions is looking for a Financial Analyst to join our team in New York.',
        p_location => 'New York, NY',
        p_salary_min => 90000,
        p_salary_max => 110000,
        p_experience_required => 3,
        p_education_required => 'Bachelor''s Degree in Finance or related field',
        p_deadline_date => TO_DATE('2025-06-30', 'YYYY-MM-DD'),
        p_job_type => 'FULL_TIME',
        p_skills => SYS.ODCIVARCHAR2LIST('Financial Analysis', 'Risk Management'),
        p_importance_levels => SYS.ODCINUMBERLIST(5, 4)
    );
    
    -- Education Jobs
    post_job_vacancy(
        p_company_id => v_edulearn_id,
        p_title => 'Online Course Developer',
        p_description => 'EduLearn is seeking an Online Course Developer to create engaging educational content.',
        p_location => 'Chicago, IL',
        p_salary_min => 65000,
        p_salary_max => 80000,
        p_experience_required => 2,
        p_education_required => 'Bachelor''s Degree in Education or related field',
        p_deadline_date => TO_DATE('2025-07-15', 'YYYY-MM-DD'),
        p_job_type => 'FULL_TIME',
        p_skills => SYS.ODCIVARCHAR2LIST('Teaching', 'Curriculum Development'),
        p_importance_levels => SYS.ODCINUMBERLIST(4, 5)
    );
    
    -- Manufacturing Jobs
    post_job_vacancy(
        p_company_id => v_manufpro_id,
        p_title => 'Quality Control Engineer',
        p_description => 'ManufacturePro is looking for a Quality Control Engineer to ensure product quality and compliance.',
        p_location => 'Detroit, MI',
        p_salary_min => 80000,
        p_salary_max => 100000,
        p_experience_required => 4,
        p_education_required => 'Bachelor''s Degree in Engineering or related field',
        p_deadline_date => TO_DATE('2025-07-01', 'YYYY-MM-DD'),
        p_job_type => 'FULL_TIME',
        p_skills => SYS.ODCIVARCHAR2LIST('Quality Control', 'Project Management'),
        p_importance_levels => SYS.ODCINUMBERLIST(5, 3)
    );
END;
/

-- 7. Apply for Jobs (using apply_for_position procedure)
DECLARE
    v_js1_id NUMBER;
    v_js2_id NUMBER;
    v_js3_id NUMBER;
    v_job1_id NUMBER;
    v_job2_id NUMBER;
    v_job3_id NUMBER;
BEGIN
    -- Get job seeker IDs
    SELECT job_seeker_id INTO v_js1_id FROM job_seekers WHERE email = 'john.smith@example.com';
    SELECT job_seeker_id INTO v_js2_id FROM job_seekers WHERE email = 'emily.johnson@example.com';
    SELECT job_seeker_id INTO v_js3_id FROM job_seekers WHERE email = 'michael.williams@example.com';
    
    -- Get job posting IDs
    SELECT job_posting_id INTO v_job1_id FROM job_postings WHERE title = 'Senior Software Engineer';
    SELECT job_posting_id INTO v_job2_id FROM job_postings WHERE title = 'Registered Nurse';
    SELECT job_posting_id INTO v_job3_id FROM job_postings WHERE title = 'Financial Analyst';
    
    -- Apply for positions
    apply_for_position(
        p_job_seeker_id => v_js1_id,
        p_job_posting_id => v_job1_id,
        p_cover_letter => 'I am excited to apply for the Senior Software Engineer position at TechCorp Inc. 
        With my experience in Java, Python, and web technologies, I believe I am a perfect fit for this role.'
    );
    
    apply_for_position(
        p_job_seeker_id => v_js2_id,
        p_job_posting_id => v_job2_id,
        p_cover_letter => 'I am applying for the Registered Nurse position at HealthPlus. 
        With my experience in patient care and medical data management, I am confident that I can contribute significantly to your team.'
    );
    
    apply_for_position(
        p_job_seeker_id => v_js3_id,
        p_job_posting_id => v_job3_id,
        p_cover_letter => 'I am interested in the Financial Analyst position at FinTech Solutions. 
        My experience in financial analysis, data modeling, and forecasting makes me a strong candidate for this role.'
    );
END;
/

-- 8. Add test queries to check if everything was inserted correctly
-- These SELECT statements help verify that the sample data was inserted correctly

-- Check registered companies
SELECT company_id, company_name, location, industry_id 
FROM companies 
ORDER BY company_id;

-- Check registered job seekers
SELECT job_seeker_id, first_name, last_name, email, education, experience_years
FROM job_seekers
ORDER BY job_seeker_id;

-- Check job postings
SELECT jp.job_posting_id, jp.title, c.company_name, jp.location, jp.salary_min, jp.salary_max
FROM job_postings jp
JOIN companies c ON jp.company_id = c.company_id
ORDER BY jp.job_posting_id;

-- Check applications
SELECT a.application_id, js.first_name || ' ' || js.last_name as job_seeker_name, 
       jp.title as job_title, a.application_date, a.status, a.match_percentage
FROM applications a
JOIN job_seekers js ON a.job_seeker_id = js.job_seeker_id
JOIN job_postings jp ON a.job_posting_id = jp.job_posting_id
ORDER BY a.application_id;

-- Check notifications
SELECT n.notification_id, js.first_name || ' ' || js.last_name as job_seeker_name, 
       jp.title as job_title, n.notification_type, n.creation_date, n.is_read
FROM notifications n
JOIN job_seekers js ON n.job_seeker_id = js.job_seeker_id
JOIN job_postings jp ON n.job_posting_id = jp.job_posting_id
ORDER BY n.notification_id;
