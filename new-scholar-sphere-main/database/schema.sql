-- ==========================================
-- 1. NEW LOOKUP TABLES (From Images)
-- ==========================================

CREATE TABLE IF NOT EXISTS school_semesters (
    school_semester_id SERIAL PRIMARY KEY,
    semester_label VARCHAR(50) UNIQUE NOT NULL
);

INSERT INTO school_semesters (semester_label) 
VALUES ('1st Semester'), ('2nd Semester'), ('Summer')
ON CONFLICT (semester_label) DO NOTHING;

CREATE TABLE IF NOT EXISTS authors (
    author_id SERIAL PRIMARY KEY,
    author_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO roles (role_name)
VALUES ('student'), ('faculty'), ('admin'), ('reviewer'), ('guest')
ON CONFLICT (role_name) DO NOTHING;

-- ==========================================
-- 2. EXISTING INFRASTRUCTURE
-- ==========================================

CREATE TABLE IF NOT EXISTS campuses (
    campus_id SERIAL PRIMARY KEY,
    campus_name VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS colleges (
    college_id SERIAL PRIMARY KEY,
    campus_id INTEGER REFERENCES campuses(campus_id) ON DELETE CASCADE,
    college_name VARCHAR(255) NOT NULL,
    is_graduate BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS departments (
    department_id SERIAL PRIMARY KEY,
    college_id INTEGER REFERENCES colleges(college_id) ON DELETE CASCADE,
    department_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- 2.1 LOOKUP SEED DATA (CAMPUSES/COLLEGES/DEPARTMENTS)
-- ==========================================

INSERT INTO campuses (campus_name)
VALUES ('T.I.P. Manila'), ('T.I.P. Quezon City')
ON CONFLICT (campus_name) DO NOTHING;

WITH college_seed(campus_name, college_name) AS (
    VALUES
        ('T.I.P. Manila', 'College of Engineering and Architecture'),
        ('T.I.P. Manila', 'College of Computer Studies'),
        ('T.I.P. Manila', 'College of Business Education'),
        ('T.I.P. Manila', 'College of Arts'),
        ('T.I.P. Quezon City', 'College of Engineering and Architecture'),
        ('T.I.P. Quezon City', 'College of Computer Studies'),
        ('T.I.P. Quezon City', 'College of Business Education'),
        ('T.I.P. Quezon City', 'College of Education'),
        ('T.I.P. Quezon City', 'College of Arts')
)
INSERT INTO colleges (campus_id, college_name)
SELECT c.campus_id, s.college_name
FROM college_seed s
JOIN campuses c ON c.campus_name = s.campus_name
WHERE NOT EXISTS (
    SELECT 1
    FROM colleges x
    WHERE x.campus_id = c.campus_id
      AND x.college_name = s.college_name
);

WITH department_seed(campus_name, college_name, department_name) AS (
    VALUES
        ('T.I.P. Manila', 'College of Engineering and Architecture', 'Architecture'),
        ('T.I.P. Manila', 'College of Engineering and Architecture', 'Chemical Engineering'),
        ('T.I.P. Manila', 'College of Engineering and Architecture', 'Civil Engineering'),
        ('T.I.P. Manila', 'College of Engineering and Architecture', 'Computer Engineering'),
        ('T.I.P. Manila', 'College of Engineering and Architecture', 'Electrical Engineering'),
        ('T.I.P. Manila', 'College of Engineering and Architecture', 'Electronics Engineering'),
        ('T.I.P. Manila', 'College of Engineering and Architecture', 'Industrial Engineering'),
        ('T.I.P. Manila', 'College of Engineering and Architecture', 'Mechanical Engineering'),
        ('T.I.P. Manila', 'College of Computer Studies', 'Computer Science'),
        ('T.I.P. Manila', 'College of Computer Studies', 'Data Science and Analytics'),
        ('T.I.P. Manila', 'College of Computer Studies', 'Entertainment and Multimedia Computing'),
        ('T.I.P. Manila', 'College of Computer Studies', 'Information Technology'),
        ('T.I.P. Manila', 'College of Business Education', 'Accountancy'),
        ('T.I.P. Manila', 'College of Business Education', 'Accounting Information System'),
        ('T.I.P. Manila', 'College of Business Education', 'Financial Management'),
        ('T.I.P. Manila', 'College of Business Education', 'Human Resource Management'),
        ('T.I.P. Manila', 'College of Business Education', 'Logistics and Supply Chain Management'),
        ('T.I.P. Manila', 'College of Business Education', 'Marketing Management'),
        ('T.I.P. Manila', 'College of Arts', 'Bachelor of Arts in English Language'),
        ('T.I.P. Manila', 'College of Arts', 'Bachelor of Arts in Political Science'),
        ('T.I.P. Quezon City', 'College of Engineering and Architecture', 'Architecture'),
        ('T.I.P. Quezon City', 'College of Engineering and Architecture', 'Civil Engineering'),
        ('T.I.P. Quezon City', 'College of Engineering and Architecture', 'Computer Engineering'),
        ('T.I.P. Quezon City', 'College of Engineering and Architecture', 'Electrical Engineering'),
        ('T.I.P. Quezon City', 'College of Engineering and Architecture', 'Electronics Engineering'),
        ('T.I.P. Quezon City', 'College of Engineering and Architecture', 'Environmental and Sanitary Engineering'),
        ('T.I.P. Quezon City', 'College of Engineering and Architecture', 'Industrial Engineering'),
        ('T.I.P. Quezon City', 'College of Engineering and Architecture', 'Mechanical Engineering'),
        ('T.I.P. Quezon City', 'College of Computer Studies', 'Computer Science'),
        ('T.I.P. Quezon City', 'College of Computer Studies', 'Data Science and Analytics'),
        ('T.I.P. Quezon City', 'College of Computer Studies', 'Information Systems'),
        ('T.I.P. Quezon City', 'College of Computer Studies', 'Information Technology'),
        ('T.I.P. Quezon City', 'College of Business Education', 'Accountancy'),
        ('T.I.P. Quezon City', 'College of Business Education', 'Accounting Information Systems'),
        ('T.I.P. Quezon City', 'College of Business Education', 'Financial Management'),
        ('T.I.P. Quezon City', 'College of Business Education', 'Human Resource Management'),
        ('T.I.P. Quezon City', 'College of Business Education', 'Logistics and Supply Management'),
        ('T.I.P. Quezon City', 'College of Business Education', 'Marketing Management'),
        ('T.I.P. Quezon City', 'College of Education', 'Bachelor of Secondary Education Major in English'),
        ('T.I.P. Quezon City', 'College of Education', 'Bachelor of Secondary Education Major in Mathematics'),
        ('T.I.P. Quezon City', 'College of Education', 'Bachelor of Secondary Education Major in Sciences'),
        ('T.I.P. Quezon City', 'College of Education', 'Bachelor of Special Needs Education'),
        ('T.I.P. Quezon City', 'College of Arts', 'Bachelor of Arts in English'),
        ('T.I.P. Quezon City', 'College of Arts', 'Bachelor of Arts in Political Science')
)
INSERT INTO departments (college_id, department_name)
SELECT co.college_id, s.department_name
FROM department_seed s
JOIN campuses ca ON ca.campus_name = s.campus_name
JOIN colleges co ON co.campus_id = ca.campus_id AND co.college_name = s.college_name
WHERE NOT EXISTS (
    SELECT 1
    FROM departments d
    WHERE d.college_id = co.college_id
      AND d.department_name = s.department_name
);

CREATE TABLE IF NOT EXISTS school_years (
    school_year_id SERIAL PRIMARY KEY,
    year_label VARCHAR(20) UNIQUE NOT NULL
);

CREATE TABLE IF NOT EXISTS research_output_types (
    output_type_id SERIAL PRIMARY KEY,
    output_type_name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE IF NOT EXISTS research_types (
    research_type_id SERIAL PRIMARY KEY,
    research_type_name VARCHAR(100) UNIQUE NOT NULL
);

-- ==========================================
-- 3. USERS & AUTHENTICATION
-- ==========================================

CREATE TABLE IF NOT EXISTS users (
    user_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    middle_initial VARCHAR(5),
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    campus_id INTEGER REFERENCES campuses(campus_id),
    college_id INTEGER REFERENCES colleges(college_id),
    department_id INTEGER REFERENCES departments(department_id) NULL,
    role VARCHAR(20) DEFAULT 'student',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- 4. WORKFLOW 1: RESEARCH EVALUATIONS
-- ==========================================

CREATE TABLE IF NOT EXISTS research_evaluations (
    evaluation_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id) ON DELETE CASCADE,
    research_title TEXT NOT NULL,
    authors TEXT,
    school_year_id INTEGER REFERENCES school_years(school_year_id),
    -- Link to the new school_semesters table
    school_semester_id INTEGER REFERENCES school_semesters(school_semester_id),
    semester VARCHAR(50),
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    status VARCHAR(50) DEFAULT 'Submitted',
    remarks TEXT,
    
    is_authorship_verified BOOLEAN DEFAULT FALSE,
    is_evaluation_form_verified BOOLEAN DEFAULT FALSE,
    is_full_paper_verified BOOLEAN DEFAULT FALSE,
    is_turnitin_verified BOOLEAN DEFAULT FALSE,
    is_grammarly_verified BOOLEAN DEFAULT FALSE,
    is_journal_info_verified BOOLEAN DEFAULT FALSE,

    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Junction Table: Links many authors to many evaluations
CREATE TABLE IF NOT EXISTS evaluation_authors (
    evaluation_id INTEGER REFERENCES research_evaluations(evaluation_id) ON DELETE CASCADE,
    author_id INTEGER REFERENCES authors(author_id) ON DELETE CASCADE,
    PRIMARY KEY (evaluation_id, author_id)
);

CREATE TABLE IF NOT EXISTS evaluation_files (
    file_id SERIAL PRIMARY KEY,
    evaluation_id INTEGER REFERENCES research_evaluations(evaluation_id) ON DELETE CASCADE,
    file_category VARCHAR(50) NOT NULL,
    file_path TEXT NOT NULL,
    file_name TEXT NOT NULL,
    uploaded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- 5. WORKFLOW 2: RESEARCH RECORDS
-- ==========================================

CREATE TABLE IF NOT EXISTS research_records (
    record_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    school_year_id INTEGER REFERENCES school_years(school_year_id),
    -- Link to the new school_semesters table
    school_semester_id INTEGER REFERENCES school_semesters(school_semester_id),
    research_title TEXT NOT NULL,
    output_type_id INTEGER REFERENCES research_output_types(output_type_id),
    research_type_id INTEGER REFERENCES research_types(research_type_id),
    funding_source TEXT,
    remarks TEXT,
    file_path TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Legacy compatibility tables for /research/* endpoints used by dashboards.
CREATE TABLE IF NOT EXISTS research_papers (
    id SERIAL PRIMARY KEY,
    research_type_id INTEGER REFERENCES research_types(research_type_id),
    research_output_type_id INTEGER REFERENCES research_output_types(output_type_id),
    school_year_id INTEGER REFERENCES school_years(school_year_id),
    semester_id INTEGER REFERENCES school_semesters(school_semester_id),
    title TEXT NOT NULL,
    abstract TEXT,
    keywords TEXT[] DEFAULT '{}',
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS research_authors (
    paper_id INTEGER REFERENCES research_papers(id) ON DELETE CASCADE,
    author_id INTEGER REFERENCES authors(author_id) ON DELETE CASCADE,
    is_primary_author BOOLEAN DEFAULT FALSE,
    author_order INTEGER,
    PRIMARY KEY (paper_id, author_id)
);

-- Junction Table: Links many authors to many research records
CREATE TABLE IF NOT EXISTS record_authors (
    record_id INTEGER REFERENCES research_records(record_id) ON DELETE CASCADE,
    author_id INTEGER REFERENCES authors(author_id) ON DELETE CASCADE,
    PRIMARY KEY (record_id, author_id)
);

-- Backward-compatible column patching for previously initialized DBs.
ALTER TABLE IF EXISTS campuses
    ADD COLUMN IF NOT EXISTS created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE IF EXISTS colleges
    ADD COLUMN IF NOT EXISTS created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE IF EXISTS departments
    ADD COLUMN IF NOT EXISTS created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE IF EXISTS authors
    ADD COLUMN IF NOT EXISTS created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE IF EXISTS research_evaluations
    ADD COLUMN IF NOT EXISTS authors TEXT;
ALTER TABLE IF EXISTS research_evaluations
    ADD COLUMN IF NOT EXISTS semester VARCHAR(50);
