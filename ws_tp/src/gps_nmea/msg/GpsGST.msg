Header header

bool time_enabled
bool stdev_range_enabled
bool stdev_semimajor_enabled
bool stdev_semiminor_enabled
bool semimajor_orientation_enabled
bool stdev_latitude_enabled
bool stdev_longitude_enabled
bool stdev_altitude_enabled

# Source GPS Fix
# 0 : Only GPS satellites are used
# 1 : Only GLONASS satellites are used
# 2 : Several constellations (GPS, SBAS, GLONASS) are used.
uint8 SATELLITE_SOURCE_GPS = 0
uint8 SATELLITE_SOURCE_GLONASS = 1
uint8 SATELLITE_SOURCE_SEVERAL = 2
uint8 source

# Current UTC time of position
time time
# RMS value of standard deviation of range inputs (DGNSS corrections included), in meters
float64 stdev_range
# Standard deviation of semi-major axis of error ellipse, in meters
float64 stdev_semimajor
# Standard deviation of semi-minor axis of error ellipse, in meters
float64 stdev_semiminor
# Orientation of semi-major axis of error ellipse, in degrees from true North
float64 semimajor_orientation
# Standard deviation of latitude error, in meters
float64 stdev_latitude
# Standard deviation of longitude error, in meters
float64 stdev_longitude
# Standard deviation of altitude error, in meters
float64 stdev_altitude
