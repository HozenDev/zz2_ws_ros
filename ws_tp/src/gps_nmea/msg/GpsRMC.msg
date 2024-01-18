Header header

bool time_enabled
bool position_valid_enabled
bool position_enabled
bool speedOverGround_enabled
bool trackAngle_enabled
bool date_enabled
bool magneticVariation_enabled
bool mode_enabled

# Current UTC time
time time

# Position Status
# 0 : NAV Receiver warning
# 1 : Valid position
uint8 POSITION_VALID_VOID = 0
uint8 POSITION_VALID_ACTIVE = 1
uint8 position_valid

# WGS84 latitude and longitude
WGS84 position
# Vitesse curviligne (m/s)
float64 speedOverGround
# Cap en degres (0deg=360deg is north)
float64 trackAngle

# Current UTC date
Date_gps date
# Magnetic variation
float64  magneticVariation

# Magnetic variation magnetic_var_direction
uint8 MAGNETIC_VARIATION_EAST = 0
uint8 MAGNETIC_VARIATION_WEST = 1
uint8 magnetic_var_direction

# Position mode
# 0 : Data not valid
# 1 : Autonomous mode
# 2 : Differential mode
# 3 : Estimated mode
uint8 GPS_ENABLED_MODE_INVALID = 0
uint8 GPS_ENABLED_MODE_AUTONOMOUS = 1
uint8 GPS_ENABLED_MODE_DIFFERENTIAL = 2
uint8 GPS_ENABLED_MODE_ESTIMATED = 3
uint8 mode
