-- creating database
CREATE DATABASE carebridge;
USE carebridge;

-- modifying tables 
ALTER TABLE bbcarebridge_event
MODIFY event_date VARCHAR(30),
MODIFY signup_date VARCHAR(30);

-- check for total record
SELECT COUNT(*) AS total_record
FROM bbcarebridge_event;

DESCRIBE bbcarebridge_event;

-- data qulity check for missing values 
SELECT 
	COUNT(*) AS total_records,
	COUNT(Event_Id) AS event_id_present,
    COUNT(user_id) AS user_id_present,
    COUNT(session_id) AS session_id_present,
    COUNT(event_name) AS event_name_present
FROM bbcarebridge_event;

-- check whether event_id is unique
SELECT
	COUNT(*) AS total_rows,
    COUNT(DISTINCT Event_Id) AS unique_identifier
FROM bbcarebridge_event;

-- check for duplicate users
SELECT
	COUNT(*) AS total_records,
    COUNT(DISTINCT user_id) AS unique_identifier
FROM bbcarebridge_event;

-- top 10 users with higest number of recorded events
SELECT user_id,
	COUNT(*) AS event_count
FROM bbcarebridge_event
GROUP BY user_id
ORDER BY event_count DESC
LIMIT 10;

-- unique users per acquisition channel
SELECT acquisition_channel,
	COUNT(DISTINCT user_id) AS Unique_User
FROM bbcarebridge_event
GROUP BY acquisition_channel
ORDER BY Unique_User DESC; 

-- comparing acquisition channel by booking completion
SELECT acquisition_channel,
	COUNT(DISTINCT user_id) AS user_completed_booking
FROM bbcarebridge_event
WHERE event_name = "booking_completed"
GROUP BY acquisition_channel
ORDER BY user_completed_booking DESC;

-- booking completion activity rate by acquisition channel
SELECT acquisition_channel,
	COUNT(DISTINCT user_id) AS total_users,
    COUNT(DISTINCT CASE WHEN event_name ='booking_completed' THEN user_id END) AS users_with_booking_completion,
    ROUND(COUNT(DISTINCT CASE WHEN event_name ='booking_completed' THEN user_id END)* 100.0/
		COUNT(DISTINCT user_id), 2) AS booking_completion_activity_rate
FROM bbcarebridge_event
GROUP BY acquisition_channel
ORDER BY booking_completion_activity_rate DESC;

-- consultation completion by acquisition channel
SELECT acquisition_channel,
	COUNT(DISTINCT user_id) AS user_completed_consultation
FROM bbcarebridge_event
WHERE event_name = "consultation_completed"
GROUP BY acquisition_channel
ORDER BY user_completed_consultation DESC;

-- compare acquisition channel by platform
SELECT acquisition_channel,
platform,
	COUNT(DISTINCT user_id) AS unique_user
FROM bbcarebridge_event
GROUP BY acquisition_channel,
platform
ORDER BY acquisition_channel,
 unique_user DESC;
 
 -- acquisition channel with high premium subscriber
 SELECT acquisition_channel,
	COUNT(DISTINCT user_id) AS premuim_subscribers
FROM bbcarebridge_event
WHERE user_plan = 'premium'
GROUP BY acquisition_channel
ORDER BY premuim_subscribers DESC;

-- premium subscription rate%
SELECT acquisition_channel,
	COUNT(DISTINCT user_id) AS total_users,
    COUNT(DISTINCT CASE WHEN user_plan ='premium'THEN user_id END) AS premium_subscribers,
	ROUND(COUNT(DISTINCT CASE WHEN user_plan ='premium'THEN user_id END)* 100.0/
		COUNT(DISTINCT user_id), 2) AS premuim_subscriber_rate
FROM bbcarebridge_event
GROUP BY acquisition_channel
ORDER BY premuim_subscriber_rate DESC;

-- analyse registration activity by age group
SELECT age_band,
	COUNT(DISTINCT user_id) AS total_users,
    COUNT(DISTINCT CASE WHEN event_name = 'Sign_Up_Started'THEN user_id END) AS user_started_registration,
	COUNT(DISTINCT CASE WHEN event_name = 'Sign_Up_Completed' THEN user_id END) AS user_completed_registration
FROM bbcarebridge_event
GROUP BY age_band
ORDER BY age_band DESC;

-- age group with unsuccessful event
SELECT age_band,
	COUNT(DISTINCT user_id) AS total_users,
    COUNT(*) AS total_events,
    SUM(CASE WHEN event_success ='FALSE'THEN 1 ELSE 0 END) AS unsuccessful_event
FROM bbcarebridge_event
GROUP BY age_band
ORDER BY unsuccessful_event DESC;

--  activities contribute to  unsuccessful event
SELECT event_name,
    COUNT(*) AS unsuccessful_event_count
FROM bbcarebridge_event
WHERE event_success ='FALSE'
GROUP BY event_name
ORDER BY unsuccessful_event_count DESC;

-- investigate why bookings cancelled and payments failing
SELECT event_name,
		failure_reason,
    COUNT(*) AS failure_count
FROM bbcarebridge_event
WHERE event_success ='FALSE'
GROUP BY event_name,
		failure_reason
ORDER BY event_name,
		failure_count DESC;
        
-- does unsuccessful event rate differ between users platform
SELECT
    platform,
	COUNT(*) AS total_events,
	SUM(CASE WHEN  event_success = 'FALSE' THEN 1 ELSE 0 END) AS unsuccessful_events,
	ROUND(SUM(CASE WHEN event_success = 'FALSE' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2)  AS unsuccessful_event_rate
FROM bbcarebridge_event
GROUP BY platform
ORDER BY unsuccessful_event_rate DESC;

-- unsuccessful event types by platform
SELECT
    platform,
    event_name,
    COUNT(*) AS unsuccessful_events
FROM bbcarebridge_event
WHERE event_success = 'FALSE'
GROUP BY platform, event_name
ORDER BY platform, unsuccessful_events DESC;

-- booking cancellation by platforms
SELECT
    platform,
	COUNT(DISTINCT user_id) AS total_users,
	COUNT(DISTINCT CASE WHEN event_name = 'Booking_Cancelled'THEN user_id END) AS users_with_cancellations,
	ROUND(COUNT(DISTINCT CASE WHEN event_name = 'Booking_Cancelled'THEN user_id END) * 100.0 /
	COUNT(DISTINCT user_id), 2) AS cancellation_activity_rate
FROM bbcarebridge_event
GROUP BY platform
ORDER BY cancellation_activity_rate DESC;

-- payment failure by platform and payment method
SELECT
    platform,
    payment_method,
    COUNT(*) AS payment_failures
FROM bbcarebridge_event
WHERE event_name = 'Payment_Failed'
GROUP BY platform, payment_method
ORDER BY platform, payment_failures DESC;

-- investigate feature engagement
SELECT
    feature_area,
    COUNT(*) AS total_events,
    COUNT(DISTINCT user_id) AS unique_users
FROM bbcarebridge_event
GROUP BY feature_area
ORDER BY total_events DESC;

-- feature engagement by subscription plan
SELECT
    user_plan,
    feature_area,
    COUNT(*) AS total_events,
    COUNT(DISTINCT user_id) AS unique_users
FROM bbcarebridge_event
GROUP BY user_plan, feature_area
ORDER BY user_plan, total_events DESC;

SELECT
	event_name,
	COUNT(*) AS total_events,
    COUNT(DISTINCT user_id) AS total_unique_users,
    MIN(event_timestamp) AS first_recoreded_event,
    MAX(event_timestamp) AS last_recorded_event
FROM bbcarebridge_event
WHERE event_name IN (
	'search_doctor',
    'view_doctor_profile',
    'start_booking',
    'start_consultation',
    'booking_completed',
    'consultation_completed'
)
GROUP BY event_name
ORDER BY MIN(event_timestamp);

SELECT
	'Booking' AS journey,
    COUNT(DISTINCT c.user_id) AS users_with_completion,
	COUNT(DISTINCT CASE WHEN EXISTS (
            SELECT 1
            FROM bbcarebridge_event s
            WHERE s.user_id = c.user_id
              AND s.event_name = 'start_booking'
              AND s.event_timestamp < c.event_timestamp)
        THEN c.user_id END) AS users_with_start_before_completion,
	COUNT(DISTINCT CASE
        WHEN NOT EXISTS (
            SELECT 1
            FROM bbcarebridge_event s
            WHERE s.user_id = c.user_id
              AND s.event_name = 'start_booking'
              AND s.event_timestamp < c.event_timestamp)
        THEN c.user_id END) AS users_without_recorded_prior_start
FROM bbcarebridge_event c
WHERE c.event_name = 'booking_completed'
UNION ALL
SELECT
'Consultation',
    COUNT(DISTINCT c.user_id),
	COUNT(DISTINCT CASE WHEN EXISTS (
            SELECT 1
            FROM bbcarebridge_event s
            WHERE s.user_id = c.user_id
              AND s.event_name = 'start_consultation'
              AND s.event_timestamp < c.event_timestamp)
        THEN c.user_id END),
	COUNT(DISTINCT CASE WHEN NOT EXISTS (
            SELECT 1
            FROM bbcarebridge_event s
            WHERE s.user_id = c.user_id
              AND s.event_name = 'start_consultation'
              AND s.event_timestamp < c.event_timestamp)
        THEN c.user_id END)
FROM bbcarebridge_event c
WHERE c.event_name = 'consultation_completed';