# Task 4 – Acceptance Criteria

## US01 – Search Doctors

**Scenario: Search by specialization**

- **Given:** The patient is on the doctor search page.
- **When:** The patient enters a specialization such as Cardiology.
- **Then:** The system should display doctors matching that specialization.

## US02 – View Available Slots

**Scenario: Display available slots**

- **Given:** The patient has selected a doctor.
- **When:** The patient views the doctor's schedule.
- **Then:** The system should display all available appointment slots.

## US03 – Book Appointment

**Scenario 1: Successful appointment booking**

- **Given:** The patient has selected an available appointment slot.
- **When:** The patient confirms the booking.
- **Then:** The system should create the appointment and display a booking confirmation.

**Scenario 2: Slot already taken (Negative Scenario)**

- **Given:** The patient has selected a slot that has already been booked by another patient.
- **When:** The patient attempts to confirm the appointment.
- **Then:** The system should display a message that the slot is no longer available and ask the patient to select another slot.

## US04 – Reschedule Appointment

**Scenario: Successful rescheduling**

- **Given:** The patient has an existing appointment and another available slot exists.
- **When:** The patient selects a new slot and confirms rescheduling.
- **Then:** The system should update the appointment with the new date and time.

## US05 – Cancel Appointment

**Scenario: Successful cancellation**

- **Given:** The patient has an active appointment.
- **When:** The patient confirms cancellation.
- **Then:** The system should cancel the appointment and make the slot available for other patients.