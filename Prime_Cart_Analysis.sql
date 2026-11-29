-- =====================================================================
-- Amazon Prime Cart Abandonment - SQL queries (SQLite syntax)
-- Table: cart_sessions  (import cleaned_sessions.csv in DB Browser for SQLite:
--        File > Import > Table from CSV file, name the table cart_sessions)
-- Key columns: Items_in_Cart, Drop_off_Stage, Total_Cart_Value,
--              Value_Flag ('OK' / 'Outlier' / 'Missing'), Duration_Flag, Stage_Order
-- Rules: cart abandonment = abandoned carts / CART sessions (Items_in_Cart > 0)
--        value KPIs use Value_Flag = 'OK' only (same as the Excel file)
-- =====================================================================

-- Q1. Overall conversion rate (Success sessions / all sessions)
SELECT
    COUNT(*) AS total_sessions,
    SUM(CASE WHEN Drop_off_Stage = 'Success' THEN 1 ELSE 0 END) AS purchases,
    ROUND(100.0 * SUM(CASE WHEN Drop_off_Stage = 'Success' THEN 1 ELSE 0 END) / COUNT(*), 1) AS conversion_pct
FROM cart_sessions;

-- Q2. Sessions ending at each stage, in FUNNEL order (not alphabetical)
SELECT Drop_off_Stage, Stage_Order, COUNT(*) AS sessions_ending_here
FROM cart_sessions
GROUP BY Drop_off_Stage, Stage_Order
ORDER BY Stage_Order;

-- Q2b. Funnel drop-off rate per stage = sessions ending at stage / sessions that reached it
SELECT
    s.Drop_off_Stage AS stage,
    s.Stage_Order,
    COUNT(*) AS ending_here,
    (SELECT COUNT(*) FROM cart_sessions c WHERE c.Stage_Order >= s.Stage_Order) AS reached_stage,
    ROUND(100.0 * COUNT(*) /
         (SELECT COUNT(*) FROM cart_sessions c WHERE c.Stage_Order >= s.Stage_Order), 1) AS dropoff_pct
FROM cart_sessions s
WHERE s.Drop_off_Stage <> 'Success'
GROUP BY s.Drop_off_Stage, s.Stage_Order
ORDER BY s.Stage_Order;

-- Q3. Cart abandonment rate by Prime status (PRIMARY KPI)
SELECT
    Prime_Member_Status,
    COUNT(*) AS cart_sessions,
    SUM(CASE WHEN Drop_off_Stage <> 'Success' THEN 1 ELSE 0 END) AS abandoned,
    ROUND(100.0 * SUM(CASE WHEN Drop_off_Stage <> 'Success' THEN 1 ELSE 0 END) / COUNT(*), 1) AS abandonment_pct
FROM cart_sessions
WHERE Items_in_Cart > 0
GROUP BY Prime_Member_Status;

-- Q3b. Same by Device_Type
SELECT
    Device_Type,
    COUNT(*) AS cart_sessions,
    SUM(CASE WHEN Drop_off_Stage <> 'Success' THEN 1 ELSE 0 END) AS abandoned,
    ROUND(100.0 * SUM(CASE WHEN Drop_off_Stage <> 'Success' THEN 1 ELSE 0 END) / COUNT(*), 1) AS abandonment_pct
FROM cart_sessions
WHERE Items_in_Cart > 0
GROUP BY Device_Type
ORDER BY abandonment_pct DESC;

-- Q3c. Same by Traffic_Source
SELECT
    Traffic_Source,
    COUNT(*) AS cart_sessions,
    SUM(CASE WHEN Drop_off_Stage <> 'Success' THEN 1 ELSE 0 END) AS abandoned,
    ROUND(100.0 * SUM(CASE WHEN Drop_off_Stage <> 'Success' THEN 1 ELSE 0 END) / COUNT(*), 1) AS abandonment_pct
FROM cart_sessions
WHERE Items_in_Cart > 0
GROUP BY Traffic_Source
ORDER BY abandonment_pct DESC;

-- Q3d. Prime vs Non-Prime by Device (Chart 2 data)
SELECT
    Device_Type,
    Prime_Member_Status,
    COUNT(*) AS cart_sessions,
    ROUND(100.0 * SUM(CASE WHEN Drop_off_Stage <> 'Success' THEN 1 ELSE 0 END) / COUNT(*), 1) AS abandonment_pct
FROM cart_sessions
WHERE Items_in_Cart > 0
  AND Prime_Member_Status IN ('Prime', 'Non-Prime')
  AND Device_Type <> 'Unknown'
GROUP BY Device_Type, Prime_Member_Status
ORDER BY Device_Type, Prime_Member_Status;

-- Q4. Revenue at risk by traffic source (abandoned carts with a valid value only)
SELECT
    Traffic_Source,
    COUNT(*) AS abandoned_carts,
    ROUND(SUM(Total_Cart_Value), 2) AS revenue_at_risk,
    ROUND(AVG(Total_Cart_Value), 2) AS avg_abandoned_cart
FROM cart_sessions
WHERE Items_in_Cart > 0
  AND Drop_off_Stage <> 'Success'
  AND Value_Flag = 'OK'          -- excludes missing, negative, > $1000 and > 20-item carts
GROUP BY Traffic_Source
ORDER BY revenue_at_risk DESC;

-- Q4b. Headline: total revenue at risk and average abandoned cart
SELECT
    COUNT(*) AS abandoned_carts_counted,
    ROUND(SUM(Total_Cart_Value), 2) AS revenue_at_risk,
    ROUND(AVG(Total_Cart_Value), 2) AS avg_abandoned_cart_value
FROM cart_sessions
WHERE Items_in_Cart > 0 AND Drop_off_Stage <> 'Success' AND Value_Flag = 'OK';

-- Q5. Customer segments
-- NOTE: abandoned carts whose value is missing/outlier are kept in their own group,
-- otherwise a NULL value would wrongly fall into 'High-Value' and a negative into 'Low-Value'.
SELECT
    CASE
        WHEN Items_in_Cart = 0 THEN 'Browsers'
        WHEN Drop_off_Stage = 'Success' THEN 'Purchasers'
        WHEN Value_Flag <> 'OK' THEN 'Abandoned - Value Excluded'
        WHEN Total_Cart_Value < 50 THEN 'Low-Value Abandoners'
        WHEN Total_Cart_Value < 150 THEN 'Mid-Value Abandoners'
        ELSE 'High-Value Abandoners'
    END AS segment,
    COUNT(*) AS sessions,
    ROUND(SUM(CASE WHEN Value_Flag = 'OK' THEN Total_Cart_Value ELSE 0 END), 2) AS total_value
FROM cart_sessions
GROUP BY segment
ORDER BY sessions DESC;

-- Q6. Checkout + Payment abandonment (sessions ending at Checkout/Payment / sessions reaching Checkout)
SELECT
    SUM(CASE WHEN Drop_off_Stage IN ('Checkout','Payment') THEN 1 ELSE 0 END) AS ended_checkout_or_payment,
    SUM(CASE WHEN Stage_Order >= 4 THEN 1 ELSE 0 END) AS reached_checkout,
    ROUND(100.0 * SUM(CASE WHEN Drop_off_Stage IN ('Checkout','Payment') THEN 1 ELSE 0 END)
          / SUM(CASE WHEN Stage_Order >= 4 THEN 1 ELSE 0 END), 1) AS checkout_payment_abandon_pct
FROM cart_sessions;

-- Q7. Average session duration: Success vs Abandoned (outlier/blank durations excluded)
SELECT
    CASE WHEN Drop_off_Stage = 'Success' THEN 'Success' ELSE 'Abandoned' END AS outcome,
    ROUND(AVG(Session_Duration_Mins), 1) AS avg_minutes
FROM cart_sessions
WHERE Items_in_Cart > 0 AND Duration_Flag = 'OK'
GROUP BY outcome;
