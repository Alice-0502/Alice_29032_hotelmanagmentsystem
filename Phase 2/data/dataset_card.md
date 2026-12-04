# Dataset Card

## 1. Dataset Information

**Dataset Name:** Hotel Booking Demand Dataset

**Source:** Kaggle

**Dataset Link:** https://www.kaggle.com/datasets/jessemostipak/hotel-booking-demand

**File Name:** hotel_bookings.csv

**File Format:** CSV (Comma-Separated Values)

**File Size:** Approximately 16.07 MB

**Number of Records:** 119,390

**Number of Columns:** 32

**Date Collected:** [Insert the actual date you downloaded the dataset]

**License:** To be verified from the Kaggle dataset page before submission.

## 2. Description of the Dataset

The Hotel Booking Demand Dataset contains information about hotel reservations. It includes information such as hotel type, booking status, arrival dates, length of stay, number of guests, meal preferences, country of origin, market segment, reserved room type, deposit type and customer type.

Each record represents one hotel booking.

The dataset will be used to study hotel booking patterns, understand reservation-related information and support database design and testing.

**Scope Limitation:** The dataset mainly focuses on hotel room bookings. It does not directly contain reservations for conference halls, wedding venues, banquet halls, restaurant tables or spa services. Additional sample records may therefore be required to test those specific functions of the proposed Hotel Management System.

## 3. Data Quality Assessment

The original dataset was inspected to identify missing values and duplicate records.

### 3.1 General Quality Results

| Quality Check | Result |
|---|---:|
| Total records | 119,390 |
| Total columns | 32 |
| Duplicate rows | 31,994 |
| Total missing values | 129,425 |

### 3.2 Missing Values

The following columns contain missing values:

| Column | Number of Missing Values |
|---|---:|
| children | 4 |
| country | 488 |
| agent | 16,340 |
| company | 112,593 |

The company column contains the highest number of missing values, while the children column contains the lowest number.

### 3.3 Other Data Quality Observations

- The dataset contains duplicate rows that need further investigation.
- Some columns contain missing values.
- The children, agent and company columns contain numeric values with missing entries.
- The reservation_status_date column is stored as a date represented in text format and may require conversion during data cleaning.

## 4. Data Privacy

The dataset does not contain direct customer names, phone numbers or personal identification numbers in the inspected columns.

It contains booking-related information and some agent and company identifiers.

## 5. Data Cleaning Status

No changes have been made to the original raw dataset.

The original CSV file is preserved exactly as downloaded. Missing values, duplicate records and other data quality issues will be addressed during the data cleaning stage in Phase IV, as required by the assignment.

## 6. Relevance to the Project

The dataset provides useful hotel reservation information that can support the development and testing of the Hotel Management System.

Although it mainly focuses on room bookings, it provides a foundation for understanding hotel reservation data. Additional sample data will be used where necessary to represent the facility and service reservations covered by this project.
