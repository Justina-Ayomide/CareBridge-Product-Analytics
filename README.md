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

## 8. SQL Analysis and Methodology

After the initial dataset inspection and preparation, the CareBridge dataset was imported into MySQL for further exploration and analysis.

SQL was used to examine product event records, investigate user activity, calculate key performance indicators, and answer the analytical questions defined for the project.

### 8.1 Database Preparation

The prepared CareBridge dataset was imported into MySQL to support structured querying and analysis.

The analysis was performed on the event-level dataset, where each row represented an individual product event.

The following fields were particularly important during the analysis:

| Column | Analytical Purpose |
|---|---|
| `event_id` | Counting individual product events |
| `user_id` | Identifying and counting unique users |
| `event_name` | Analysing different product activities |
| `event_date` | Examining activity over time |
| `event_success` | Comparing successful and unsuccessful events |
| `acquisition_channel` | Evaluating user acquisition and booking activity |
| `platform` | Comparing activity across platforms |
| `device_type` | Examining device-level activity |
| `city` | Analysing geographical activity |
| `age_band` | Comparing activity across age groups |
| `user_plan` | Examining engagement by subscription plan |
| `failure_reason` | Investigating unsuccessful activities |
| `payment_method` | Examining payment-related activity |

### 8.2 SQL Analysis Methodology

The analysis was organised around the project's business and analytical questions.

The following SQL operations supported the investigation:

| SQL Operation | Application |
|---|---|
| `SELECT` | Retrieving relevant columns and records |
| `COUNT()` | Counting events and records |
| `COUNT(DISTINCT)` | Calculating unique users and identifiers |
| `WHERE` | Filtering records based on specific conditions |
| `GROUP BY` | Summarising activity across categories |
| `ORDER BY` | Ranking results and identifying higher or lower values |
| Aggregate calculations | Calculating totals, averages, and proportions |
| Conditional aggregation | Separating records based on event names or success status |

### 8.3 Overall Product Activity

The first stage of the analysis established the overall level of activity on the platform.

The analysis examined total events, distinct users, successful events, unsuccessful events, and the distribution of product activities.

The results established the following baseline:

| Metric | Result |
|---|---:|
| Total Events | 10,000 |
| Total Unique Users | 1,349 |
| Successful Events | 9,717 |
| Unsuccessful Events | 283 |
| Successful Event Rate | 97.17% |
| Unsuccessful Event Rate | 2.83% |

### 8.4 Event Distribution Analysis

The event distribution analysis examined the frequency of different activities performed within the application.

Some of the most frequently recorded events included:

| Event | Event Count |
|---|---:|
| App Open | 1,516 |
| View Doctor Profile | 1,276 |
| Search Doctor | 1,143 |
| Sign-up Started | 796 |
| Start Booking | 791 |
| View Health Article | 710 |
| Sign-up Completed | 649 |
| Onboarding Completed | 556 |
| Booking Completed | 426 |
| Consultation Completed | 330 |

These figures represent event occurrences, not distinct users.

### 8.5 Acquisition Channel Analysis

The acquisition analysis examined how users arrived at the platform and how booking completion activity differed across acquisition channels.

The analysis considered both the number of users acquired and the proportion of users with at least one booking completion event.

| Acquisition Channel | Total Users | Users with Booking | Booking User Rate |
|---|---:|---:|---:|
| Organic Search | 389 | 107 | 27.51% |
| Social Media | 324 | 87 | 26.85% |
| Paid Ads | 257 | 63 | 24.51% |
| Referral | 239 | 70 | 29.29% |
| App Store | 140 | 43 | 30.71% |
| **Total** | **1,349** | **370** | **27.43%** |

The booking user rate was calculated as:

**Booking User Rate = (Users with at least one booking completion event / Total Unique Users) × 100**

### 8.6 Booking and Consultation Analysis

This analysis examined completed booking and consultation activities.

The following results were obtained:

| Metric | Result |
|---|---:|
| Total Unique Users | 1,349 |
| Users with Booking Completion | 370 |
| Users with Consultation Completion | 292 |
| Booking Completion Events | 426 |
| Consultation Completion Events | 330 |
| Booking User Rate | 27.43% |
| Consultation User Rate | 21.65% |

The user-level rates were calculated using distinct users rather than total event counts.

These figures describe the proportion of users who recorded the respective completion events. They should not be interpreted as sequential funnel conversion rates.

### 8.7 Booking Cancellation Analysis

The cancellation analysis examined the frequency of booking cancellations and the reasons recorded in the dataset.

A total of 160 booking cancellation events were identified.

| Cancellation Reason | Event Count |
|---|---:|
| Payment Issue | 48 |
| User Changed Mind | 38 |
| Doctor Unavailable | 38 |
| Schedule Conflict | 36 |
| **Total** | **160** |

### 8.8 Payment Failure Analysis

The payment analysis investigated unsuccessful payment events and their recorded failure reasons.

A total of 123 payment failure events were identified.

| Payment Failure Reason | Event Count |
|---|---:|
| Card Declined | 37 |
| Insufficient Funds | 33 |
| Bank Timeout | 32 |
| Network Error | 21 |
| **Total** | **123** |

### 8.9 Platform and Device Analysis

The analysis compared product activity and unsuccessful events across different platforms and devices.

**Platform activity**

| Platform | Event Count |
|---|---:|
| Android | 6,240 |
| iOS | 2,172 |
| Web | 1,588 |
| **Total** | **10,000** |

**Unsuccessful events by platform**

| Platform | Unsuccessful Events | Unsuccessful Event Rate |
|---|---:|---:|
| Android | 181 | 2.90% |
| iOS | 59 | 2.72% |
| Web | 43 | 2.71% |

The unsuccessful event rate was calculated by dividing unsuccessful events on each platform by the total events recorded on that platform.

### 8.10 User Engagement Analysis

The analysis also examined differences in user activity across subscription plans, age groups, and geographical locations.

For subscription plans, average events per user were calculated to compare activity between Premium and Free users.

| Subscription Plan | Average Events per User |
|---|---:|
| Premium | 7.53 |
| Free | 7.39 |

The difference was relatively small and does not establish that a Premium subscription causes higher engagement.

The SQL analysis provided the quantitative foundation for the project's KPI calculations, findings, and Power BI dashboard.

## 9. Power BI Dashboard

Microsoft Power BI was used to develop an interactive dashboard presenting the key metrics, trends, and findings from the CareBridge Product Analytics project.

The dashboard was designed to help users understand product activity, evaluate engagement patterns, monitor booking and consultation performance, and identify operational issues.

The dashboard was organised into three pages, each focusing on a different area of product performance.

### 9.1 Dashboard Structure

The dashboard consists of three main pages:

| Dashboard Page | Focus |
|---|---|
| Executive Overview | Overall product activity, user engagement, and booking performance |
| User Behaviour and Engagement | User activity patterns across platforms, cities, age groups, and subscription plans |
| Operational Performance | Booking cancellations, payment failures, and unsuccessful events |

### 9.2 Page One: Executive Overview

The Executive Overview provides a summary of CareBridge's overall product performance.

**Key Performance Indicators (KPIs)**

| KPI | Value |
|---|---:|
| Total Users | 1,349 |
| Total Events | 10,000 |
| Booking Completion Events | 426 |
| Consultation Completion Events | 330 |
| Booking User Rate | 27.43% |
| Consultation User Rate | 21.65% |
| Unsuccessful Event Rate | 2.83% |

**Visualisations:**

- Overall user activity overview.
- Users by acquisition channel.
- Successful versus unsuccessful events.
- Booking and consultation completions by acquisition channel.
- Event date filter for examining activity across different periods.

### 9.3 Page Two: User Behaviour and Engagement

This page focuses on how users interact with the CareBridge application and how activity differs across user segments.

**Visualisations:**

- User activity trend over time.
- Engagement by platform.
- Average events per user by subscription plan.
- Activity by age group.
- Event distribution by platform.
- User activity by city.

The purpose is to identify differences in product activity across user groups and understand which platforms and geographical segments account for the highest levels of engagement.

### 9.4 Page Three: Operational Performance

The Operational Performance page focuses on unsuccessful activities, booking cancellations, and payment failures.

**Key Performance Indicators**

| KPI | Value |
|---|---:|
| Unsuccessful Events | 283 |
| Unsuccessful Event Rate | 2.83% |
| Booking Cancellations | 160 |
| Payment Failures | 123 |

**Visualisations:**

- Breakdown of operational issues.
- Booking cancellation reasons.
- Payment failure reasons.
- Unsuccessful event rate by platform.

This page provides a clearer view of the operational issues recorded in the dataset and highlights areas that may require further investigation.

## 10. Key Findings

The analysis of 10,000 CareBridge product events revealed several patterns in user engagement, booking activity, acquisition channels, and operational performance.

### 10.1 Overall Product Activity

- The dataset contained 10,000 product events generated by 1,349 distinct users.
- A total of 9,717 events were recorded as successful, while 283 were unsuccessful.
- This represents a successful event rate of 97.17% and an unsuccessful event rate of 2.83%.
- App opens (1,516), doctor profile views (1,276), and doctor searches (1,143) were the most frequently recorded events.

These figures show that users interacted with different areas of the application, particularly app access and doctor discovery.

### 10.2 Acquisition Channels and Booking Activity

The acquisition channel analysis showed differences in user volume and booking activity.

| Acquisition Channel | Total Users | Users with Completed Bookings | Booking User Rate |
|---|---:|---:|---:|
| Organic Search | 389 | 107 | 27.51% |
| Social Media | 324 | 87 | 26.85% |
| Paid Ads | 257 | 63 | 24.51% |
| Referral | 239 | 70 | 29.29% |
| App Store | 140 | 43 | 30.71% |

Key observations:

- Organic Search attracted the highest number of users, with 389 users.
- App Store users recorded the highest booking user rate at 30.71%.
- Referral followed with 29.29%.
- Paid Ads recorded the lowest booking user rate at 24.51%.

Although Organic Search attracted the most users, App Store had the highest proportion of users with completed bookings.

### 10.3 Booking and Consultation Activity

- 370 distinct users completed at least one booking.
- 292 distinct users completed at least one consultation.
- The booking user rate was 27.43%.
- The consultation user rate was 21.65%.
- The dataset recorded 426 booking completion events and 330 consultation completion events.

These figures describe user-level activity and event totals. They should not be interpreted as a validated sequential conversion funnel because the event records do not establish a perfectly ordered journey for every user.

### 10.4 Booking Cancellations

A total of 160 booking cancellation events were recorded.

| Cancellation Reason | Number of Events |
|---|---:|
| Payment Issue | 48 |
| User Changed Mind | 38 |
| Doctor Unavailable | 38 |
| Schedule Conflict | 36 |
| **Total** | **160** |

Payment issues were the most frequently recorded cancellation reason, accounting for 48 cancellation events.

### 10.5 Payment Failures

The analysis identified 123 payment failure events.

| Payment Failure Reason | Number of Events |
|---|---:|
| Card Declined | 37 |
| Insufficient Funds | 33 |
| Bank Timeout | 32 |
| Network Error | 21 |
| **Total** | **123** |

Card declines were the most frequently recorded payment failure reason, followed by insufficient funds and bank timeouts.

### 10.6 Platform and Device Activity

Android recorded the highest number of events across the platforms.

| Platform | Total Events | Unsuccessful Events | Unsuccessful Event Rate |
|---|---:|---:|---:|
| Android | 6,240 | 181 | 2.90% |
| iOS | 2,172 | 59 | 2.72% |
| Web | 1,588 | 43 | 2.71% |

Android accounted for the largest volume of activity and also recorded the highest unsuccessful event rate among the three platforms.

By device type, unsuccessful events were distributed as follows:

| Device Type | Unsuccessful Events |
|---|---:|
| Mobile | 217 |
| Desktop | 54 |
| Tablet | 12 |
| **Total** | **283** |

### 10.7 Engagement by Subscription Plan

The average number of events per user differed slightly between subscription plans.

| Subscription Plan | Average Events per User |
|---|---:|
| Premium | 7.53 |
| Free | 7.39 |

Premium users recorded a slightly higher average number of events per user than Free users. However, this descriptive difference does not establish that Premium subscription status causes higher engagement.

### 10.8 Summary of Key Observations

The analysis highlighted the following:

1. CareBridge recorded 10,000 events from 1,349 distinct users.
2. App opens, doctor profile views, and doctor searches were the most frequently recorded activities.
3. Organic Search attracted the highest number of users, while App Store users recorded the highest booking user rate.
4. Payment issues were the most frequently recorded booking cancellation reason.
5. Card declines were the most frequently recorded payment failure reason.
6. Android accounted for the highest event volume and had the highest unsuccessful event rate among the platforms.
7. Premium users recorded a slightly higher average number of events per user than Free users.

These findings provide a basis for the recommendations and further investigations.

## 11. Recommendations

Based on the findings from the CareBridge Product Analytics project, the following recommendations are proposed:

### 11.1 Evaluate Acquisition Channels Beyond User Volume

Organic Search attracted the highest number of users, while App Store users recorded the highest booking user rate.

**Recommendation:**
CareBridge should evaluate acquisition channels using both user acquisition volume and booking activity. This will help the product and marketing teams understand which channels attract users who are more likely to complete bookings.

### 11.2 Investigate Payment-Related Booking Cancellations

Payment issues were the most frequently recorded cancellation reason, accounting for 48 out of 160 cancellation events.

**Recommendation:**
The product and operations teams should investigate the payment-related cancellation journey to identify possible points of difficulty. This may include reviewing payment processing, payment status messages, and the experience users receive when a transaction fails.

### 11.3 Review Payment Failure Patterns

Card declines recorded the highest number of payment failures, followed by insufficient funds, bank timeouts, and network errors.

**Recommendation:**
CareBridge should investigate these failure categories separately to understand their underlying causes. The findings could help the team identify areas for payment experience improvements and better transaction support.

### 11.4 Monitor Platform Performance

Android recorded the highest number of events and the highest unsuccessful event rate among the three platforms analysed.

**Recommendation:**
The technical team should monitor unsuccessful events across Android, iOS, and Web. Further investigation should determine whether the higher Android failure volume reflects its larger activity volume or platform-specific issues.

### 11.5 Monitor Engagement Across Subscription Plans

Premium users recorded an average of 7.53 events per user, compared with 7.39 for Free users.

**Recommendation:**
CareBridge should continue monitoring engagement across subscription plans to understand how users interact with available features. Further analysis could examine which specific features contribute to activity among each group.

### 11.6 Investigate User Journey and Date Inconsistencies

The data-quality assessment identified 4,657 records where the signup date was later than the event date.

**Recommendation:**
These records should be investigated before drawing conclusions from signup-related timelines or user journey analysis. The team should establish whether the inconsistencies are caused by the synthetic dataset, date-entry issues, or another data-generation process.

### 11.7 Establish Continuous Product Performance Monitoring

The analysis identified useful indicators for monitoring user activity, booking performance, consultations, and operational issues.

**Recommendation:**
CareBridge should use the dashboard KPIs as a starting point for regular product performance monitoring. Tracking these indicators over time can help identify changes that require further investigation.

## 12. Project Limitations

Although the CareBridge Product Analytics project provided useful insights into user behaviour and product performance, several limitations should be considered when interpreting the results.

### 12.1 Synthetic Dataset

The analysis used a synthetic dataset containing 10,000 product event records. The dataset was created for practice and does not represent verified activity from a real digital health platform.

Therefore, the findings should not be treated as actual customer behaviour or operational performance.

### 12.2 Event-Level Data Structure

Each row represents an individual product event rather than a complete user journey.

A user can generate multiple events, meaning event counts and distinct user counts measure different things. This limits the ability to reconstruct every user's complete journey.

### 12.3 Incomplete Event Sequencing

The event records do not establish a perfectly ordered journey for every user.

Consequently, booking and consultation user rates describe users who recorded those activities, but they should not be interpreted as validated sequential funnel conversion rates.

### 12.4 Summary

These limitations mean that the findings should be interpreted as insights from a structured analytical exercise rather than definitive evidence of real-world digital health platform performance. Further analysis using validated production data and additional operational information would be necessary to confirm the observations.

## 13. Conclusion

The CareBridge Product Analytics project explored user behaviour, product engagement, acquisition channels, booking activity, and operational performance using 10,000 synthetic product event records.

The analysis followed a structured workflow, beginning with dataset inspection and data preparation in Microsoft Excel and Power Query, followed by SQL analysis in MySQL and dashboard reporting in Microsoft Power BI.

The project identified several important patterns. Organic Search attracted the highest number of users, while App Store users recorded the highest booking user rate. Payment issues were the most frequently recorded booking cancellation reason, and card declines accounted for the largest number of payment failure events. The analysis also revealed differences in activity and unsuccessful event rates across platforms.

Beyond the findings, the project provided practical experience in working with event-level data, assessing data quality, writing SQL queries, calculating product metrics, and presenting analytical results through interactive visual reporting.

The project demonstrates how data analysis can help digital health products understand user interactions, monitor performance, identify areas requiring investigation, and support evidence-based product decisions.

Although the dataset is synthetic and has some limitations, the project provides a practical demonstration of the analytical process involved in turning raw product event data into meaningful findings and recommendations.

## 14. Project Structure and Repository Navigation

The CareBridge Product Analytics repository is organised to make the project files accessible and easy to navigate.

The repository contains the project documentation, dataset, data preparation workbook, SQL analysis, and Power BI dashboard.

###  Repository Structure

```text
CareBridge-Product-Analytics/
│
├── README.md
│
├── Dataset/
│   └── carebridge_dataset.csv
│
├── Excel/
│   └── CareBridge_Data_Analysis.xlsx
│
├── SQL/
│   └── CareBridge_SQL_Analysis.sql
│
├── Power_BI/
│   └── CareBridge_Dashboard.pbix
│
└── Documentation/
    └── Data_Quality_Assessment.md
```

### Folder Descriptions

| Folder/File | Description |
|---|---|
| README.md | Provides an overview of the project, methodology, findings, and recommendations. |
| Dataset | Contains the dataset used for the analysis. |
| Excel | Contains the Excel workbook used for dataset inspection and preparation. |
| SQL | Contains SQL queries used for database analysis and metric calculations. |
| Power_BI | Contains the Power BI dashboard file. |
| Documentation | Contains supporting project documentation and data-quality notes. |

### Repository Navigation

Visitors can navigate through the repository to review the project workflow:

1. **Dataset:** Explore the original event records.
2. **Excel:** Review the initial data inspection and preparation.
3. **SQL:** Examine the queries used to analyse product activity and calculate metrics.
4. **Power BI:** Explore the dashboard and its visual reports.
5. **Documentation:** Review additional notes on data quality and project methodology.
