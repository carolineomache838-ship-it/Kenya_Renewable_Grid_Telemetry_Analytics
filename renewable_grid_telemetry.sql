-- 1. Create the Renewable Power Grid & Turbine Telemetry table
CREATE TABLE turbine_telemetry (
reading_id TEXT PRIMARY KEY,
reading_date TEXT,
plant_location TEXT,
energy_source TEXT,
turbine_id TEXT,
rated_capacity_mw REAL,
actual_output_mw REAL,
bearing_temp_c REAL,
vibration_mm_s REAL
);
-- 2. Insert 12 Kenyan power plant telemetry logs
INSERT INTO turbine_telemetry VALUES
('LOG01', '2026-12-01', 'Olkaria Geothermal', 'Geothermal', 'TURB-01', 100, 92, 74.0, 2.1),
('LOG02', '2026-12-02', 'Olkaria Geothermal', 'Geothermal', 'TURB-02', 100, 68, 93.5, 5.4),
('LOG03', '2026-12-03', 'Lake Turkana Wind', 'Wind', 'TURB-03', 80, 74, 65.0, 1.8),
('LOG04', '2026-12-04', 'Lake Turkana Wind', 'Wind', 'TURB-04', 80, 52, 88.0, 4.9),
('LOG05', '2026-12-05', 'Garissa Solar', 'Solar', 'INV-01', 50, 46, 58.0, 0.9),
('LOG06', '2026-12-06', 'Garissa Solar', 'Solar', 'INV-02', 50, 31, 82.0, 3.6),
('LOG07', '2026-12-07', 'Olkaria Geothermal', 'Geothermal', 'TURB-01', 100, 95, 76.0, 2.3),
('LOG08', '2026-12-08', 'Olkaria Geothermal', 'Geothermal', 'TURB-02', 100, 60, 96.0, 6.1),
('LOG09', '2026-12-09', 'Lake Turkana Wind', 'Wind', 'TURB-03', 80, 76, 67.0, 1.9),
('LOG10', '2026-12-10', 'Lake Turkana Wind', 'Wind', 'TURB-04', 80, 49, 91.0, 5.2),
('LOG11', '2026-12-11', 'Garissa Solar', 'Solar', 'INV-01', 50, 48, 60.0, 1.0),
('LOG12', '2026-12-12', 'Garissa Solar', 'Solar', 'INV-02', 50, 41, 79.5, 3.2);
-- 3. Query 1: Calculate Capacity Factor (%) and classify Machine Health Status
SELECT
reading_id,
reading_date,
plant_location,
energy_source,
turbine_id,
rated_capacity_mw,
actual_output_mw,
ROUND(100.0 * actual_output_mw / rated_capacity_mw, 1) AS capacity_factor_pct,
bearing_temp_c,
vibration_mm_s,
CASE
WHEN bearing_temp_c > 85 OR vibration_mm_s > 4.5 THEN 'Critical'
WHEN bearing_temp_c >= 75 OR vibration_mm_s >= 3.0 THEN 'Warning'
ELSE 'Healthy'
END AS machine_status
FROM turbine_telemetry
ORDER BY bearing_temp_c DESC;
-- 4. Query 2: Summarize Total MW Output, Average Efficiency & Critical Alerts by Power Plant
SELECT
plant_location,
energy_source,
COUNT(reading_id) AS total_logs,
SUM(actual_output_mw) AS total_output_mw,
ROUND(AVG(100.0 * actual_output_mw / rated_capacity_mw), 1) AS avg_capacity_factor_pct,
ROUND(MAX(bearing_temp_c), 1) AS peak_temp_c,
SUM(CASE WHEN bearing_temp_c > 85 OR vibration_mm_s > 4.5 THEN 1 ELSE 0 END) AS critical_alerts
FROM turbine_telemetry
GROUP BY plant_location, energy_source
ORDER BY critical_alerts DESC, total_output_mw DESC;