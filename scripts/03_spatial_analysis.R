# PROJECT: Tanzania Dynamic Mobility Atlas
# PURPOSE: Statistical Analysis of 500,000 CDR Records
# AUTHOR: JONES SOSTHENES MUTA
# DATE: March 2026
rm(list = ls())
setwd("D://Jones Muta//Tanzania_Dynamic_Mobility_Atlas//scripts")

# 1. LOAD LIBRARIES
library(RPostgres)
library(sf)
library(ggplot2)
library(dplyr)

# 2. ESTABLISHING DATABASE CONNECTION
con <- dbConnect(RPostgres::Postgres(), 
                 dbname = 'tanzania_mobility_database', 
                 host = 'localhost', 
                 port = 5432, 
                 user = 'postgres', 
                 password = 'mutalemwa1996')

# 3. DATA RETRIEVAL (The Statistical Join)
# We pull area types and durations for ANOVA, and timestamps for Hourly Pulse
df_main <- dbGetQuery(con, "
    SELECT t.area_type, m.duration_sec, m.timestamp, t.tower_id
    FROM tower_metadata t
    JOIN mobile_traffic m ON t.tower_id = m.tower_id
")

# 4. STATISTICAL SIGNIFICANCE 
# Does geography influence talk time?
anova_result <- aov(duration_sec ~ area_type, data = df_main)
print("--- ANOVA RESULTS ---")
print(summary(anova_result))

# Visualization: Boxplot for Urban Zones
ggplot(df_main, aes(x=area_type, y=duration_sec, fill=area_type)) +
  geom_boxplot(outlier.colour = "red", outlier.shape = 1, alpha=0.7) +
  coord_cartesian(ylim = c(0, 600)) + 
  labs(title="Call Duration Distribution by Urban Zone",
       subtitle="ANOVA Test for Infrastructure Planning",
       x="Zone Type", y="Duration (Seconds)") +
  theme_minimal()
ggsave("../outputs/boxplot_duration.png", width = 10, height = 6, dpi = 300)

# 5. THE HOURLY PULSE /TEMPORAL ANALYSIS
# Extracting hour from the timestamp
df_main$hour <- as.numeric(format(df_main$timestamp, "%H"))

hourly_pulse <- df_main %>%
  group_by(hour) %>%
  summarise(ping_count = n())

# Visualization: Line Graph
ggplot(hourly_pulse, aes(x=hour, y=ping_count)) +
  geom_line(color="#2c3e50", size=1.2) +
  geom_point(color="#e74c3c", size=3) +
  scale_x_continuous(breaks = 0:23) +
  labs(title="The Digital Pulse of Dar es Salaam",
       subtitle="Hourly Traffic Density across 500,000 Records",
       x="Hour of Day (24h)", y="Total Pings") +
  theme_light()
ggsave("../outputs/hourly_pulse.png", width = 10, height = 6, dpi = 300)

# 6. TOWER UTILIZATION (OVERLOAD IDENTIFICATION)
tower_stats <- df_main %>%
  group_by(tower_id, area_type) %>%
  summarise(total_pings = n(),
            avg_duration = mean(duration_sec))

# Define 'Overloaded' as the top 10% of busiest towers
threshold <- quantile(tower_stats$total_pings, 0.90)
tower_stats$status <- ifelse(tower_stats$total_pings >= threshold, "Overloaded", "Normal")

print("--- TOP 5 BUSIEST TOWERS ---")
print(head(tower_stats %>% arrange(desc(total_pings)), 5))

# 7. EXPORTING RESULTS BACK TO DATABASE
dbWriteTable(con, "spatial_results_summary", tower_stats, overwrite = TRUE)

# 8. DISCONNECT
dbDisconnect(con)
print("Analysis Complete. Results exported to PostgreSQL.")

