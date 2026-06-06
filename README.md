#          Job Portal Database System
                                             

## Project Overview
This project implements a comprehensive Job Portal Database System using Oracle SQL. The system enables companies to post job vacancies and manage applications, while job seekers can create profiles, search for jobs, and submit applications. The system includes automated job matching, notifications, and reporting features.

## System Requirements
- Oracle Database 19c or higher
- SQL*Plus or any Oracle SQL client
- Minimum 500MB disk space
- Basic understanding of PL/SQL

## Installation

1. **Database Setup**:
   ```sql
   -- Connect as SYSDBA
   CONNECT / AS SYSDBA;
   
   -- Create a new user for the job portal
   CREATE USER job_portal IDENTIFIED BY your_password;
   
   -- Grant necessary privileges
   GRANT CREATE SESSION, CREATE TABLE, CREATE PROCEDURE, CREATE TRIGGER,
         CREATE VIEW, CREATE SEQUENCE TO job_portal;
   GRANT UNLIMITED TABLESPACE TO job_portal;
   ```

2. **Import Database**:
   ```bash
   # Using SQL*Plus
   sqlplus job_portal/your_password
   
   # Run the schema creation script
   job portal system.sql
   
   # (Optional) Load sample data
   sample_data_generation.sql
   ```

## Design Decisions

### Database Schema
The database schema consists of the following main tables:
- **Industries**: Stores industry categories for companies
- **Companies**: Stores company information and login credentials
- **Skills**: Contains all available skills in the system
- **Job Seekers**: Stores job seeker information and login credentials
- **Job Postings**: Contains job vacancy information
- **Applications**: Tracks applications submitted by job seekers
- **Job Seeker Skills**: Many-to-many relationship between job seekers and skills
- **Job Posting Skills**: Many-to-many relationship between job postings and skills
- **Report Views**: Stores materialized views for faster report generation
- **Notifications**: Stores notifications for job seekers about matching jobs

### Performance Optimization

#### Database Indexes
The schema includes strategic indexes for optimal performance:

- **Companies Table**: Indexes on industry_id and location
- **Job Seekers Table**: Indexes on location, experience_years, and preferred_location
- **Job Postings Table**: Indexes on company_id, location, status, deadline_date, experience_required, and salary range
- **Applications Table**: Indexes on job_posting_id, job_seeker_id, status, application_date, and match_percentage
- **Skills Relations**: Indexes on skill_id in both job seeker and job posting skills tables
- **Notifications Table**: Indexes on job_seeker_id, read status, and creation_date

These indexes dramatically improve query performance for common operations like search, matching, and reporting.

#### Database Views
The system includes pre-built views for simplifying common queries:

- **vw_active_job_postings**: Combines job and company details for all active listings
- **vw_job_seeker_profiles**: Consolidates job seeker information with their skills
- **vw_job_applications**: Provides comprehensive application details with related job and seeker info
- **vw_job_posting_skills**: Lists job postings with their required skills
- **vw_industry_job_stats**: Offers statistical analysis of jobs by industry
- **vw_top_skills_in_demand**: Ranks skills by demand across job postings

### Key Features Implementation

1. **Company Registration**
   - Implemented using the `register_company` procedure
   - Handles the creation of new industries if they don't exist
   - Validates username uniqueness

2. **Job Application**
   - Implemented using the `apply_for_position` procedure
   - Includes deadline validation to prevent late applications
   - Calculates match percentage between candidate and job

3. **Match Percentage Calculation**
   - Uses the `calculate_match_percentage` function
   - Considers skills (40%), experience (20%), education (15%), location (15%), and salary (10%)
   - Returns a percentage score between 0-100

4. **Job Vacancy Management**
   - Posting: `post_job_vacancy` procedure
   - Updating: `update_job_vacancy` procedure
   - Status management through triggers when deadlines pass

5. **Job Recommendations**
   - Implemented with the `recommend_jobs` function
   - Suggests jobs based on match percentage
   - Excludes jobs the seeker has already applied for

6. **Application Statistics**
   - Generated using the `get_company_application_stats` function
   - Provides insights into application counts, statuses, and match percentages

7. **Industry Position Reports**
   - Implemented using the `refresh_industry_positions_view` procedure
   - Creates materialized views for faster retrieval of industry-specific job data

8. **Dynamic Reporting**
   - Implemented with the `generate_dynamic_report` function
   - Supports various report types (top companies, locations, salary analysis, skills gap)

### Advanced Features

1. **Enhanced Job Matching Algorithm**
   - Considers multiple factors with weighted importance:
     - Skills (40% of total match score)
     - Experience (20% of total match score)
     - Education (15% of total match score)
     - Location preferences (15% of total match score)
     - Salary expectations (10% of total match score)
   - Implemented in the `calculate_match_percentage` function

2. **Oracle Native Materialized View for Pre-computed Job Matches**
   - Uses Oracle's native `CREATE MATERIALIZED VIEW` syntax for better performance
   - Materialized view `mv_job_matches` stores pre-computed job matches for faster retrieval
   - `refresh_job_matches_mv` procedure allows on-demand refreshing of the view
   - `get_top_job_matches` function efficiently retrieves matches from the materialized view
   - Includes indexes for optimized query performance

3. **Notification System**
   - Automatically alerts job seekers when matching jobs are posted
   - Components include:
     - `notifications` table to store user notifications
     - `create_job_match_notifications` procedure triggered on new job postings
     - `new_job_posting_trigger` to automate notification creation
     - `get_job_seeker_notifications` and `mark_notification_as_read` for notification management
     - `count_unread_notifications` to track unread notifications

4. **Triggers for Business Rules**
   - `prevent_late_applications`: Prevents applying after job deadline
   - `update_job_status_on_deadline`: Updates job status when deadline passes
   - `new_job_posting_trigger`: Creates notifications for matching job seekers

## Using the System

### Basic Operations

1. **Register a Company**:
   ```sql
   BEGIN
     register_company(
       p_company_name => 'Tech Corp',
       p_industry_name => 'Information Technology',
       p_location => 'New York',
       p_description => 'Leading tech company',
       p_website => 'www.techcorp.com',
       p_contact_email => 'hr@techcorp.com',
       p_contact_phone => '1234567890',
       p_username => 'techcorp_hr',
       p_password => 'secure_password'
     );
   END;
   /
   ```

2. **Register a Job Seeker**:
   ```sql
   DECLARE
     v_skills SYS.ODCIVARCHAR2LIST;
     v_proficiency SYS.ODCINUMBERLIST;
     v_experience SYS.ODCINUMBERLIST;
   BEGIN
     v_skills := SYS.ODCIVARCHAR2LIST('Java', 'SQL', 'Python');
     v_proficiency := SYS.ODCINUMBERLIST(5, 4, 3);
     v_experience := SYS.ODCINUMBERLIST(3, 4, 2);
     
     register_job_seeker(
       p_first_name => 'John',
       p_last_name => 'Doe',
       p_email => 'john.doe@email.com',
       p_phone => '9876543210',
       p_location => 'Boston',
       p_experience_years => 5,
       p_education => 'Bachelor Degree',
       p_desired_salary => 75000,
       p_username => 'john_doe',
       p_password => 'secure_password',
       p_skills => v_skills,
       p_proficiency => v_proficiency,
       p_experience => v_experience
     );
   END;
   /
   ```

3. **Post a Job**:
   ```sql
   DECLARE
     v_skills SYS.ODCIVARCHAR2LIST;
     v_importance SYS.ODCINUMBERLIST;
   BEGIN
     v_skills := SYS.ODCIVARCHAR2LIST('Java', 'SQL');
     v_importance := SYS.ODCINUMBERLIST(5, 4);
     
     post_job_vacancy(
       p_company_id => 1,
       p_title => 'Senior Developer',
       p_description => 'Looking for an experienced developer',
       p_location => 'New York',
       p_salary_min => 80000,
       p_salary_max => 120000,
       p_experience_required => 5,
       p_education_required => 'Bachelor Degree',
       p_deadline_date => SYSDATE + 30,
       p_job_type => 'FULL_TIME',
       p_skills => v_skills,
       p_importance_levels => v_importance
     );
   END;
   /
   ```

### Advanced Operations

1. **Apply for a Job**:
   ```sql
   BEGIN
     apply_for_position(
       p_job_seeker_id => 1,
       p_job_posting_id => 1,
       p_cover_letter => 'I am excited to apply for this position...'
     );
   END;
   /
   ```

2. **Get Job Recommendations**:
   ```sql
   DECLARE
     v_cursor SYS_REFCURSOR;
     v_id NUMBER;
     v_title VARCHAR2(100);
     v_company VARCHAR2(100);
     v_match NUMBER;
   BEGIN
     -- Get top 5 job recommendations for job seeker ID 1
     v_cursor := recommend_jobs(1, 5);
     
     LOOP
       FETCH v_cursor INTO v_id, v_title, v_company, v_match;
       EXIT WHEN v_cursor%NOTFOUND;
       
       DBMS_OUTPUT.PUT_LINE(
         'Job: ' || v_title || 
         ' at ' || v_company || 
         ' (Match: ' || v_match || '%)'
       );
     END LOOP;
     
     CLOSE v_cursor;
   END;
   /
   ```

3. **View Application Statistics**:
   ```sql
   DECLARE
     v_cursor SYS_REFCURSOR;
     v_stats job_application_stats_type;
   BEGIN
     -- Get statistics for company ID 1
     v_cursor := get_company_application_stats(1);
     
     LOOP
       FETCH v_cursor INTO v_stats;
       EXIT WHEN v_cursor%NOTFOUND;
       
       DBMS_OUTPUT.PUT_LINE(
         'Job: ' || v_stats.job_title || 
         ' | Total: ' || v_stats.total_applications ||
         ' | Pending: ' || v_stats.pending_count ||
         ' | Accepted: ' || v_stats.accepted_count
       );
     END LOOP;
     
     CLOSE v_cursor;
   END;
   /
   ```

4. **Generate Reports**:
   ```sql
   -- Top skills in demand
   SELECT * FROM vw_top_skills_in_demand WHERE ROWNUM <= 10;
   
   -- Job postings by industry
   SELECT * FROM vw_industry_job_stats;
   
   -- Active job postings with details
   SELECT * FROM vw_active_job_postings;
   
   -- Job seeker profiles with skills
   SELECT * FROM vw_job_seeker_profiles;
   ```

5. **Search Jobs**:
   ```sql
   -- Search by location and skills
   SELECT jp.job_posting_id, jp.title, c.company_name,
          jp.location, jp.salary_min, jp.salary_max
   FROM job_postings jp
   JOIN companies c ON jp.company_id = c.company_id
   JOIN job_posting_skills jps ON jp.job_posting_id = jps.job_posting_id
   JOIN skills s ON jps.skill_id = s.skill_id
   WHERE jp.location = 'New York'
   AND s.skill_name IN ('Java', 'SQL')
   AND jp.status = 'ACTIVE'
   AND jp.deadline_date > SYSDATE;
   ```

## Database Maintenance

### Regular Maintenance Tasks

1. **Refresh Materialized Views**:
   ```sql
   -- Refresh job matches view
   EXEC refresh_job_matches_mv;
   
   -- Verify refresh status
   SELECT mview_name, last_refresh_date, staleness
   FROM user_mviews
   WHERE mview_name = 'MV_JOB_MATCHES';
   ```

2. **Clean Up Old Data**:
   ```sql
   -- Archive old job postings
   UPDATE job_postings
   SET status = 'ARCHIVED'
   WHERE deadline_date < SYSDATE - 30
   AND status = 'EXPIRED';
   
   -- Delete old notifications
   DELETE FROM notifications
   WHERE creation_date < SYSDATE - 90
   AND is_read = 1;
   ```

3. **Update Statistics**:
   ```sql
   -- Gather schema statistics
   BEGIN
     DBMS_STATS.GATHER_SCHEMA_STATS(
       ownname => 'JOB_PORTAL',
       estimate_percent => DBMS_STATS.AUTO_SAMPLE_SIZE,
       method_opt => 'FOR ALL COLUMNS SIZE AUTO',
       degree => 4,
       cascade => TRUE
     );
   END;
   /
   ```

### Monitoring

1. **Check System Health**:
   ```sql
   -- Check table sizes
   SELECT segment_name, bytes/1024/1024 MB
   FROM user_segments
   WHERE segment_type = 'TABLE'
   ORDER BY bytes DESC;
   
   -- Check index usage
   SELECT table_name, index_name, used
   FROM v$object_usage
   WHERE table_name IN ('JOB_POSTINGS', 'APPLICATIONS', 'JOB_SEEKERS');
   ```
            AND USERNAME = :APP_USER)
     OR (APEX_UTIL.GET_SESSION_STATE('USER_TYPE') = 'COMPANY' 
         AND JOB_SEEKER_ID IN (SELECT JOB_SEEKER_ID FROM APPLICATIONS
                              JOIN JOB_POSTINGS ON APPLICATIONS.JOB_POSTING_ID = JOB_POSTINGS.JOB_POSTING_ID
                              WHERE JOB_POSTINGS.COMPANY_ID = (SELECT COMPANY_ID FROM COMPANIES 
                                                             WHERE USERNAME = :APP_USER)))
     ```

   - For applications:
     ```sql
     SELECT APPLICATION_ID, JOB_POSTING_ID, JOB_SEEKER_ID, APPLICATION_DATE,
            dbms_lob.substr(COVER_LETTER,4000,1) COVER_LETTER, STATUS, MATCH_PERCENTAGE
     FROM APPLICATIONS
     WHERE (APEX_UTIL.GET_SESSION_STATE('USER_TYPE') = 'JOB_SEEKER' 
            AND JOB_SEEKER_ID = (SELECT JOB_SEEKER_ID FROM JOB_SEEKERS 
                                WHERE USERNAME = :APP_USER))
     OR (APEX_UTIL.GET_SESSION_STATE('USER_TYPE') = 'COMPANY' 
         AND JOB_POSTING_ID IN (SELECT JOB_POSTING_ID FROM JOB_POSTINGS 
                                WHERE COMPANY_ID = (SELECT COMPANY_ID FROM COMPANIES 
                                                   WHERE USERNAME = :APP_USER)))
     ```



