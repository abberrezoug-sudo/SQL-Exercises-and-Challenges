USE hospital_management;

SELECT p.full_name AS patient, d.full_name AS doctor,
       a.appointment_at, a.status, a.fee
FROM appointments AS a
JOIN patients AS p ON p.patient_id = a.patient_id
JOIN doctors AS d ON d.doctor_id = a.doctor_id
ORDER BY a.appointment_at;

SELECT d.specialty, COUNT(a.appointment_id) AS appointments,
       SUM(CASE WHEN a.status = 'completed' THEN a.fee ELSE 0 END) AS completed_fees
FROM doctors AS d
LEFT JOIN appointments AS a ON a.doctor_id = d.doctor_id
GROUP BY d.specialty;
