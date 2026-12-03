-- F1 Driver Performance Project | 2015-2025
-- SQLite SQL script. Run from SQLite CLI after placing the source CSV beside this script.
-- Example:
-- sqlite3 f1_performance.db
-- .mode csv
-- .import --skip 1 f1db-races-race-results.csv raw_race_results
-- Then run this script: .read F1_SQL_Cleaning_Transformation_2015_2025.sql

DROP TABLE IF EXISTS race_results_clean;
CREATE TABLE race_results_clean AS
SELECT
  CAST(raceId AS INTEGER) AS race_id,
  CAST(year AS INTEGER) AS season,
  CAST(round AS INTEGER) AS round_number,
  TRIM(driverId) AS driver_id,
  TRIM(constructorId) AS constructor_id,
  UPPER(TRIM(positionText)) AS position_text,
  CAST(NULLIF(positionNumber, '') AS INTEGER) AS finish_position,
  CAST(NULLIF(gridPositionNumber, '') AS INTEGER) AS grid_position,
  CAST(COALESCE(NULLIF(points, ''), '0') AS REAL) AS points,
  CAST(NULLIF(laps, '') AS INTEGER) AS laps,
  CAST(NULLIF(positionsGained, '') AS INTEGER) AS positions_gained,
  CASE WHEN UPPER(TRIM(positionText)) = 'DNF' THEN 1 ELSE 0 END AS is_dnf
FROM raw_race_results
WHERE CAST(year AS INTEGER) BETWEEN 2015 AND 2025
  AND raceId IS NOT NULL
  AND driverId IS NOT NULL;

CREATE INDEX IF NOT EXISTS idx_clean_season ON race_results_clean(season);
CREATE INDEX IF NOT EXISTS idx_clean_driver ON race_results_clean(driver_id);
CREATE INDEX IF NOT EXISTS idx_clean_constructor ON race_results_clean(constructor_id);
CREATE INDEX IF NOT EXISTS idx_clean_race ON race_results_clean(race_id);

-- Data quality checks
SELECT COUNT(*) AS row_count FROM race_results_clean;
SELECT COUNT(DISTINCT race_id) AS unique_races FROM race_results_clean;
SELECT COUNT(DISTINCT driver_id) AS unique_drivers FROM race_results_clean;
SELECT COUNT(DISTINCT constructor_id) AS unique_constructors FROM race_results_clean;
SELECT COUNT(*) AS duplicate_race_driver_keys
FROM (
  SELECT race_id, driver_id, COUNT(*) AS n
  FROM race_results_clean GROUP BY race_id, driver_id HAVING COUNT(*) > 1
);

-- Driver season summary
DROP VIEW IF EXISTS vw_driver_season;
CREATE VIEW vw_driver_season AS
SELECT season, driver_id,
       SUM(points) AS total_points,
       SUM(CASE WHEN finish_position = 1 THEN 1 ELSE 0 END) AS wins,
       SUM(CASE WHEN finish_position BETWEEN 1 AND 3 THEN 1 ELSE 0 END) AS podiums,
       SUM(is_dnf) AS dnfs,
       SUM(CASE WHEN grid_position IS NOT NULL THEN 1 ELSE 0 END) AS starts_proxy
FROM race_results_clean
GROUP BY season, driver_id;

-- Constructor season summary
DROP VIEW IF EXISTS vw_constructor_season;
CREATE VIEW vw_constructor_season AS
SELECT season, constructor_id,
       SUM(points) AS total_points,
       SUM(CASE WHEN finish_position = 1 THEN 1 ELSE 0 END) AS wins,
       SUM(CASE WHEN finish_position BETWEEN 1 AND 3 THEN 1 ELSE 0 END) AS podiums,
       SUM(is_dnf) AS dnfs
FROM race_results_clean
GROUP BY season, constructor_id;

-- Overall driver leaderboard
SELECT driver_id, SUM(total_points) AS points, SUM(wins) AS wins,
       SUM(podiums) AS podiums, SUM(dnfs) AS dnfs
FROM vw_driver_season
GROUP BY driver_id
ORDER BY points DESC;
