Header header

bool time_enabled
bool position_enabled
bool position_type_enabled
bool satellites_enabled
bool hdop_enabled
bool altitude_enabled
bool geoidal_separation_enabled
bool diff_age_enabled
bool base_id_enabled

# Current UTC time
time time
# WGS84 latitude and longitude
WGS84 position  

# Position type
# 0 : Position not available or invalid
# 1 : Autonomous position
# 2 : RTCM Differential SBAS Differential
# 4 : RTK fixed
# 5 : RTK float

uint8 POSITION_TYPE_INVALID = 0
uint8 POSITION_TYPE_AUTONOMOUS = 1
uint8 POSITION_TYPE_DIFFERENTIAL = 2
uint8 POSITION_TYPE_RTKFIXED = 4
uint8 POSITION_TYPE_RTKFLOAT = 5
uint8 position_type              

# Number of GNSS Satellites being used in the position computation
uint8 satellites  
# Horizontal dilution of precision
float64 hdop 
# Altitude, in meters, above mean seal level
float64 altitude
# Geoidal separation in meters
float64 geoidal_separation 
# Age of differential corrections, in seconds
duration diff_age
# Base station ID (RTCM only)
uint8 base_station_id