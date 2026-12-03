
#q1

SELECT attack_type,
       COUNT(*) AS incidents,
       ROUND(SUM(financial_loss_musd), 2) AS total_loss_musd,
       ROUND(AVG(financial_loss_musd), 2) AS avg_loss_musd
FROM main.cyber.incidents
GROUP BY attack_type
ORDER BY total_loss_musd DESC;

#q2

WITH yearly AS (
  SELECT year,
         COUNT(*) AS incidents,
         ROUND(SUM(financial_loss_musd), 2) AS total_loss_musd
  FROM main.cyber.incidents
  GROUP BY year
)
SELECT year,
       incidents,
       total_loss_musd,
       ROUND((total_loss_musd - LAG(total_loss_musd) OVER (ORDER BY year))
             / LAG(total_loss_musd) OVER (ORDER BY year) * 100, 1) AS loss_change_pct
FROM yearly
ORDER BY year;

#q3
SELECT target_industry,
       COUNT(*) AS incidents,
       ROUND(AVG(resolution_hours), 1) AS avg_resolution_hours,
       SUM(affected_users) AS total_affected_users
FROM main.cyber.incidents
GROUP BY target_industry
ORDER BY incidents DESC;

#q4
SELECT defense_mechanism,
       COUNT(*) AS incidents,
       ROUND(AVG(resolution_hours), 1) AS avg_resolution_hours,
       ROUND(AVG(financial_loss_musd), 2) AS avg_loss_musd
FROM main.cyber.incidents
GROUP BY defense_mechanism
ORDER BY avg_resolution_hours ASC;
