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
