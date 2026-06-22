-- ==========================================
-- 1. DEPARTMENTS TABLE
-- ==========================================

CREATE TABLE departments (
    department_id VARCHAR(10) PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL
);

-- ==========================================
-- 2. DOCTORS TABLE
-- ==========================================

CREATE TABLE doctors (
    doctor_id VARCHAR(10) PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    department_id VARCHAR(10),
    years_experience INTEGER,
    consultation_fee NUMERIC(10,2),
    joining_date DATE,

    CONSTRAINT fk_doctors_department
        FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);

-- ==========================================
-- 3. PATIENTS TABLE
-- ==========================================

CREATE TABLE patients (
    patient_id VARCHAR(10) PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    gender VARCHAR(20),
    age INTEGER,
    city VARCHAR(100),
    blood_group VARCHAR(5),
    insurance_provider VARCHAR(100),
    registration_date DATE
);

-- ==========================================
-- 4. DATE TABLE
-- ==========================================

CREATE TABLE date_table (
    date DATE PRIMARY KEY,
    day INTEGER,
    month INTEGER,
    month_name VARCHAR(20),
    quarter VARCHAR(5),
    year INTEGER,
    week_no INTEGER,
    weekday VARCHAR(20),
    is_weekend BOOLEAN
);

-- ==========================================
-- 5. ADMISSIONS TABLE
-- ==========================================

CREATE TABLE admissions (
    admission_id VARCHAR(20) PRIMARY KEY,
    patient_id VARCHAR(10),
    doctor_id VARCHAR(10),
    department_id VARCHAR(10),

    admission_date DATE,
    discharge_date DATE,

    disease VARCHAR(100),
    admission_type VARCHAR(30),
    bed_number VARCHAR(20),
    room_type VARCHAR(30),

    treatment_cost NUMERIC(12,2),

    payment_method VARCHAR(30),
    discharge_status VARCHAR(30),

    length_of_stay INTEGER,
    patient_satisfaction NUMERIC(3,1),
    readmission_flag INTEGER,

    CONSTRAINT fk_admissions_patient
        FOREIGN KEY (patient_id)
        REFERENCES patients(patient_id),

    CONSTRAINT fk_admissions_doctor
        FOREIGN KEY (doctor_id)
        REFERENCES doctors(doctor_id),

    CONSTRAINT fk_admissions_department
        FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);