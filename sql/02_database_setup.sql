-- Enable Spatial Capabilities
CREATE EXTENSION IF NOT EXISTS postgis;

-- Create the Tower Metadata Table
CREATE TABLE tower_metadata (
    Tower_id VARCHAR(20) PRIMARY KEY,
    Lat DOUBLE PRECISION,
    Lon DOUBLE PRECISION,
    Area_type VARCHAR(50),
    Geom GEOMETRY(Point, 4326))

--  Create the Main Big Data Table
CREATE TABLE mobile_traffic (
    Timestamp TIMESTAMP,
    User_id VARCHAR(20),
    Tower_id VARCHAR(20),
    Duration_sec INT
SELECT * FROM tower_metadata;
SELECT * FROM mobile_traffic
ORDER BY timestamp DESC
LIMIT 10;

-- This query links 500k pings to their physical locations and area types
SELECT 
    t.area_type, 
    COUNT(m.user_id) as total_pings,
    ROUND(AVG(m.duration_sec), 2) as avg_call_time_sec
FROM tower_metadata t
JOIN mobile_traffic m ON t.tower_id = m.tower_id
GROUP BY t.area_type
ORDER BY total_pings DESC;

-- This updates the table by creating map points
UPDATE tower_metadata 
SET geom = ST_SetSRID(ST_MakePoint(Lon, Lat), 4326);
SELECT tower_id, Lat, Lon, ST_AsText(geom) as map_point
FROM tower_metadata;


