DROP TABLE IF EXISTS churn;
CREATE TABLE churn (
    customerID varchar(100) PRIMARY KEY,
    Gender varchar(100),
    SeniorCitizen int, 
    Partner varchar(100),
    Dependents varchar(100),
    tenure int,
    PhoneService varchar(200),
    MultipleLines varchar(200),
    InternetService varchar(300),
    OnlineSecurity varchar(300),
    OnlineBackup varchar(300),
    DeviceProtection varchar(300),
    TechSupport varchar(300),
    StreamingTV varchar(300),
    StreamingMovies varchar(300),
    Contract varchar(300),
    PaperlessBilling varchar(100),
    PaymentMethod varchar(500),
    MonthlyCharges float,
    TotalCharges float,
    Churn varchar(100) 
);
COPY churn(
    customerid,
    gender,
    seniorcitizen,
    partner,
    dependents,
    tenure,
    phoneservice,
    multiplelines,
    internetservice,
    onlinesecurity,
    onlinebackup,
    deviceprotection,
    techsupport,
    streamingtv,
    streamingmovies,
    contract,
    paperlessbilling,
    paymentmethod,
    monthlycharges,
    totalcharges,
    churn
)
FROM 'F:\churn project\churn.csv'
WITH (
    FORMAT CSV,
    HEADER,
    DELIMITER ',',
    NULL ' '
);
DROP TABLE IF EXISTS CHURN_CLEAN;
SELECT * FROM churn LIMIT 5;
CREATE TABLE CHURN_CLEAN AS
SELECT DISTINCT * FROM CHURN;

SELECT COUNT(*)-COUNT(DISTINCT customerID)
AS no_dublicates FROM churn;

SELECT * FROM churn
WHERE customerID IS NULL OR customerID = ''
   OR totalcharges IS NULL
   OR monthlycharges IS NULL
   OR tenure IS NULL
   OR churn IS NULL OR churn = ''
   OR dependents IS NULL OR dependents = ''
   OR gender IS NULL OR gender = ''
   OR deviceprotection IS NULL OR deviceprotection = ''
   OR internetservice IS NULL OR internetservice = ''
   OR partner IS NULL OR partner = ''
   OR phoneservice IS NULL OR phoneservice = ''
   OR paymentmethod IS NULL OR paymentmethod = ''
   OR paperlessbilling IS NULL OR paperlessbilling = ''
   OR seniorcitizen IS NULL
   OR streamingmovies IS NULL OR streamingmovies = ''
   OR streamingtv IS NULL OR streamingtv = ''
   OR techsupport IS NULL OR techsupport = ''
   OR multiplelines IS NULL OR multiplelines = ''
   OR contract IS NULL OR contract = ''
   OR onlinesecurity IS NULL OR onlinesecurity = ''
   OR onlinebackup IS NULL OR onlinebackup = '';

SELECT totalcharges FROM churn
WHERE totalcharges IS NULL;
UPDATE churn_clean
SET totalcharges = monthlycharges * tenure
WHERE totalcharges IS NULL;

SELECT * FROM churn WHERE churn = 'Yes';
SELECT COUNT(customerID) AS total_churned_customers
from churn
WHERE churn = 'Yes';
SELECT COUNT(customerID) AS total_non_churned_customers
from churn
WHERE churn = 'No';