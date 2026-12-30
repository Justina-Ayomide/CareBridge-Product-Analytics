## Table of Contents

1. [Project Overview](#1-project-overview)
2. [Business Problem](#2-business-problem)
3. [Project Objectives](#3-project-objectives)
4. [Analytical Questions](#4-analytical-questions)
5. [Dataset Overview](#5-dataset-overview)
6. [Data Preparation and Quality Assessment](#6-data-preparation-and-quality-assessment)
7. [Tools and Technologies](#7-tools-and-technologies)
8. [SQL Analysis and Methodology](#8-sql-analysis-and-methodology)
9. [Power BI Dashboard](#9-power-bi-dashboard)
10. [Key Findings](#10-key-findings)
11. [Recommendations](#11-recommendations)
12. [Project Limitations](#12-project-limitations)
13. [Conclusion](#13-conclusion)
14. [Project Structure and Repository Navigation](#14-project-structure-and-repository-navigation)

# 1. Project Overview

CareBridge is a fictional Nigerian digital health platform designed to help users access healthcare services through a digital application. The platform allows users to discover doctors, search for medical specialists, book teleconsultations, access health articles, manage health records, and subscribe to Premium services.

This project focuses on analysing user behaviour, product engagement, acquisition channels, booking activities, and operational performance using a dataset containing 10,000 product event records.

The analysis examines how users interact with the platform, identifies patterns in their activities, and investigates where users may drop off during important product interactions, particularly around sign-up, booking, consultation, and payment activities.

The project follows an end-to-end analytical workflow, covering dataset inspection, data preparation, quality assessment, SQL analysis, metric calculation, and interactive dashboard development in Power BI.

**Project Details**

| Item | Description |
|---|---|
| Project Name | CareBridge Product Analytics |
| Project Type | Product and User Behaviour Analytics |
| Industry | Digital Health / HealthTech |
| Dataset | CareBridge Product Analytics Dataset |
| Dataset Size | 10,000 event records |
| Primary Tools | Microsoft Excel, Power Query, MySQL, SQL, Power BI |
| Data Source | Synthetic practice dataset |
| Analysis Focus | User behaviour, engagement, acquisition channels, bookings, consultations, and operational performance |

## 2. Business Problem

Digital health platforms depend on user engagement to deliver value and support access to healthcare services. However, users interacting with an application do not necessarily complete meaningful activities such as signing up, booking a doctor, completing a consultation, or subscribing to premium services.

CareBridge records user interactions through different product events, including application openings, doctor searches, profile views, sign-ups, booking activities, consultations, and payment attempts.

Although these records provide information about how users interact with the platform, the business needs to understand whether these interactions translate into meaningful engagement and completed healthcare activities.

The key challenge is identifying where users experience difficulties or drop off during important product interactions, understanding differences in engagement across user segments and acquisition channels, and identifying operational issues associated with booking cancellations and payment failures.

Without analysing these patterns, the product team may struggle to identify areas requiring improvement or make informed decisions about the user experience and platform operations.

This project addresses the problem by analysing CareBridge's event data to understand user behaviour, evaluate engagement patterns, examine booking and consultation activities, and identify operational issues that may require further investigation.

## 3. Project Objectives

The main objective of this project is to analyse CareBridge product event data to understand user behaviour, evaluate product engagement, identify operational issues, and generate insights that can support data-informed product decisions.

The specific objectives are to:

1. **Understand the dataset:** Examine the structure, columns, event records, and relationships between the available data fields.

2. **Assess data quality:** Identify missing values, duplicate records, inconsistent formats, invalid values, and potential date-related issues.

3. **Prepare the data:** Organise and clean the dataset using Microsoft Excel and Power Query while preserving the integrity of the original records.

4. **Analyse user behaviour:** Examine how users interact with different features and services within the CareBridge application.

5. **Evaluate product engagement:** Analyse user activity across acquisition channels, platforms, cities, age groups, and subscription plans.

6. **Examine booking and consultation activities:** Evaluate booking completions, consultation completions, and user-level completion rates.

7. **Investigate operational issues:** Analyse booking cancellations, payment failures, failure reasons, and unsuccessful events.

8. **Calculate key performance indicators:** Develop relevant metrics to measure user activity, engagement, booking performance, and operational outcomes.

9. **Develop an interactive dashboard:** Use Power BI to present important metrics, trends, comparisons, and findings.

10. **Generate actionable insights:** Translate the analysis into recommendations that could help the product team investigate areas for improvement.

## 4. Analytical Questions

The analysis is guided by the following questions:

### 1. User Behaviour and Engagement
- How many unique users interacted with the CareBridge platform?
- Which product events occur most frequently?
- Which platforms and devices record the highest user activity?
- How does user activity differ across age groups, cities, and subscription plans?
- How does user activity change over time?

### 2. Acquisition Channel Performance
- Which acquisition channels attract the highest number of users?
- Which acquisition channels have the highest proportion of users completing bookings?
- How does Premium subscription activity differ across acquisition channels?

### 3. Booking and Consultation Performance
- How many users complete bookings?
- How many users complete consultations?
- What proportion of users complete bookings and consultations?
- How do booking completion patterns differ across acquisition channels?

### 4. Operational Performance
- How many booking cancellations occur?
- What are the most frequently reported booking cancellation reasons?
- How many payment failures occur?
- What are the most common payment failure reasons?
- Which platforms record the highest proportion of unsuccessful events?

These questions provide the analytical direction for the SQL investigation, metric calculations, and Power BI dashboard.

## 5. Dataset Overview

The analysis uses the CareBridge Product Analytics Dataset, a synthetic practice dataset representing user interactions within a fictional Nigerian digital health platform.

The dataset contains **10,000 event records and 27 original columns**. Each record represents an event generated through a user's interaction with the application.

### Dataset Summary

| Attribute | Description |
|---|---|
| Dataset Name | CareBridge Product Analytics Dataset |
| Data Source | Synthetic practice dataset |
| Total Records | 10,000 |
| Original Columns | 27 |
| Unique Event IDs | 10,000 |
| Distinct Users | 1,349 |
| Successful Events | 9,717 |
| Unsuccessful Events | 283 |
| Data Grain | One row represents one tracked product event |

### Dataset Structure

The dataset contains information about user activities, application events, acquisition channels, bookings, consultations, payments, and product engagement.

The original columns are:

| Category | Columns |
|---|---|
| Event Identification | `event_id`, `event_timestamp`, `event_date` |
| User and Session Information | `user_id`, `session_id`, `signup_date`, `age_band` |
| Event Details | `event_name`, `screen_name`, `feature_area`, `event_success`, `failure_reason` |
| Device and Location | `platform`, `device_type`, `city` |
| Acquisition and Subscription | `acquisition_channel`, `user_plan` |
| Engagement | `session_duration_seconds`, `scroll_depth_percent` |
| Healthcare Activities | `doctor_specialty`, `booking_id`, `consultation_id` |
| Content Engagement | `article_category` |
| Payment Information | `payment_method`, `amount_ngn` |
| Notifications and Experiment | `notification_type`, `experiment_variant` |

### Understanding the Data Grain

The dataset is structured at the event level rather than the user level.

This means that one user can generate multiple records by performing different activities within the application.

For example, a user may open the application, search for a doctor, view a doctor's profile, and complete a booking. Each activity is recorded as a separate event.

Therefore:

- `event_id` identifies an individual event.
- `user_id` identifies a user and can appear across multiple records.
- `session_id` identifies a user session.
- `booking_id` identifies a booking.
- `consultation_id` identifies a consultation.

Repeated `user_id` values are expected and should not automatically be treated as duplicate records.

### Important Data Consideration

Because the dataset records individual events, event counts and unique user counts represent different measurements.

For example, 10,000 event records do not represent 10,000 users. The dataset contains 1,349 distinct users.

This distinction is important when calculating user engagement, booking completion rates, and other product performance metrics.

## 6. Data Preparation and Quality Assessment

Before conducting the analysis, the CareBridge dataset was inspected to understand its structure, assess data quality, and identify potential issues that could affect the accuracy of the results.

The preparation process involved reviewing the original dataset, examining records and columns, checking identifiers, assessing data consistency, and preparing the data for further analysis.

### 6.1 Excel Data Inspection

Microsoft Excel was used to inspect the dataset and organise the initial data assessment and compared the original Event Data sheet with the Cleaned sheet.

| Quality Check | Event Data | Cleaned |
|---|---:|---:|
| Total Rows | 10,000 | 10,000 |
| Unique Event IDs | 10,000 | 10,000 |
| Distinct Users | 1,349 | 1,349 |
| Successful Events | 9,717 | 9,717 |
| Unsuccessful Events | 283 | 283 |
| Number of Columns | 27 | 27 |

The comparison showed that the row count and key event statistics remained consistent between the two sheets.

### 6.2 Duplicate Record Assessment

Duplicate checks were performed to assess whether the dataset contained repeated event identifiers or completely duplicated rows.

The audit identified:

- 10,000 unique event IDs.
- Zero duplicate event IDs.
- Zero completely duplicated rows.

Repeated user IDs were not treated as duplicates because each user could generate multiple product events.

### 6.3 Data Preparation Considerations

The preparation process follows these principles:

- Preserve the original dataset.
- Use a separate working copy for data preparation.
- Avoid treating repeated user IDs as duplicate records.
- Validate date fields before performing time-based analysis.
- Inspect missing values by column.
- Check numeric fields for invalid or unexpected values.
- Preserve meaningful event labels and identifiers.
- Avoid replacing missing or inconsistent values without a justifiable reason.

## 7. Tools and Technologies

The CareBridge Product Analytics project used a combination of spreadsheet, data transformation, database, query, and business intelligence tools to prepare, analyse, and visualise product event data.

| Tool | Purpose | Application in the Project |
|---|---|---|
| Microsoft Excel | Spreadsheet analysis and data inspection | Used to inspect the dataset, organise records, review columns, and perform initial data quality checks. |
| Power Query | Data cleaning and transformation | Used within the data preparation workflow to organise and transform data before analysis. |
| MySQL | Relational database management | Used to store and manage the CareBridge dataset for SQL analysis. |
| SQL | Data querying and analysis | Used to investigate user behaviour, calculate metrics, examine event distributions, and analyse booking and payment activities. |
| Microsoft Power BI | Business intelligence and data visualisation | Used to develop interactive dashboards presenting product engagement and operational performance. |

Each tool served a different purpose within the project, creating a workflow from raw event data to analytical insights and visual reporting.
