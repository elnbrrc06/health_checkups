CREATE TABLE Patient (
    patient_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    patient_age INT NOT NULL CHECK (patient_age >= 0),
    patient_contact INT NOT NULL,
    patient_address VARCHAR(150) NOT NULL,
    patient_description VARCHAR(100) NOT NULL
);

CREATE TABLE Doctor (
    doctor_id INT NOT NULL PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    doctor_specialization VARCHAR(50) NOT NULL,
    doctor_contact INT NOT NULL,
    doctor_email VARCHAR(50) NOT NULL,
    doctor_available_slots DATE NOT NULL
);

CREATE TABLE Appointment (
    appointment_id INT NOT NULL PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date_time DATETIME NOT NULL,
    appointment_status VARCHAR(20) NOT NULL,
    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id)
);


CREATE TABLE Admin (
    admin_id VARCHAR(10) NOT NULL PRIMARY KEY,
    admin_name VARCHAR(100) NOT NULL,
    admin_action VARCHAR(100) NOT NULL
);

CREATE TABLE Notification (
    notification_id VARCHAR(10) NOT NULL PRIMARY KEY,
    notification_types VARCHAR(50) NOT NULL,
    notification_message VARCHAR(255) NOT NULL
);

CREATE TABLE Feedback (
    patient_id INT NOT NULL,
    patient_feedback_rating INT,
    patient_feedback_comment TEXT,
    PRIMARY KEY(patient_id),
    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id)
);
