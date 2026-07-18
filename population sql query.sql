RENAME TABLE
`nigeria states and population - sheet1 (1)`
TO nigeria_states_population;

-- viewing the dataset
SELECT *
FROM nigeria_states_population;

-- most populated LGA in ogun state
SELECT DISTINCT ogun_lg, ogun_population 
FROM nigeria_states_population 
ORDER BY ogun_population DESC;

-- converting a column to integers.
SELECT ogun_lg, ogun_population
FROM nigeria_states_population
ORDER BY CAST(REPLACE(ogun_population, ',', '') AS UNSIGNED) DESC;

-- most polulated and depopulated LGA in lagos
SELECT lagos_lg, lagos_populaton
FROM nigeria_states_population
ORDER BY CAST(REPLACE(lagos_populaton, ',', '') AS UNSIGNED) DESC;

 -- most polulated and depopulated LGA in abuja fct
 SELECT fct_lg, fct_population
FROM nigeria_states_population
ORDER BY CAST(REPLACE(fct_population, ',', '') AS UNSIGNED) DESC;

SELECT `akwa-ibom_lg`, `akwa-ibom_population`
FROM nigeria_states_population
ORDER BY CAST(REPLACE(`akwa-ibom_population`, ',', '') AS UNSIGNED) DESC;



-- Normalizing unsing union all and finding the most populous LGA in nigeria
SELECT 'Lagos' AS state,
       lagos_lg AS LGA,
       CAST(REPLACE(lagos_populaton, ',', '') AS UNSIGNED) AS population
FROM nigeria_states_population

UNION ALL

SELECT 'Ogun',
       ogun_lg,
       CAST(REPLACE(ogun_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'Oyo',
       oyo_lg,
       CAST(REPLACE(oyo_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'ONDO',
       ondo_lg,
       CAST(REPLACE(ondo_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'ekiti',
       ekiti_lg,
       CAST(REPLACE(ekiti_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'osun',
       osun_lg,
       CAST(REPLACE(osun_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'kwara',
       kwara_lg,
       CAST(REPLACE(kwara_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'benue',
       benue_lg,
       CAST(REPLACE(benue_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'plateau',
       plateau_lg,
       CAST(REPLACE(plateau_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL
SELECT 'NASARAWA',
       nasarawa_lg,
       CAST(REPLACE(nasarawa_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL
SELECT 'FCT',
       fct_lg,
       CAST(REPLACE(fct_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'kogi',
       kogi_lg,
       CAST(REPLACE(kogi_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'niger',
       niger_lg,
       CAST(REPLACE(niger_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'EDO',
       edo_lg,
       CAST(REPLACE(edo_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'delta',
       delta_lg,
       CAST(REPLACE(delta_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'bayelsa',
       balyelsa_lg,
       CAST(REPLACE(bayelsa_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL
SELECT 'CROSS-RIVER', 
	`cross-river_lg`,
       CAST(REPLACE(`cross-river_population`, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'RIVERS',
       rivers_lg,
       CAST(REPLACE(rivers_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'akwa-ibom',
       `akwa-ibom_lg`,
       CAST(REPLACE(`akwa-ibom_population`, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'kano',
       kano_lg,
       CAST(REPLACE(kano_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'kaduna',
       kaduna_lg,
       CAST(REPLACE(kaduna_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'katsina',
       katsina_lg,
       CAST(REPLACE(katsina_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'SOKOTO',
       Sokoto_lg,
       CAST(REPLACE(sokoto_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'zamfara',
       zamfara_lg,
       CAST(REPLACE(zamfara_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'JIGAWA',
       jigawa_lg,
       CAST(REPLACE(jigawa_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'kebbi',
       kebbi_lg,
       CAST(REPLACE(kebbi_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'ADAMAWA',
       adamawa_lg,
       CAST(REPLACE(adamawa_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'borno',
       borno_lg,
       CAST(REPLACE(borno_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'gombe',
       gombe_lg,
       CAST(REPLACE(gombe_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'TARABA',
       taraba_lg,
       CAST(REPLACE(taraba_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'YOBE',
       yobe_lg,
       CAST(REPLACE(yobe_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'bauch',
       bauch_lg,
       CAST(REPLACE(bauch_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'abia',
       abia_lg,
       CAST(REPLACE(abia_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'anambra',
       anambra_lg,
       CAST(REPLACE(anambra_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'ebonyi',
       ebonyi_lg,
       CAST(REPLACE(ebonyi_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'enugu',
       enugu_lg,
       CAST(REPLACE(enugu_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'imo',
       imo_lg,
       CAST(REPLACE(imo_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

ORDER BY population DESC
LIMIT 10;


-- CREATING A VIEW
CREATE VIEW nigeria_lgas AS
SELECT 'Lagos' AS state,
       lagos_lg AS LGA,
       CAST(REPLACE(lagos_populaton, ',', '') AS UNSIGNED) AS population
FROM nigeria_states_population

UNION ALL

SELECT 'Ogun',
       ogun_lg,
       CAST(REPLACE(ogun_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'Oyo',
       oyo_lg,
       CAST(REPLACE(oyo_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'ONDO',
       ondo_lg,
       CAST(REPLACE(ondo_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'ekiti',
       ekiti_lg,
       CAST(REPLACE(ekiti_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'osun',
       osun_lg,
       CAST(REPLACE(osun_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'kwara',
       kwara_lg,
       CAST(REPLACE(kwara_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'benue',
       benue_lg,
       CAST(REPLACE(benue_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'plateau',
       plateau_lg,
       CAST(REPLACE(plateau_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL
SELECT 'NASARAWA',
       nasarawa_lg,
       CAST(REPLACE(nasarawa_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL
SELECT 'FCT',
       fct_lg,
       CAST(REPLACE(fct_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'kogi',
       kogi_lg,
       CAST(REPLACE(kogi_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'niger',
       niger_lg,
       CAST(REPLACE(niger_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'EDO',
       edo_lg,
       CAST(REPLACE(edo_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'delta',
       delta_lg,
       CAST(REPLACE(delta_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'bayelsa',
       balyelsa_lg,
       CAST(REPLACE(bayelsa_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL
SELECT 'CROSS-RIVER', 
	`cross-river_lg`,
       CAST(REPLACE(`cross-river_population`, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'RIVERS',
       rivers_lg,
       CAST(REPLACE(rivers_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'akwa-ibom',
       `akwa-ibom_lg`,
       CAST(REPLACE(`akwa-ibom_population`, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'kano',
       kano_lg,
       CAST(REPLACE(kano_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'kaduna',
       kaduna_lg,
       CAST(REPLACE(kaduna_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'katsina',
       katsina_lg,
       CAST(REPLACE(katsina_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'SOKOTO',
       Sokoto_lg,
       CAST(REPLACE(sokoto_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'zamfara',
       zamfara_lg,
       CAST(REPLACE(zamfara_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'JIGAWA',
       jigawa_lg,
       CAST(REPLACE(jigawa_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'kebbi',
       kebbi_lg,
       CAST(REPLACE(kebbi_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'ADAMAWA',
       adamawa_lg,
       CAST(REPLACE(adamawa_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'borno',
       borno_lg,
       CAST(REPLACE(borno_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'gombe',
       gombe_lg,
       CAST(REPLACE(gombe_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'TARABA',
       taraba_lg,
       CAST(REPLACE(taraba_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'YOBE',
       yobe_lg,
       CAST(REPLACE(yobe_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'bauch',
       bauch_lg,
       CAST(REPLACE(bauch_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'abia',
       abia_lg,
       CAST(REPLACE(abia_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'anambra',
       anambra_lg,
       CAST(REPLACE(anambra_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'ebonyi',
       ebonyi_lg,
       CAST(REPLACE(ebonyi_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'enugu',
       enugu_lg,
       CAST(REPLACE(enugu_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population

UNION ALL

SELECT 'imo',
       imo_lg,
       CAST(REPLACE(imo_population, ',', '') AS UNSIGNED)
FROM nigeria_states_population;





-- FINDING DUPLICATES USING ALREADY CREATED VIEW
SELECT
    population,
    GROUP_CONCAT(CONCAT(state, ' - ', LGA) SEPARATOR ', ') AS lgas,
    COUNT(*) AS frequency
FROM nigeria_lgas
GROUP BY population
HAVING COUNT(*) > 1
ORDER BY frequency DESC, population DESC;






-- FINDING  AVERAGE POPULATION(TO SEE AVERAGE FOR OTHER STATES, JUST CHANGE THE SELECT AND GROUP BY STATEMENTS TO THE STATES YOU WANT TO SEE)
SELECT rivers_lg, AVG(rivers_population) AS avg_lga_population 
FROM nigeria_states_population 
GROUP BY rivers_lg 
ORDER BY avg_lga_population DESC;





-- LGAs greater than 100000
SELECT state, LGA, population
FROM nigeria_lgas
WHERE population > 1000000
ORDER BY population DESC;




-- TOTAL POPULATION
SELECT
    SUM(population) AS total_nigeria_population
FROM nigeria_lgas;





-- TOTATAL POPULATION FROR EACH STATE
SELECT
    state,
    SUM(population) AS total_population
FROM nigeria_lgas
GROUP BY state
ORDER BY total_population DESC;
