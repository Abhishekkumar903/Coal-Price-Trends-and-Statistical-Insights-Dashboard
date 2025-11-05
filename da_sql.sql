use data_analysis;
-- mean
SELECT
    AVG(Coal_RB_4800_FOB_London_Close_USD) AS Mean_RB_4800,
    AVG(Coal_RB_5500_FOB_London_Close_USD) AS Mean_RB_5500,
    AVG(Coal_RB_5700_FOB_London_Close_USD) AS Mean_RB_5700,
    AVG(Coal_RB_6000_FOB_CurrentWeek_Avg_USD) AS Mean_RB_6000,
    AVG(Coal_India_5500_CFR_London_Close_USD) AS Mean_India_5500,
    AVG(Price_WTI) AS Mean_WTI,
    AVG(Price_Brent_Oil) AS Mean_Brent,
    AVG(Price_Dubai_Brent_Oil) AS Mean_Dubai,
    AVG(Price_ExxonMobil) AS Mean_ExxonMobil,
    AVG(Price_Shenhua) AS Mean_Shenhua,
    AVG(Price_All_Share) AS Mean_All_Share,
    AVG(Price_Mining) AS Mean_Mining,
    AVG(Price_LNG_Japan_Korea_Marker_PLATTS) AS Mean_LNG_Japan_Korea,
    AVG(Price_ZAR_USD) AS Mean_ZAR_USD,
    AVG(Price_Natural_Gas) AS Mean_Natural_Gas,
    AVG(Price_ICE) AS Mean_ICE,
    AVG(Price_Dutch_TTF) AS Mean_Dutch_TTF,
    AVG(Price_Indian_en_exg_rate) AS Mean_Indian_Exg_Rate
FROM cleaned_dataset;


-- MEDIAN for all 19 numeric columns in cleaned_data
SELECT 'Coal_RB_4800_FOB_London_Close_USD' AS column_name, 
  AVG(sub.Coal_RB_4800_FOB_London_Close_USD) AS median_value
FROM (
  SELECT Coal_RB_4800_FOB_London_Close_USD,
         ROW_NUMBER() OVER (ORDER BY Coal_RB_4800_FOB_London_Close_USD) AS row_num,
         COUNT(*) OVER () AS total_rows
  FROM cleaned_dataset
) AS sub
WHERE sub.row_num IN (FLOOR((total_rows + 1)/2), CEIL((total_rows + 1)/2))

UNION ALL

SELECT 'Coal_RB_5500_FOB_London_Close_USD',
  AVG(sub.Coal_RB_5500_FOB_London_Close_USD)
FROM (
  SELECT Coal_RB_5500_FOB_London_Close_USD,
         ROW_NUMBER() OVER (ORDER BY Coal_RB_5500_FOB_London_Close_USD) AS row_num,
         COUNT(*) OVER () AS total_rows
  FROM cleaned_dataset
) AS sub
WHERE sub.row_num IN (FLOOR((total_rows + 1)/2), CEIL((total_rows + 1)/2))

UNION ALL

SELECT 'Coal_RB_5700_FOB_London_Close_USD',
  AVG(sub.Coal_RB_5700_FOB_London_Close_USD)
FROM (
  SELECT Coal_RB_5700_FOB_London_Close_USD,
         ROW_NUMBER() OVER (ORDER BY Coal_RB_5700_FOB_London_Close_USD) AS row_num,
         COUNT(*) OVER () AS total_rows
  FROM cleaned_dataset
) AS sub
WHERE sub.row_num IN (FLOOR((total_rows + 1)/2), CEIL((total_rows + 1)/2))

UNION ALL

SELECT 'Coal_RB_6000_FOB_CurrentWeek_Avg_USD',
  AVG(sub.Coal_RB_6000_FOB_CurrentWeek_Avg_USD)
FROM (
  SELECT Coal_RB_6000_FOB_CurrentWeek_Avg_USD,
         ROW_NUMBER() OVER (ORDER BY Coal_RB_6000_FOB_CurrentWeek_Avg_USD) AS row_num,
         COUNT(*) OVER () AS total_rows
  FROM cleaned_dataset
) AS sub
WHERE sub.row_num IN (FLOOR((total_rows + 1)/2), CEIL((total_rows + 1)/2))

UNION ALL

SELECT 'Coal_India_5500_CFR_London_Close_USD',
  AVG(sub.Coal_India_5500_CFR_London_Close_USD)
FROM (
  SELECT Coal_India_5500_CFR_London_Close_USD,
         ROW_NUMBER() OVER (ORDER BY Coal_India_5500_CFR_London_Close_USD) AS row_num,
         COUNT(*) OVER () AS total_rows
  FROM cleaned_dataset
) AS sub
WHERE sub.row_num IN (FLOOR((total_rows + 1)/2), CEIL((total_rows + 1)/2))

UNION ALL

SELECT 'Price_WTI', AVG(sub.Price_WTI)
FROM (
  SELECT Price_WTI,
         ROW_NUMBER() OVER (ORDER BY Price_WTI) AS row_num,
         COUNT(*) OVER () AS total_rows
  FROM cleaned_dataset
) AS sub
WHERE sub.row_num IN (FLOOR((total_rows + 1)/2), CEIL((total_rows + 1)/2))

UNION ALL

SELECT 'Price_Brent_Oil', AVG(sub.Price_Brent_Oil)
FROM (
  SELECT Price_Brent_Oil,
         ROW_NUMBER() OVER (ORDER BY Price_Brent_Oil) AS row_num,
         COUNT(*) OVER () AS total_rows
  FROM cleaned_dataset
) AS sub
WHERE sub.row_num IN (FLOOR((total_rows + 1)/2), CEIL((total_rows + 1)/2))

UNION ALL

SELECT 'Price_Dubai_Brent_Oil', AVG(sub.Price_Dubai_Brent_Oil)
FROM (
  SELECT Price_Dubai_Brent_Oil,
         ROW_NUMBER() OVER (ORDER BY Price_Dubai_Brent_Oil) AS row_num,
         COUNT(*) OVER () AS total_rows
  FROM cleaned_dataset
) AS sub
WHERE sub.row_num IN (FLOOR((total_rows + 1)/2), CEIL((total_rows + 1)/2))

UNION ALL

SELECT 'Price_ExxonMobil', AVG(sub.Price_ExxonMobil)
FROM (
  SELECT Price_ExxonMobil,
         ROW_NUMBER() OVER (ORDER BY Price_ExxonMobil) AS row_num,
         COUNT(*) OVER () AS total_rows
  FROM cleaned_dataset
) AS sub
WHERE sub.row_num IN (FLOOR((total_rows + 1)/2), CEIL((total_rows + 1)/2))

UNION ALL

SELECT 'Price_Shenhua', AVG(sub.Price_Shenhua)
FROM (
  SELECT Price_Shenhua,
         ROW_NUMBER() OVER (ORDER BY Price_Shenhua) AS row_num,
         COUNT(*) OVER () AS total_rows
  FROM cleaned_dataset
) AS sub
WHERE sub.row_num IN (FLOOR((total_rows + 1)/2), CEIL((total_rows + 1)/2))

UNION ALL

SELECT 'Price_All_Share', AVG(sub.Price_All_Share)
FROM (
  SELECT Price_All_Share,
         ROW_NUMBER() OVER (ORDER BY Price_All_Share) AS row_num,
         COUNT(*) OVER () AS total_rows
  FROM cleaned_dataset
) AS sub
WHERE sub.row_num IN (FLOOR((total_rows + 1)/2), CEIL((total_rows + 1)/2))

UNION ALL

SELECT 'Price_Mining', AVG(sub.Price_Mining)
FROM (
  SELECT Price_Mining,
         ROW_NUMBER() OVER (ORDER BY Price_Mining) AS row_num,
         COUNT(*) OVER () AS total_rows
  FROM cleaned_dataset
) AS sub
WHERE sub.row_num IN (FLOOR((total_rows + 1)/2), CEIL((total_rows + 1)/2))

UNION ALL

SELECT 'Price_LNG_Japan_Korea_Marker_PLATTS', AVG(sub.Price_LNG_Japan_Korea_Marker_PLATTS)
FROM (
  SELECT Price_LNG_Japan_Korea_Marker_PLATTS,
         ROW_NUMBER() OVER (ORDER BY Price_LNG_Japan_Korea_Marker_PLATTS) AS row_num,
         COUNT(*) OVER () AS total_rows
  FROM cleaned_dataset
) AS sub
WHERE sub.row_num IN (FLOOR((total_rows + 1)/2), CEIL((total_rows + 1)/2))

UNION ALL

SELECT 'Price_ZAR_USD', AVG(sub.Price_ZAR_USD)
FROM (
  SELECT Price_ZAR_USD,
         ROW_NUMBER() OVER (ORDER BY Price_ZAR_USD) AS row_num,
         COUNT(*) OVER () AS total_rows
  FROM cleaned_dataset
) AS sub
WHERE sub.row_num IN (FLOOR((total_rows + 1)/2), CEIL((total_rows + 1)/2))

UNION ALL

SELECT 'Price_Natural_Gas', AVG(sub.Price_Natural_Gas)
FROM (
  SELECT Price_Natural_Gas,
         ROW_NUMBER() OVER (ORDER BY Price_Natural_Gas) AS row_num,
         COUNT(*) OVER () AS total_rows
  FROM cleaned_dataset
) AS sub
WHERE sub.row_num IN (FLOOR((total_rows + 1)/2), CEIL((total_rows + 1)/2))

UNION ALL

SELECT 'Price_ICE', AVG(sub.Price_ICE)
FROM (
  SELECT Price_ICE,
         ROW_NUMBER() OVER (ORDER BY Price_ICE) AS row_num,
         COUNT(*) OVER () AS total_rows
  FROM cleaned_dataset
) AS sub
WHERE sub.row_num IN (FLOOR((total_rows + 1)/2), CEIL((total_rows + 1)/2))

UNION ALL

SELECT 'Price_Dutch_TTF', AVG(sub.Price_Dutch_TTF)
FROM (
  SELECT Price_Dutch_TTF,
         ROW_NUMBER() OVER (ORDER BY Price_Dutch_TTF) AS row_num,
         COUNT(*) OVER () AS total_rows
  FROM cleaned_dataset
) AS sub
WHERE sub.row_num IN (FLOOR((total_rows + 1)/2), CEIL((total_rows + 1)/2))

UNION ALL

SELECT 'Price_Indian_en_exg_rate', AVG(sub.Price_Indian_en_exg_rate)
FROM (
  SELECT Price_Indian_en_exg_rate,
         ROW_NUMBER() OVER (ORDER BY Price_Indian_en_exg_rate) AS row_num,
         COUNT(*) OVER () AS total_rows
  FROM cleaned_dataset
) AS sub
WHERE sub.row_num IN (FLOOR((total_rows + 1)/2), CEIL((total_rows + 1)/2));

--  Mode 

SELECT
  (SELECT Coal_RB_4800_FOB_London_Close_USD 
   FROM cleaned_dataset 
   GROUP BY Coal_RB_4800_FOB_London_Close_USD 
   ORDER BY COUNT(*) DESC 
   LIMIT 1) AS Mode_Coal_RB_4800_FOB_London_Close_USD,

  (SELECT Coal_RB_5500_FOB_London_Close_USD 
   FROM cleaned_dataset 
   GROUP BY Coal_RB_5500_FOB_London_Close_USD 
   ORDER BY COUNT(*) DESC 
   LIMIT 1) AS Mode_Coal_RB_5500_FOB_London_Close_USD,

  (SELECT Coal_RB_5700_FOB_London_Close_USD 
   FROM cleaned_dataset 
   GROUP BY Coal_RB_5700_FOB_London_Close_USD 
   ORDER BY COUNT(*) DESC 
   LIMIT 1) AS Mode_Coal_RB_5700_FOB_London_Close_USD,

  (SELECT Coal_RB_6000_FOB_CurrentWeek_Avg_USD 
   FROM cleaned_dataset 
   GROUP BY Coal_RB_6000_FOB_CurrentWeek_Avg_USD 
   ORDER BY COUNT(*) DESC 
   LIMIT 1) AS Mode_Coal_RB_6000_FOB_CurrentWeek_Avg_USD,

  (SELECT Coal_India_5500_CFR_London_Close_USD 
   FROM cleaned_dataset 
   GROUP BY Coal_India_5500_CFR_London_Close_USD 
   ORDER BY COUNT(*) DESC 
   LIMIT 1) AS Mode_Coal_India_5500_CFR_London_Close_USD,

  (SELECT Price_WTI 
   FROM cleaned_dataset 
   GROUP BY Price_WTI 
   ORDER BY COUNT(*) DESC 
   LIMIT 1) AS Mode_Price_WTI,

  (SELECT Price_Brent_Oil 
   FROM cleaned_dataset 
   GROUP BY Price_Brent_Oil 
   ORDER BY COUNT(*) DESC 
   LIMIT 1) AS Mode_Price_Brent_Oil,

  (SELECT Price_Dubai_Brent_Oil 
   FROM cleaned_dataset 
   GROUP BY Price_Dubai_Brent_Oil 
   ORDER BY COUNT(*) DESC 
   LIMIT 1) AS Mode_Price_Dubai_Brent_Oil,

  (SELECT Price_ExxonMobil 
   FROM cleaned_dataset 
   GROUP BY Price_ExxonMobil 
   ORDER BY COUNT(*) DESC 
   LIMIT 1) AS Mode_Price_ExxonMobil,

  (SELECT Price_Shenhua 
   FROM cleaned_dataset 
   GROUP BY Price_Shenhua 
   ORDER BY COUNT(*) DESC 
   LIMIT 1) AS Mode_Price_Shenhua,

  (SELECT Price_All_Share 
   FROM cleaned_dataset 
   GROUP BY Price_All_Share 
   ORDER BY COUNT(*) DESC 
   LIMIT 1) AS Mode_Price_All_Share,

  (SELECT Price_Mining 
   FROM cleaned_dataset 
   GROUP BY Price_Mining 
   ORDER BY COUNT(*) DESC 
   LIMIT 1) AS Mode_Price_Mining,

  (SELECT Price_LNG_Japan_Korea_Marker_PLATTS 
   FROM cleaned_dataset 
   GROUP BY Price_LNG_Japan_Korea_Marker_PLATTS 
   ORDER BY COUNT(*) DESC 
   LIMIT 1) AS Mode_Price_LNG_Japan_Korea_Marker_PLATTS,

  (SELECT Price_ZAR_USD 
   FROM cleaned_dataset 
   GROUP BY Price_ZAR_USD 
   ORDER BY COUNT(*) DESC 
   LIMIT 1) AS Mode_Price_ZAR_USD,

  (SELECT Price_Natural_Gas 
   FROM cleaned_dataset 
   GROUP BY Price_Natural_Gas 
   ORDER BY COUNT(*) DESC 
   LIMIT 1) AS Mode_Price_Natural_Gas,

  (SELECT Price_ICE 
   FROM cleaned_dataset 
   GROUP BY Price_ICE 
   ORDER BY COUNT(*) DESC 
   LIMIT 1) AS Mode_Price_ICE,

  (SELECT Price_Dutch_TTF 
   FROM cleaned_dataset 
   GROUP BY Price_Dutch_TTF 
   ORDER BY COUNT(*) DESC 
   LIMIT 1) AS Mode_Price_Dutch_TTF,

  (SELECT Price_Indian_en_exg_rate 
   FROM cleaned_dataset 
   GROUP BY Price_Indian_en_exg_rate 
   ORDER BY COUNT(*) DESC 
   LIMIT 1) AS Mode_Price_Indian_en_exg_rate 
   from cleaned_dataset;
   
   -- variance
SELECT
  VARIANCE(Coal_RB_4800_FOB_London_Close_USD) AS Var_Coal_RB_4800_FOB_London_Close_USD,
  VARIANCE(Coal_RB_5500_FOB_London_Close_USD) AS Var_Coal_RB_5500_FOB_London_Close_USD,
  VARIANCE(Coal_RB_5700_FOB_London_Close_USD) AS Var_Coal_RB_5700_FOB_London_Close_USD,
  VARIANCE(Coal_RB_6000_FOB_CurrentWeek_Avg_USD) AS Var_Coal_RB_6000_FOB_CurrentWeek_Avg_USD,
  VARIANCE(Coal_India_5500_CFR_London_Close_USD) AS Var_Coal_India_5500_CFR_London_Close_USD,
  VARIANCE(Price_WTI) AS Var_Price_WTI,
  VARIANCE(Price_Brent_Oil) AS Var_Price_Brent_Oil,
  VARIANCE(Price_Dubai_Brent_Oil) AS Var_Price_Dubai_Brent_Oil,
  VARIANCE(Price_ExxonMobil) AS Var_Price_ExxonMobil,
  VARIANCE(Price_Shenhua) AS Var_Price_Shenhua,
  VARIANCE(Price_All_Share) AS Var_Price_All_Share,
  VARIANCE(Price_Mining) AS Var_Price_Mining,
  VARIANCE(Price_LNG_Japan_Korea_Marker_PLATTS) AS Var_Price_LNG_Japan_Korea_Marker_PLATTS,
  VARIANCE(Price_ZAR_USD) AS Var_Price_ZAR_USD,
  VARIANCE(Price_Natural_Gas) AS Var_Price_Natural_Gas,
  VARIANCE(Price_ICE) AS Var_Price_ICE,
  VARIANCE(Price_Dutch_TTF) AS Var_Price_Dutch_TTF,
  VARIANCE(Price_Indian_en_exg_rate) AS Var_Price_Indian_en_exg_rate
FROM cleaned_dataset;

-- standard deviation

SELECT
  STDDEV(Coal_RB_4800_FOB_London_Close_USD) AS SD_Coal_RB_4800_FOB_London_Close_USD,
  STDDEV(Coal_RB_5500_FOB_London_Close_USD) AS SD_Coal_RB_5500_FOB_London_Close_USD,
  STDDEV(Coal_RB_5700_FOB_London_Close_USD) AS SD_Coal_RB_5700_FOB_London_Close_USD,
  STDDEV(Coal_RB_6000_FOB_CurrentWeek_Avg_USD) AS SD_Coal_RB_6000_FOB_CurrentWeek_Avg_USD,
  STDDEV(Coal_India_5500_CFR_London_Close_USD) AS SD_Coal_India_5500_CFR_London_Close_USD,
  STDDEV(Price_WTI) AS SD_Price_WTI,
  STDDEV(Price_Brent_Oil) AS SD_Price_Brent_Oil,
  STDDEV(Price_Dubai_Brent_Oil) AS SD_Price_Dubai_Brent_Oil,
  STDDEV(Price_ExxonMobil) AS SD_Price_ExxonMobil,
  STDDEV(Price_Shenhua) AS SD_Price_Shenhua,
  STDDEV(Price_All_Share) AS SD_Price_All_Share,
  STDDEV(Price_Mining) AS SD_Price_Mining,
  STDDEV(Price_LNG_Japan_Korea_Marker_PLATTS) AS SD_Price_LNG_Japan_Korea_Marker_PLATTS,
  STDDEV(Price_ZAR_USD) AS SD_Price_ZAR_USD,
  STDDEV(Price_Natural_Gas) AS SD_Price_Natural_Gas,
  STDDEV(Price_ICE) AS SD_Price_ICE,
  STDDEV(Price_Dutch_TTF) AS SD_Price_Dutch_TTF,
  STDDEV(Price_Indian_en_exg_rate) AS SD_Price_Indian_en_exg_rate
FROM cleaned_dataset;

SELECT
  (MAX(Coal_RB_4800_FOB_London_Close_USD) - MIN(Coal_RB_4800_FOB_London_Close_USD)) AS range_Coal_RB_4800_FOB_London_Close_USD,
  (MAX(Coal_RB_5500_FOB_London_Close_USD) - MIN(Coal_RB_5500_FOB_London_Close_USD)) AS range_Coal_RB_5500_FOB_London_Close_USD,
  (MAX(Coal_RB_5700_FOB_London_Close_USD) - MIN(Coal_RB_5700_FOB_London_Close_USD)) AS range_Coal_RB_5700_FOB_London_Close_USD,
  (MAX(Coal_RB_6000_FOB_CurrentWeek_Avg_USD) - MIN(Coal_RB_6000_FOB_CurrentWeek_Avg_USD)) AS range_Coal_RB_6000_FOB_CurrentWeek_Avg_USD,
  (MAX(Coal_India_5500_CFR_London_Close_USD) - MIN(Coal_India_5500_CFR_London_Close_USD)) AS range_Coal_India_5500_CFR_London_Close_USD,
  (MAX(Price_WTI) - MIN(Price_WTI)) AS range_Price_WTI,
  (MAX(Price_Brent_Oil) - MIN(Price_Brent_Oil)) AS range_Price_Brent_Oil,
  (MAX(Price_Dubai_Brent_Oil) - MIN(Price_Dubai_Brent_Oil)) AS range_Price_Dubai_Brent_Oil,
  (MAX(Price_ExxonMobil) - MIN(Price_ExxonMobil)) AS range_Price_ExxonMobil,
  (MAX(Price_Shenhua) - MIN(Price_Shenhua)) AS range_Price_Shenhua,
  (MAX(Price_All_Share) - MIN(Price_All_Share)) AS range_Price_All_Share,
  (MAX(Price_Mining) - MIN(Price_Mining)) AS range_Price_Mining,
  (MAX(Price_LNG_Japan_Korea_Marker_PLATTS) - MIN(Price_LNG_Japan_Korea_Marker_PLATTS)) AS range_Price_LNG_Japan_Korea_Marker_PLATTS,
  (MAX(Price_ZAR_USD) - MIN(Price_ZAR_USD)) AS range_Price_ZAR_USD,
  (MAX(Price_Natural_Gas) - MIN(Price_Natural_Gas)) AS range_Price_Natural_Gas,
  (MAX(Price_ICE) - MIN(Price_ICE)) AS range_Price_ICE,
  (MAX(Price_Dutch_TTF) - MIN(Price_Dutch_TTF)) AS range_Price_Dutch_TTF,
  (MAX(Price_Indian_en_exg_rate) - MIN(Price_Indian_en_exg_rate)) AS range_Price_Indian_en_exg_rate
 FROM cleaned_dataset;

-- skewness and kurtosis

SELECT
  SUM(POWER(Coal_RB_4800_FOB_London_Close_USD - (SELECT AVG(Coal_RB_4800_FOB_London_Close_USD) FROM cleaned_dataset), 3)) /
      (COUNT(Coal_RB_4800_FOB_London_Close_USD) * POWER(STDDEV(Coal_RB_4800_FOB_London_Close_USD), 3)) AS skew_Coal_RB_4800_FOB_London_Close_USD,
  SUM(POWER(Coal_RB_5500_FOB_London_Close_USD - (SELECT AVG(Coal_RB_5500_FOB_London_Close_USD) FROM cleaned_dataset), 3)) /
      (COUNT(Coal_RB_5500_FOB_London_Close_USD) * POWER(STDDEV(Coal_RB_5500_FOB_London_Close_USD), 3)) AS skew_Coal_RB_5500_FOB_London_Close_USD,
  SUM(POWER(Coal_RB_5700_FOB_London_Close_USD - (SELECT AVG(Coal_RB_5700_FOB_London_Close_USD) FROM cleaned_dataset), 3)) /
      (COUNT(Coal_RB_5700_FOB_London_Close_USD) * POWER(STDDEV(Coal_RB_5700_FOB_London_Close_USD), 3)) AS skew_Coal_RB_5700_FOB_London_Close_USD,
  SUM(POWER(Coal_RB_6000_FOB_CurrentWeek_Avg_USD - (SELECT AVG(Coal_RB_6000_FOB_CurrentWeek_Avg_USD) FROM cleaned_dataset), 3)) /
      (COUNT(Coal_RB_6000_FOB_CurrentWeek_Avg_USD) * POWER(STDDEV(Coal_RB_6000_FOB_CurrentWeek_Avg_USD), 3)) AS skew_Coal_RB_6000_FOB_CurrentWeek_Avg_USD,
  SUM(POWER(Coal_India_5500_CFR_London_Close_USD - (SELECT AVG(Coal_India_5500_CFR_London_Close_USD) FROM cleaned_dataset), 3)) /
      (COUNT(Coal_India_5500_CFR_London_Close_USD) * POWER(STDDEV(Coal_India_5500_CFR_London_Close_USD), 3)) AS skew_Coal_India_5500_CFR_London_Close_USD,
  SUM(POWER(Price_WTI - (SELECT AVG(Price_WTI) FROM cleaned_dataset), 3)) /
      (COUNT(Price_WTI) * POWER(STDDEV(Price_WTI), 3)) AS skew_Price_WTI,
  SUM(POWER(Price_Brent_Oil - (SELECT AVG(Price_Brent_Oil) FROM cleaned_dataset), 3)) /
      (COUNT(Price_Brent_Oil) * POWER(STDDEV(Price_Brent_Oil), 3)) AS skew_Price_Brent_Oil,
  SUM(POWER(Price_Dubai_Brent_Oil - (SELECT AVG(Price_Dubai_Brent_Oil) FROM cleaned_dataset), 3)) /
      (COUNT(Price_Dubai_Brent_Oil) * POWER(STDDEV(Price_Dubai_Brent_Oil), 3)) AS skew_Price_Dubai_Brent_Oil,
  SUM(POWER(Price_ExxonMobil - (SELECT AVG(Price_ExxonMobil) FROM cleaned_dataset), 3)) /
      (COUNT(Price_ExxonMobil) * POWER(STDDEV(Price_ExxonMobil), 3)) AS skew_Price_ExxonMobil,
  SUM(POWER(Price_Shenhua - (SELECT AVG(Price_Shenhua) FROM cleaned_dataset), 3)) /
      (COUNT(Price_Shenhua) * POWER(STDDEV(Price_Shenhua), 3)) AS skew_Price_Shenhua,
  SUM(POWER(Price_All_Share - (SELECT AVG(Price_All_Share) FROM cleaned_dataset), 3)) /
      (COUNT(Price_All_Share) * POWER(STDDEV(Price_All_Share), 3)) AS skew_Price_All_Share,
  SUM(POWER(Price_Mining - (SELECT AVG(Price_Mining) FROM cleaned_dataset), 3)) /
      (COUNT(Price_Mining) * POWER(STDDEV(Price_Mining), 3)) AS skew_Price_Mining,
  SUM(POWER(Price_LNG_Japan_Korea_Marker_PLATTS - (SELECT AVG(Price_LNG_Japan_Korea_Marker_PLATTS) FROM cleaned_dataset), 3)) /
      (COUNT(Price_LNG_Japan_Korea_Marker_PLATTS) * POWER(STDDEV(Price_LNG_Japan_Korea_Marker_PLATTS), 3)) AS skew_Price_LNG_Japan_Korea_Marker_PLATTS,
  SUM(POWER(Price_ZAR_USD - (SELECT AVG(Price_ZAR_USD) FROM cleaned_dataset), 3)) /
      (COUNT(Price_ZAR_USD) * POWER(STDDEV(Price_ZAR_USD), 3)) AS skew_Price_ZAR_USD,
  SUM(POWER(Price_Natural_Gas - (SELECT AVG(Price_Natural_Gas) FROM cleaned_dataset), 3)) /
      (COUNT(Price_Natural_Gas) * POWER(STDDEV(Price_Natural_Gas), 3)) AS skew_Price_Natural_Gas,
  SUM(POWER(Price_ICE - (SELECT AVG(Price_ICE) FROM cleaned_dataset), 3)) /
      (COUNT(Price_ICE) * POWER(STDDEV(Price_ICE), 3)) AS skew_Price_ICE,
  SUM(POWER(Price_Dutch_TTF - (SELECT AVG(Price_Dutch_TTF) FROM cleaned_dataset), 3)) /
      (COUNT(Price_Dutch_TTF) * POWER(STDDEV(Price_Dutch_TTF), 3)) AS skew_Price_Dutch_TTF,
  SUM(POWER(Price_Indian_en_exg_rate - (SELECT AVG(Price_Indian_en_exg_rate) FROM cleaned_dataset), 3)) /
      (COUNT(Price_Indian_en_exg_rate) * POWER(STDDEV(Price_Indian_en_exg_rate), 3)) AS skew_Price_Indian_en_exg_rate
FROM cleaned_dataset;

SELECT
  SUM(POWER(Coal_RB_4800_FOB_London_Close_USD - (SELECT AVG(Coal_RB_4800_FOB_London_Close_USD) FROM cleaned_dataset), 4)) /
      (COUNT(Coal_RB_4800_FOB_London_Close_USD) * POWER(STDDEV(Coal_RB_4800_FOB_London_Close_USD), 4)) AS kurt_Coal_RB_4800_FOB_London_Close_USD,
  SUM(POWER(Coal_RB_5500_FOB_London_Close_USD - (SELECT AVG(Coal_RB_5500_FOB_London_Close_USD) FROM cleaned_dataset), 4)) /
      (COUNT(Coal_RB_5500_FOB_London_Close_USD) * POWER(STDDEV(Coal_RB_5500_FOB_London_Close_USD), 4)) AS kurt_Coal_RB_5500_FOB_London_Close_USD,
  SUM(POWER(Coal_RB_5700_FOB_London_Close_USD - (SELECT AVG(Coal_RB_5700_FOB_London_Close_USD) FROM cleaned_dataset), 4)) /
      (COUNT(Coal_RB_5700_FOB_London_Close_USD) * POWER(STDDEV(Coal_RB_5700_FOB_London_Close_USD), 4)) AS kurt_Coal_RB_5700_FOB_London_Close_USD,
  SUM(POWER(Coal_RB_6000_FOB_CurrentWeek_Avg_USD - (SELECT AVG(Coal_RB_6000_FOB_CurrentWeek_Avg_USD) FROM cleaned_dataset), 4)) /
      (COUNT(Coal_RB_6000_FOB_CurrentWeek_Avg_USD) * POWER(STDDEV(Coal_RB_6000_FOB_CurrentWeek_Avg_USD), 4)) AS kurt_Coal_RB_6000_FOB_CurrentWeek_Avg_USD,
  SUM(POWER(Coal_India_5500_CFR_London_Close_USD - (SELECT AVG(Coal_India_5500_CFR_London_Close_USD) FROM cleaned_dataset), 4)) /
      (COUNT(Coal_India_5500_CFR_London_Close_USD) * POWER(STDDEV(Coal_India_5500_CFR_London_Close_USD), 4)) AS kurt_Coal_India_5500_CFR_London_Close_USD,
  SUM(POWER(Price_WTI - (SELECT AVG(Price_WTI) FROM cleaned_dataset), 4)) /
      (COUNT(Price_WTI) * POWER(STDDEV(Price_WTI), 4)) AS kurt_Price_WTI,
  SUM(POWER(Price_Brent_Oil - (SELECT AVG(Price_Brent_Oil) FROM cleaned_dataset), 4)) /
      (COUNT(Price_Brent_Oil) * POWER(STDDEV(Price_Brent_Oil), 4)) AS kurt_Price_Brent_Oil,
  SUM(POWER(Price_Dubai_Brent_Oil - (SELECT AVG(Price_Dubai_Brent_Oil) FROM cleaned_dataset), 4)) /
      (COUNT(Price_Dubai_Brent_Oil) * POWER(STDDEV(Price_Dubai_Brent_Oil), 4)) AS kurt_Price_Dubai_Brent_Oil,
  SUM(POWER(Price_ExxonMobil - (SELECT AVG(Price_ExxonMobil) FROM cleaned_dataset), 4)) /
      (COUNT(Price_ExxonMobil) * POWER(STDDEV(Price_ExxonMobil), 4)) AS kurt_Price_ExxonMobil,
  SUM(POWER(Price_Shenhua - (SELECT AVG(Price_Shenhua) FROM cleaned_dataset), 4)) /
      (COUNT(Price_Shenhua) * POWER(STDDEV(Price_Shenhua), 4)) AS kurt_Price_Shenhua,
  SUM(POWER(Price_All_Share - (SELECT AVG(Price_All_Share) FROM cleaned_dataset), 4)) /
      (COUNT(Price_All_Share) * POWER(STDDEV(Price_All_Share), 4)) AS kurt_Price_All_Share,
  SUM(POWER(Price_Mining - (SELECT AVG(Price_Mining) FROM cleaned_dataset), 4)) /
      (COUNT(Price_Mining) * POWER(STDDEV(Price_Mining), 4)) AS kurt_Price_Mining,
  SUM(POWER(Price_LNG_Japan_Korea_Marker_PLATTS - (SELECT AVG(Price_LNG_Japan_Korea_Marker_PLATTS) FROM cleaned_dataset), 4)) /
      (COUNT(Price_LNG_Japan_Korea_Marker_PLATTS) * POWER(STDDEV(Price_LNG_Japan_Korea_Marker_PLATTS), 4)) AS kurt_Price_LNG_Japan_Korea_Marker_PLATTS,
  SUM(POWER(Price_ZAR_USD - (SELECT AVG(Price_ZAR_USD) FROM cleaned_dataset), 4)) /
      (COUNT(Price_ZAR_USD) * POWER(STDDEV(Price_ZAR_USD), 4)) AS kurt_Price_ZAR_USD,
  SUM(POWER(Price_Natural_Gas - (SELECT AVG(Price_Natural_Gas) FROM cleaned_dataset), 4)) /
      (COUNT(Price_Natural_Gas) * POWER(STDDEV(Price_Natural_Gas), 4)) AS kurt_Price_Natural_Gas,
  SUM(POWER(Price_ICE - (SELECT AVG(Price_ICE) FROM cleaned_dataset), 4)) /
      (COUNT(Price_ICE) * POWER(STDDEV(Price_ICE), 4)) AS kurt_Price_ICE,
  SUM(POWER(Price_Dutch_TTF - (SELECT AVG(Price_Dutch_TTF) FROM cleaned_dataset), 4)) /
      (COUNT(Price_Dutch_TTF) * POWER(STDDEV(Price_Dutch_TTF), 4)) AS kurt_Price_Dutch_TTF,
  SUM(POWER(Price_Indian_en_exg_rate - (SELECT AVG(Price_Indian_en_exg_rate) FROM cleaned_dataset), 4)) /
      (COUNT(Price_Indian_en_exg_rate) * POWER(STDDEV(Price_Indian_en_exg_rate), 4)) AS kurt_Price_Indian_en_exg_rate
FROM cleaned_dataset;






