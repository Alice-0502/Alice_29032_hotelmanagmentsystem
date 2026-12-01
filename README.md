# Hotel Management System

## 1. Project Information

**Project Title:** Hotel Management System

**Student Name:** UMUTONI HIGIRO Alice

**Student ID:** 29032

**Course:** INSY 8311 – Database Development with PL/SQL

**Instructor:** Eric Maniraguha

**Academic Year:** 2026–2027, Semester I

---

## 2. Problem Statement

Many hotels face challenges managing reservations for conference halls, wedding venues, banquet halls, restaurant tables, spa services and other facilities due to manual processes and disconnected management systems. These challenges can result in booking conflicts, poor resource utilization, difficulties tracking payments and inefficient management of customer information.

This project proposes an Oracle-based Hotel Management System that centralizes facility and service reservations, customer information, payment tracking and availability management to improve operational efficiency and customer satisfaction.

---

## 3. Project Objectives

### Main Objective

To develop an Oracle-based Hotel Management System that centralizes hotel facility reservations, customer information, payment tracking and availability management to improve operational efficiency and customer satisfaction.

### Specific Objectives

- To design and develop a centralized database for managing hotel customers, facilities, reservations and payments.
- To implement reservation and availability management functionalities that prevent double bookings.
- To develop PL/SQL procedures, functions, triggers and packages for automating hotel reservation and payment operations.
- To generate reports that help hotel administrators monitor reservations, payments and facility utilization.
- To develop an interactive user interface for managing hotel operations efficiently.

---

## 4. Data Source

**Dataset Name:** Hotel Booking Demand Dataset
**Source:** Kaggle
**Link:** [https://www.kaggle.com/datasets/jessemostipak/hotel-booking-demand](https://www.kaggle.com/datasets/jessemostipak/hotel-booking-demand)

The dataset contains hotel booking information, including arrival dates, booking status, cancellations, hotel types, meal preferences and other reservation-related information.

The dataset will support database development, testing and analysis of general hotel booking patterns. Since it mainly focuses on hotel room bookings, additional sample records relevant to facility and service reservations will be needed to test the specific functions of this project.

---

## 5. Proposed Innovation

The project will implement an interactive user interface using **Oracle APEX** connected to the Oracle database.

The application will allow hotel staff to:

- Register and manage customers.
- View available facilities and services.
- Create and manage reservations.
- Check facility availability.
- Record and track payments.
- View reservation and payment reports.

The system will use PL/SQL business rules to prevent double bookings and ensure accurate reservation and payment management.

---

## 6. Planned Database Tables

The following tables are planned for the system:

| Table Name         | Description                                                                         |
| ------------------ | ----------------------------------------------------------------------------------- |
| CUSTOMER           | Stores customer information.                                                        |
| EMPLOYEE           | Stores hotel employee information.                                                  |
| FACILITY           | Stores hotel facilities such as conference halls, wedding venues and banquet halls. |
| SERVICE            | Stores additional hotel services such as spa and restaurant services.               |
| RESERVATION        | Stores customer reservation information.                                            |
| RESERVATION_DETAIL | Stores the facilities or services associated with each reservation.                 |
| PAYMENT            | Stores customer payment information.                                                |

---

## 7. Planned PL/SQL Features

| PL/SQL Feature | Purpose                                                                                               |
| -------------- | ----------------------------------------------------------------------------------------------------- |
| Procedures     | Register customers, create reservations and record payments.                                          |
| Functions      | Calculate reservation costs, payments and outstanding balances.                                       |
| Cursors        | Retrieve reservation and payment information for reports.                                             |
| Packages       | Organize related customer, reservation and payment procedures.                                        |
| Triggers       | Prevent double bookings and automatically enforce database rules.                                     |
| Exceptions     | Handle errors such as unavailable facilities, invalid payments and incorrect reservation information. |

---

## 8. Phase I – Business Process Modeling

### Selected Business Process

**Hotel Facility and Service Reservation Process**

This process describes how customers request hotel facilities or services, how the hotel checks availability, creates reservations, processes payments and confirms reservations.

### Actors Involved

1. **Customer:** Requests a reservation, provides information and makes payment.
2. **Reservation Officer:** Receives reservation requests and enters customer details.
3. **Hotel Management System:** Checks availability, creates reservation records and updates reservation information.
4. **Cashier:** Receives, verifies and records customer payments.

### Business Process Modeling Tool

**Tool Used:** diagrams.net (draw\.io)

### BPMN Diagram

[View Business Process Diagram](Phase_1/Hotel Facility and Service Reservation.drawio.pdf)

**Published Diagram Link:** [Click here](https://drive.google.com/file/d/1YokJHN9Q-e1mwSsW_Zb57crzFJY5g790/view?usp=drive_link)

### Business Process Explanation

[View Business Process Explanation](Phase_1/BUSINESS PROCESS EXPLANATION.pdf)

---

## 9. Project Folder Structure

The project will be organized as follows:

```text
Hotel-Management-System/
│
├── README.md
│
├── Phase_1/
│   ├── Hotel Facility and Service Reservation.drawio.pdf
│   └── BUSINESS PROCESS EXPLANATION.pdf
```

Additional folders and files will be added as the project progresses.

---

## 10. References

1. Kaggle. (n.d.). *Hotel booking demand dataset*. [https://www.kaggle.com/datasets/jessemostipak/hotel-booking-demand](https://www.kaggle.com/datasets/jessemostipak/hotel-booking-demand)

2. Oracle. (n.d.). *Oracle Database documentation*. [https://docs.oracle.com/en/database/oracle/oracle-database/](https://docs.oracle.com/en/database/oracle/oracle-database/)

3. Oracle. (n.d.). *Oracle Hospitality solutions*. [https://www.oracle.com/hospitality/](https://www.oracle.com/hospitality/)

Additional research papers, reports and technical sources will be added as the project research progresses.
