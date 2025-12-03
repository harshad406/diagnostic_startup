CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password TEXT NOT NULL,
    role varchar(20) DEFAULT "lab admin",
    created_at TIMESTAMP DEFAULT NOW()
);


CREATE TABLE tests(
    id SERIAL PRIMARY KEY,
    lab_id INTEGER NOT NULL,
    test_name VARCHAR(150) NOT NULL,
    price INTEGER NOT NULL CHECK (price > 0),
    required_quantity VARCHAR(50),  --e.g. 3ml, 2ml
    unit VARCHAR(50), --e.g mg/dL , g/dL
    reference_range VARCHAR(100),
    created_at TIMESTAMP DEFAULT NOW(),

    CONSTRAINT fk_test_lab
        FOREIGN KEY(lab_id) REFERENCES users(id)
        ON DELETE CASCADE
);

-- patients belong to a lab

CREATE TABLE patients (
    id SERIAL PRIMARY KEY, 
    lab_id INTEGER NOT NULL,
    name VARCHAR(100) NOT NULL,
    age INTEGER CHECK (age > 0),
    gender VARCHAR(10) CHECK (gender IN ('Male', 'Female', 'Other')),
    contact VARCHAR(20),
    address TEXT,
    created_at TIMESTAMP DEFAULT NOW(),

    CONSTRAINT fk_patient_lab
        FOREIGN KEY(lab_id) REFERENCES users(id)
        ON DELETE CASCADE
);


-- report (one report may include multiple tests results)
CREATE TABLE reports (
    id SERIAL PRIMARY KEY,
    patient_id INTEGER NOT NULL,
    report_pdf TEXT, --link/path to pdf
    created_at TIMESTAMP DEFAULT NOW(),

    CONSTRAINT dk_report_patient
        FOREIGN KEY(patient_id) REFERENCES patients(id)
        ON DELETE CASCADE
);


--test result (actual patient test vlaues)
-- each test result connects
-- patient report + test + result value

CREATE TABLE test_results (
    id SERIAL PRIMARY KEY,
    report_id INTEGER NOT NULL,
    test_id INTEGER NOT NULL,
    result_value VARCHAR(100), -- acutal measured value
    created_at TIMESTAMP DEFAULT NOW(),


    CONSTRAINT fk_result_report
        FOREIGN KEY (report_id) REFERENCES report(id)
        ON DELETE CASCADE,

    
    CONSTRAINT fk_result_test
        FOREIGN KEY (test_id) REFERENCES tests(id)
        ON DELETE CASCADE
);


--Bookings (for home collection)

CREATE TABLE bookings (
    id SERIAL PRIMARY KEY,
    patient_id INTEGER NOT NULL,
    test_id INTEGER NOT NULL,
    status VARCHAR(20) DEFAULT 'pending',
    collection_time TIMESTAMP NOT NULL,
    created_at TIMESTAMP DEFAULT NOW(),

    CONSTRAINT fk_booking_patient
        FOREIGN KEY (patient_id) REFERENCES patients(id)
        ON DELETE CASCADE,

    
    CONSTRAINT fk_booking_test
        FOREIGN KEY (test_id) REFERENCES tests(id)
        ON DELETE CASCADE
);

CREATE TABLE whatsapp_logs (
    id SERIAL PRIMARY KEY,
    report_id INTEGER,
    phone VARCHAR(20),
    response TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);