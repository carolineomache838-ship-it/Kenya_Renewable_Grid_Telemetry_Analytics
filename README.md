# Kenya_Renewable_GKenya Renewable Grid & Turbine Telemetry Control Room (SQL → Excel → Power BI)

An end-to-end Engineering & Energy Data Analytics pipeline modeling real-time sensor telemetry across major Kenyan renewable power plants (Olkaria Geothermal, Lake Turkana Wind, and Garissa Solar). Built using SQL, Microsoft Excel, and Power BI Desktop to monitor megawatt generation, calculate equipment capacity factors, and flag predictive maintenance alerts before hardware failures occur.

Engineering & Physics Architecture

1. SQL (renewable_grid_telemetry.sql):
	• Structured a relational turbine_telemetry table tracking asset IDs (TURB-01 to INV-02), rated capacities (MW), actual power generation (MW), bearing temperatures (°C), and mechanical vibration (mm/s).
	• Applied physics-based Capacity Factor calculations (Actual Output ÷ Rated Capacity × 100) and multi-condition CASE WHEN thresholds (bearing_temp_c > 85°C OR vibration_mm_s > 4.5 mm/s) to classify equipment into Critical, Warning, and Healthy operational states.
2. Microsoft Excel (renewable_grid_telemetry.xlsx):
	• Structured the cleaned SQL telemetry logs into an official Excel Table (TelemetryTable) and built a Plant_Summary cross-validation sheet using COUNTIF, SUMIFS, and COUNTIFS formulas to audit power output and critical alert counts per power plant.
3. Power BI Desktop (Renewable_Grid_Telemetry_Dashboard.pbix):
	• Created custom DAX KPI measures (Total Output (MW), Fleet Efficiency %, Peak Temp C, and Critical Alerts) powering an interactive Control Room Dashboard with energy-source slicing (Geothermal, Wind, Solar) and machine health distribution visuals.

Control Room Dashboard & Key Engineering Findings

• Total Grid Output & Fleet Efficiency: Generated 732 MW across 12 telemetry logs at an overall fleet capacity factor of 79.6% (0.80).
• Power Plant Generation Breakdown:
	• Olkaria Geothermal: 315 MW total output (2 Critical overheating/vibration alerts on TURB-02, peaking at 96.0°C and 6.1 mm/s vibration).
	• Lake Turkana Wind: 251 MW total output (2 Critical alerts on TURB-04, peaking at 91.0°C and 5.2 mm/s vibration).
	• Garissa Solar: 166 MW total output (0 Critical alerts; peak inverter temp remained safely at 82.0°C).
• Predictive Maintenance Actionability: Isolating TURB-02 and TURB-04 immediately pinpoints which physical turbines require preventive bearing lubrication and alignment inspection before unplanned downtime occurs.

Repository Contents

• renewable_grid_telemetry.sql — SQL schema, Kenyan power grid telemetry logs, and engineering queries
• renewable_grid_telemetry.xlsx — Structured Excel dataset (TelemetryTable) & SUMIFS/COUNTIFS plant verification sheet
• Renewable_Grid_Telemetry_Dashboard.pbix — Interactive Power BI Control Room report
• grid_telemetry_dashboard.png — Control Room dashboard screenshotrid_Telemetry_Analytics
