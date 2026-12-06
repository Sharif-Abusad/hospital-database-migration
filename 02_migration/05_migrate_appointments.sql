-- =====================================================================
-- File    : 02_migration/05_migrate_appointments.sql
-- Purpose : Migrate appointment records from the staging table
--           `hospital_data` into the `appointments` table.
-- Run     : After 04_migrate_patients.sql
--           (appointments reference both patients and doctors).
-- Notes   : Appointment time is stored as text (dd-mm-yyyy hh:mm) in
--           staging and is converted to DATETIME here.
--           Run this BEFORE creating the appointment trigger
--           (03_business_rules), otherwise historical (past)
--           appointments will be rejected.
-- =====================================================================

USE hospital_db;

-- Rows available in staging
SELECT COUNT(*) AS staging_rows FROM hospital_data;

-- Migrate appointments
-- (skip rows where the appointment columns are empty)
INSERT INTO appointments (appointment_id, patient_id, doctor_id, appointment_time, status)
SELECT `Appointments.AppointmentID`,
       `Appointments.PatientID`,
       `Appointments.DoctorID`,
       STR_TO_DATE(`Appointments.AppointmentTime`, '%d-%m-%Y %H:%i'),
       `Appointments.Status`
FROM hospital_data
WHERE `Appointments.AppointmentID` <> '';

-- Verify
SELECT COUNT(*) AS appointments_migrated FROM appointments;
SELECT * FROM appointments;