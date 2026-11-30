-- DATABASE SCHEMA REFERENCE
-- Run the notebook to populate the database.

-- CREATE TABLE "portfolio_kpis" (
-- "KPI" TEXT,
--   "Value" REAL
-- );
-- CREATE TABLE "model_performance" (
-- "Evaluation_Scenario" TEXT,
--   "Applications" INTEGER,
--   "Threshold" REAL,
--   "Accuracy" REAL,
--   "Precision" REAL,
--   "Recall" REAL,
--   "F1_Score" REAL,
--   "F2_Score" REAL,
--   "Specificity" REAL,
--   "Balanced_Accuracy" REAL,
--   "ROC_AUC" REAL,
--   "Average_Precision" REAL,
--   "TN" INTEGER,
--   "FP" INTEGER,
--   "FN" INTEGER,
--   "TP" INTEGER,
--   "Flagged_Applications" INTEGER,
--   "Flagged_Percentage" REAL,
--   "False_Positive_Rate" REAL,
--   "False_Negative_Rate" REAL,
--   "Positive_Prevalence" REAL
-- );
-- CREATE TABLE "model_business_impact" (
-- "Business_Metric" TEXT,
--   "Default_0.50" INTEGER,
--   "Selected_0.68" INTEGER,
--   "Absolute_Change" INTEGER,
--   "Percentage_Change" REAL
-- );
-- CREATE TABLE "banking_recommendations" (
-- "Analysis_Area" TEXT,
--   "Recommendation" TEXT
-- );
-- CREATE TABLE "model_limitations" (
-- "Limitation" TEXT,
--   "Description" TEXT
-- );
-- CREATE TABLE "loan_applications" (
-- "SK_ID_CURR" INTEGER NOT NULL PRIMARY KEY CHECK (TYPEOF("SK_ID_CURR") = 'integer'),
-- "TARGET" INTEGER NOT NULL CHECK (TYPEOF("TARGET") = 'integer' AND "TARGET" IN (0, 1)),
-- "NAME_CONTRACT_TYPE" TEXT,
-- "CODE_GENDER" TEXT,
-- "FLAG_OWN_CAR" TEXT,
-- "FLAG_OWN_REALTY" TEXT,
-- "CNT_CHILDREN" INTEGER,
-- "AMT_INCOME_TOTAL" REAL,
-- "AMT_CREDIT" REAL,
-- "AMT_ANNUITY" REAL,
-- "AMT_GOODS_PRICE" REAL,
-- "NAME_TYPE_SUITE" TEXT,
-- "NAME_INCOME_TYPE" TEXT,
-- "NAME_EDUCATION_TYPE" TEXT,
-- "NAME_FAMILY_STATUS" TEXT,
-- "NAME_HOUSING_TYPE" TEXT,
-- "REGION_POPULATION_RELATIVE" REAL,
-- "DAYS_BIRTH" INTEGER,
-- "DAYS_EMPLOYED" INTEGER,
-- "DAYS_REGISTRATION" REAL,
-- "DAYS_ID_PUBLISH" INTEGER,
-- "OWN_CAR_AGE" REAL,
-- "FLAG_MOBIL" INTEGER,
-- "FLAG_EMP_PHONE" INTEGER,
-- "FLAG_WORK_PHONE" INTEGER,
-- "FLAG_CONT_MOBILE" INTEGER,
-- "FLAG_PHONE" INTEGER,
-- "FLAG_EMAIL" INTEGER,
-- "OCCUPATION_TYPE" TEXT,
-- "CNT_FAM_MEMBERS" REAL,
-- "REGION_RATING_CLIENT" INTEGER,
-- "REGION_RATING_CLIENT_W_CITY" INTEGER,
-- "WEEKDAY_APPR_PROCESS_START" TEXT,
-- "HOUR_APPR_PROCESS_START" INTEGER,
-- "REG_REGION_NOT_LIVE_REGION" INTEGER,
-- "REG_REGION_NOT_WORK_REGION" INTEGER,
-- "LIVE_REGION_NOT_WORK_REGION" INTEGER,
-- "REG_CITY_NOT_LIVE_CITY" INTEGER,
-- "REG_CITY_NOT_WORK_CITY" INTEGER,
-- "LIVE_CITY_NOT_WORK_CITY" INTEGER,
-- "ORGANIZATION_TYPE" TEXT,
-- "EXT_SOURCE_1" REAL,
-- "EXT_SOURCE_2" REAL,
-- "EXT_SOURCE_3" REAL,
-- "APARTMENTS_AVG" REAL,
-- "BASEMENTAREA_AVG" REAL,
-- "YEARS_BEGINEXPLUATATION_AVG" REAL,
-- "YEARS_BUILD_AVG" REAL,
-- "COMMONAREA_AVG" REAL,
-- "ELEVATORS_AVG" REAL,
-- "ENTRANCES_AVG" REAL,
-- "FLOORSMAX_AVG" REAL,
-- "FLOORSMIN_AVG" REAL,
-- "LANDAREA_AVG" REAL,
-- "LIVINGAPARTMENTS_AVG" REAL,
-- "LIVINGAREA_AVG" REAL,
-- "NONLIVINGAPARTMENTS_AVG" REAL,
-- "NONLIVINGAREA_AVG" REAL,
-- "APARTMENTS_MODE" REAL,
-- "BASEMENTAREA_MODE" REAL,
-- "YEARS_BEGINEXPLUATATION_MODE" REAL,
-- "YEARS_BUILD_MODE" REAL,
-- "COMMONAREA_MODE" REAL,
-- "ELEVATORS_MODE" REAL,
-- "ENTRANCES_MODE" REAL,
-- "FLOORSMAX_MODE" REAL,
-- "FLOORSMIN_MODE" REAL,
-- "LANDAREA_MODE" REAL,
-- "LIVINGAPARTMENTS_MODE" REAL,
-- "LIVINGAREA_MODE" REAL,
-- "NONLIVINGAPARTMENTS_MODE" REAL,
-- "NONLIVINGAREA_MODE" REAL,
-- "APARTMENTS_MEDI" REAL,
-- "BASEMENTAREA_MEDI" REAL,
-- "YEARS_BEGINEXPLUATATION_MEDI" REAL,
-- "YEARS_BUILD_MEDI" REAL,
-- "COMMONAREA_MEDI" REAL,
-- "ELEVATORS_MEDI" REAL,
-- "ENTRANCES_MEDI" REAL,
-- "FLOORSMAX_MEDI" REAL,
-- "FLOORSMIN_MEDI" REAL,
-- "LANDAREA_MEDI" REAL,
-- "LIVINGAPARTMENTS_MEDI" REAL,
-- "LIVINGAREA_MEDI" REAL,
-- "NONLIVINGAPARTMENTS_MEDI" REAL,
-- "NONLIVINGAREA_MEDI" REAL,
-- "FONDKAPREMONT_MODE" TEXT,
-- "HOUSETYPE_MODE" TEXT,
-- "TOTALAREA_MODE" REAL,
-- "WALLSMATERIAL_MODE" TEXT,
-- "EMERGENCYSTATE_MODE" TEXT,
-- "OBS_30_CNT_SOCIAL_CIRCLE" REAL,
-- "DEF_30_CNT_SOCIAL_CIRCLE" REAL,
-- "OBS_60_CNT_SOCIAL_CIRCLE" REAL,
-- "DEF_60_CNT_SOCIAL_CIRCLE" REAL,
-- "DAYS_LAST_PHONE_CHANGE" REAL,
-- "FLAG_DOCUMENT_2" INTEGER,
-- "FLAG_DOCUMENT_3" INTEGER,
-- "FLAG_DOCUMENT_4" INTEGER,
-- "FLAG_DOCUMENT_5" INTEGER,
-- "FLAG_DOCUMENT_6" INTEGER,
-- "FLAG_DOCUMENT_7" INTEGER,
-- "FLAG_DOCUMENT_8" INTEGER,
-- "FLAG_DOCUMENT_9" INTEGER,
-- "FLAG_DOCUMENT_10" INTEGER,
-- "FLAG_DOCUMENT_11" INTEGER,
-- "FLAG_DOCUMENT_12" INTEGER,
-- "FLAG_DOCUMENT_13" INTEGER,
-- "FLAG_DOCUMENT_14" INTEGER,
-- "FLAG_DOCUMENT_15" INTEGER,
-- "FLAG_DOCUMENT_16" INTEGER,
-- "FLAG_DOCUMENT_17" INTEGER,
-- "FLAG_DOCUMENT_18" INTEGER,
-- "FLAG_DOCUMENT_19" INTEGER,
-- "FLAG_DOCUMENT_20" INTEGER,
-- "FLAG_DOCUMENT_21" INTEGER,
-- "AMT_REQ_CREDIT_BUREAU_HOUR" REAL,
-- "AMT_REQ_CREDIT_BUREAU_DAY" REAL,
-- "AMT_REQ_CREDIT_BUREAU_WEEK" REAL,
-- "AMT_REQ_CREDIT_BUREAU_MON" REAL,
-- "AMT_REQ_CREDIT_BUREAU_QRT" REAL,
-- "AMT_REQ_CREDIT_BUREAU_YEAR" REAL,
-- "AGE_YEARS" REAL,
-- "AGE_GROUP" TEXT,
-- "INCOME_GROUP" TEXT,
-- "CREDIT_GROUP" TEXT,
-- "ANNUITY_INCOME_RATIO" REAL,
-- "ANNUITY_GROUP" TEXT,
-- "EMPLOYMENT_STATUS" TEXT
-- ) WITHOUT ROWID;
-- CREATE INDEX idx_loan_credit
--         ON loan_applications (AMT_CREDIT);
-- CREATE INDEX idx_loan_income_target
--         ON loan_applications
--         (NAME_INCOME_TYPE, TARGET);
-- CREATE INDEX idx_loan_contract_target
--         ON loan_applications
--         (NAME_CONTRACT_TYPE, TARGET);
-- CREATE VIEW vw_portfolio_summary AS
-- SELECT
--     COUNT(*) AS Total_Applications,
--     SUM(TARGET) AS Difficulty_Cases,
--     ROUND(AVG(TARGET)*100, 2) AS Difficulty_Rate_Pct,
--     ROUND(SUM(AMT_CREDIT), 2) AS Total_Credit,
--     ROUND(AVG(AMT_CREDIT), 2) AS Avg_Credit,
--     ROUND(AVG(AMT_INCOME_TOTAL), 2) AS Avg_Income
-- FROM loan_applications;
-- CREATE VIEW vw_income_segment AS
-- SELECT
--     NAME_INCOME_TYPE AS Income_Type,
--     COUNT(*) AS Applications,
--     SUM(TARGET) AS Difficulty_Cases,
--     ROUND(AVG(TARGET)*100, 2) AS Difficulty_Rate_Pct,
--     ROUND(AVG(AMT_CREDIT), 2) AS Avg_Credit
-- FROM loan_applications
-- GROUP BY NAME_INCOME_TYPE;


-- BANKING LOAN RISK ANALYSIS
-- SQLite Business Analytics
-- TARGET = 1: Repayment difficulty recorded

-- 1. Portfolio KPIs
SELECT
    COUNT(*) AS Total_Applications,
    SUM(TARGET) AS Difficulty_Cases,
    ROUND(100.0 * AVG(TARGET), 2) AS Difficulty_Rate,
    SUM(AMT_CREDIT) AS Total_Credit,
    AVG(AMT_CREDIT) AS Average_Credit,
    AVG(AMT_INCOME_TOTAL) AS Average_Income
FROM loan_applications;

-- 2. Loan Type Analysis
SELECT
    NAME_CONTRACT_TYPE,
    COUNT(*) AS Applications,
    SUM(TARGET) AS Difficulty_Cases,
    ROUND(100.0 * AVG(TARGET), 2) AS Difficulty_Rate
FROM loan_applications
GROUP BY NAME_CONTRACT_TYPE;

-- 3. Income Type Analysis
SELECT
    NAME_INCOME_TYPE,
    COUNT(*) AS Applications,
    SUM(TARGET) AS Difficulty_Cases,
    ROUND(100.0 * AVG(TARGET), 2) AS Difficulty_Rate
FROM loan_applications
GROUP BY NAME_INCOME_TYPE
ORDER BY Difficulty_Rate DESC;

-- 4. Age Group Analysis
SELECT
    AGE_GROUP,
    COUNT(*) AS Applications,
    ROUND(100.0 * AVG(TARGET), 2) AS Difficulty_Rate
FROM loan_applications
GROUP BY AGE_GROUP;

-- 5. Education Analysis
SELECT
    NAME_EDUCATION_TYPE,
    COUNT(*) AS Applications,
    ROUND(100.0 * AVG(TARGET), 2) AS Difficulty_Rate
FROM loan_applications
GROUP BY NAME_EDUCATION_TYPE
ORDER BY Difficulty_Rate DESC;

-- 6. Employment Analysis
SELECT
    EMPLOYMENT_STATUS,
    COUNT(*) AS Applications,
    ROUND(100.0 * AVG(TARGET), 2) AS Difficulty_Rate
FROM loan_applications
GROUP BY EMPLOYMENT_STATUS;

-- 7. Credit Amount Segmentation
WITH credit_segments AS (
    SELECT *,
        CASE
            WHEN AMT_CREDIT < 250000 THEN 'Below 250K'
            WHEN AMT_CREDIT < 500000 THEN '250K-500K'
            WHEN AMT_CREDIT < 1000000 THEN '500K-1M'
            ELSE '1M+'
        END AS Credit_Segment
    FROM loan_applications
)
SELECT
    Credit_Segment,
    COUNT(*) AS Applications,
    SUM(TARGET) AS Difficulty_Cases,
    ROUND(100.0 * AVG(TARGET), 2) AS Difficulty_Rate
FROM credit_segments
GROUP BY Credit_Segment;

-- 8. Income Segment Ranking
WITH segments AS (
    SELECT
        NAME_INCOME_TYPE,
        COUNT(*) AS Applications,
        AVG(TARGET) * 100 AS Difficulty_Rate
    FROM loan_applications
    GROUP BY NAME_INCOME_TYPE
    HAVING COUNT(*) >= 1000
)
SELECT *,
    DENSE_RANK() OVER (
        ORDER BY Difficulty_Rate DESC
    ) AS Segment_Rank
FROM segments;

-- 9. ML Performance
SELECT * FROM model_performance;

-- 10. Model Business Impact
SELECT * FROM model_business_impact;

-- 11. Banking Recommendations
SELECT * FROM banking_recommendations;

-- 12. Model Limitations
SELECT * FROM model_limitations;

-- 13. Data Quality Validation
SELECT
    COUNT(*) AS Total_Applications,
    COUNT(DISTINCT SK_ID_CURR) AS Unique_Applications,
    SUM(TARGET) AS Difficulty_Cases
FROM loan_applications;

PRAGMA integrity_check;
