Tanzania Dynamic Mobility Atlas: Big Data Analysis
Spatial Infrastructure Optimization using PostgreSQL, R, and QGIS

 Executive Summary:
This project analyzes a simulated dataset of 500,000 Call Detail Records (CDRs) in Dar es Salaam to identify urban mobility patterns. By integrating a relational database (PostGIS) with statistical modeling (R), I identified critical network bottlenecks and assessed the impact of urban zoning on telecommunication behavior.

 Tech Stack:
•	Database: PostgreSQL 15 + PostGIS (Spatial storage & indexing)
•	Analysis: R Programming (ANOVA, Time-series aggregation)
•	Visualization: ggplot2 (R) & QGIS (Spatial Heatmaps)
•	Data Engineering: Python (Data generation & synthetic modeling)

Key Findings & Statistical Analysis:
1. Urban Zone Impact (ANOVA Test)
Question: Does the geographic zone (Business vs. Residential) significantly affect call behavior?
•	Result: Pr(>F) = 0.347.
•	Insight: In this simulation, the p-value is greater than 0.05, suggesting that while call durations vary, the Area Type alone is not a statistically significant predictor of call length. This indicates a "Homogeneous Usage Pattern" across Dar es Salaam, suggesting that infrastructure needs are uniform rather than zone-specific.
2. The Digital Pulse (Temporal Analysis)
Question: At what times does the network face the highest risk of failure?
•	Peak Observation: The network experiences a "Triple Peak" pattern: 
o	Morning Peak: 08:00 - 09:00
o	Mid-day Peak: 12:00 - 13:00
o	Evening Peak: 16:00 (The highest point reaching nearly 40,000 pings per hour).
•	Actionable Insight: Maintenance windows should be strictly scheduled between 00:00 and 04:00, where traffic is near zero.
3. Critical Infrastructure (Tower Load)
Question: Which physical locations are currently "Overloaded"?
•	Top Tower: TWR_UBUNGO (100,093 pings).
•	Status: Overloaded.
•	Recommendation: TWR_UBUNGO and TWR_MASAKI account for the highest traffic density. Any network upgrade budget should prioritize these two locations to prevent service degradation in the Transport and Residential sectors.

Project Structure:
•	/data: Raw CSV files (Tower metadata and CDR pings).
•   /maps: QGIS map exports
•	/scripts: Python generation script and R analysis master file.
•	/sql: Database schema and PostGIS geometry update queries.
•	/outputs: High-resolution boxplots and line graphs.

How to Reproduce:
1.	Database: Run sql/setup.sql to create tables and activate PostGIS.
2.	Import: Use the pgAdmin Import tool to load the 500k rows.
3.	Analysis: Open scripts/analysis.R and update your database credentials to generate the statistical summaries.
4.	Mapping: Connect QGIS to the spatial_results_summary table to visualize tower density.

About the Author:
I am a third-year Official Statistics student at the Eastern Africa Statistical Training Centre (EASTC). This project demonstrates my ability to handle large datasets, to perform spatial joins, and to provide data-driven recommendations for international organizations like UNICEF or the NBS.

