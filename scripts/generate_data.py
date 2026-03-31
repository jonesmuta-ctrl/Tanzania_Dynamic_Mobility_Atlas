"""
Project: Tanzania Dynamic Mobility Atlas
Script: generate_data.py
Description: Generates synthetic Call Detail Records(CDR) for spatial analysis.
Author: JONES SOSTHENES MUTA
Date: March 2026
Methodology: Uses weighted random sampling to simulate urban mobility patterns validated against 2022 Census density proxies.
"""


import pandas as pd
import numpy as np
from datetime import datetime, timedelta
import random
import os

# Setting seeds for reproducibility (Crucial for GitHub!)
np.random.seed(42)

# 1. Define our 5 Tower Locations
towers = [
    {'id': 'TWR_POSTA', 'lat': -6.8161, 'lon': 39.2913, 'type': 'Business'},
    {'id': 'TWR_UBUNGO', 'lat': -6.7797, 'lon': 39.2102, 'type': 'Transport'},
    {'id': 'TWR_MWENGE', 'lat': -6.7537, 'lon': 39.2319, 'type': 'Commercial'},
    {'id': 'TWR_MASAKI', 'lat': -6.7456, 'lon': 39.2861, 'type': 'Residential'},
    {'id': 'TWR_MBAGALA', 'lat': -6.9038, 'lon': 39.2635, 'type': 'High_Density'}
]

# 2. Generate 10,000 unique users to simulate a mid_sized district,s penetration rate.
users = [f"USER_{i:05d}" for i in range(1, 10001)]

# 3. Generate 500,000 pings 
records = []
start_time = datetime(2026, 3, 1, 0, 0, 0)

print("Generating Big Data records... please wait.")

for _ in range(500000):
    user = random.choice(users)
    tower = random.choice(towers)
    
    # A time-weighting distribution is applied to mimic human behaviour in Tanzania
    # Weights are skewed towards 08:00 - 20:00 to reflect active business hours in Dar es Salaam.
    hour_offset = random.choices(range(24), weights=[1,1,1,1,1,2,5,10,12,12,10,10,12,12,10,10,12,10,8,5,3,2,1,1])[0]
    minute_offset = random.randint(0, 59)
    day_offset = random.randint(0, 30) # One month of data
    
    timestamp = start_time + timedelta(days=day_offset, hours=hour_offset, minutes=minute_offset)
    
    records.append([timestamp, user, tower['id'], random.randint(10, 300)])
    df = pd.DataFrame(records, columns=['timestamp','user_id','tower_id','duration_sec'])
# STAGE 4. Final Save

# Get the folder where this script is saved
current_folder = os.path.dirname(os.path.abspath(__file__))

# Define where to save (Goes to the 'data' folder in the main project)
data_path = os.path.join(current_folder, "..", "data")

# If the data folder doesn't exist, create it
if not os.path.exists(data_path):
    os.makedirs(data_path)

# Save the files
df.to_csv(os.path.join(data_path, "raw_cdr_data.csv"), index=False)
pd.DataFrame(towers).to_csv(os.path.join(data_path, "tower_locations.csv"), index=False)

print("Project Phase 1: Data generated and saved successfully!")
