Header header

bool cog_true_enabled
bool cog_magnetic_enabled
bool sog_knots_enabled
bool sog_kmh_enabled
bool mode_enabled

#Course over ground orientation with respect to true north
float64 cog_true
# Course over ground orientation with respect to magnetic north
float64 cog_magnetic
# Speed over ground in knots
float64 sog_knots
#Speed over ground in km/h
float64 sog_kmh

#GPS mode 
# 0 : Autonomous mode
# 1 : Differential mode
# 2 : Data not valid
uint8 GPS_MODE_AUTONOMOUS = 0
uint8 GPS_MODE_DIFFERENTIAL = 1
uint8 GPS_MODE_INVALID = 2
uint8 mode
