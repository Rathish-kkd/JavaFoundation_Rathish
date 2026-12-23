# Task 04 - Acceptance Criteria

## US01 - Search Doctors

**Scenario 1: Search Doctors**

**Given** the doctors are available in the app.

**When** I search using a doctor's name or speciality.

**Then** the app should display only the doctors matching my search.

## US02 - View Available Slots

**Scenario 1: Check Available Slots**

**Given** a doctor has both available and booked time slots.

**When** I check the doctor's schedule for a particular date.

**Then** the app should show only available future slots for booking.

## US03 - Book an Appointment

**Scenario 1: Successful Booking**

**Given** I have selected an available future time slot.

**When** I confirm my appointment.

**Then** the app should create one appointment and make the selected slot unavailable.

**Scenario 2: Slot Already Booked (Negative)**

**Given** another patient has already booked the selected slot.

**When** I try to confirm my booking.

**Then** the app should display "Slot already taken", should not create another appointment and should allow me to select a different slot.

## US04 - View Booking Confirmation

**Scenario 1: Successful Confirmation**

**Given** my appointment has been booked successfully.

**When** I open the appointment confirmation.

**Then** the app should display my appointment reference number, doctor's name, date and time.

## US06 - Cancel an Appointment

**Scenario 1: Successful Cancellation**

**Given** I have an upcoming confirmed appointment.

**When** I confirm the cancellation.

**Then** the appointment status should change to Cancelled and the time slot should become available again.

**Scenario 2: Cancelled Appointment (Negative)**

**Given** my appointment is already cancelled.

**When** I try to cancel it again.

**Then** the app should display a message that the appointment is already cancelled and should not affect any other booking.
