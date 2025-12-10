INSERT INTO Patient (patient_id, patient_name, patient_age, patient_contact, patient_address, patient_description)
VALUES
(101, 'Aizy Cueto', 18, 9105423006, 'Buhay na Sapa, San Juan, Batangas', 'Hypertension'),
(101, 'Jhemzy Holgado', 21, 9105897413, 'Escribano, San Juan, Batangas', 'Asthma'),
(102, 'Allyssa Naperi', 20, 9261639943, 'Darasa, Tanuan, Batangas', 'Removal of decayed teeth'),
(103, 'Elaine Barrca', 19, 9916380475, 'Sabang, Lipa City', 'Headache/Migraine');

INSERT INTO Doctor (doctor_id, doctor_name, doctor_specialization, doctor_contact, doctor_email, doctor_available_slots)
VALUES
(1001, 'Dr. Santos', 'General Medicine', 9102345897, 'santos@gmail.com', '2025-12-01'),
(1002, 'Dr. Rivera', 'Dentistry', 9263398652, 'rivera@gmail.com', '2025-12-02'),
(1003, 'Dr. Santos', 'General Medicine', 9945689121, 'santos@gmail.com', '2025-12-05');


INSERT INTO Admin (admin_id, admin_name, admin_action)
VALUES
('AD1', 'Sofia Marie', 'Delete, Update Schedule'),
('AD2', 'Atasha Mae', 'Delete'),
('AD3', 'Sofia Marie', 'Add Schedule');

INSERT INTO Appointment (appointment_id, patient_id, doctor_id, appointment_date_time, appointment_status, admin_id)
VALUES
(201, 101, 1001, '2025-12-01 10:00:00', 'Completed', 'AD1'),
(201, 101, 1001, '2025-12-02 13:00:00', 'Scheduled', 'AD1'),
(202, 102, 1002, '2025-12-03 08:00:00', 'Scheduled', 'AD2'),
(203, 103, 1003, '2025-12-06 09:00:00', 'Scheduled', 'AD3');

INSERT INTO Notification (notification_id, notification_types, notification_message)
VALUES
('N11', 'Cancellation, Reminder', 'Your appointment has been cancelled. Please check the updated schedule.'),
('N22', 'Reminder', 'Your appointment has been deleted. Please arrive on time.'),
('N33', 'Reminder', 'Your appointment is added to our system. Please wait for confirmation.');

INSERT INTO Feedback (patient_id, patient_feedback_rating, patient_feedback_comment)
VALUES
(101, 9, 'Fast service'),
(102, 8, 'The doctor was friendly'),
(103, 6, 'Good Service');
