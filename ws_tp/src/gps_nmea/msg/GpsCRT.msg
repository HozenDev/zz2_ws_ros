Header header

bool position_mode_enabled
bool count_enabled
bool time_enabled
bool ecef_x_enabled
bool ecef_y_enabled
bool ecef_z_enabled
bool clock_offset_enabled
bool v_x_enabled
bool v_y_enabled
bool v_z_enabled
bool clock_drift_enabled
bool pdop_enabled
bool hdop_enabled
bool vdop_enabled
bool tdop_enabled
bool firmware_enabled

# Position Mode
# 0 : Autonomous
# 1 : RTCM or SBAS differential
# 2 : RTK float
# 3 : RTK fixed
uint8 POSITION_MODE_AUTONOMOUS = 0
uint8 POSITION_MODE_RTCM = 1
uint8 POSITION_MODE_RTKFLOAT = 2
uint8 POSITION_MODE_RTKFIXED = 3
uint8 position_mode

# Count of SVs used in position computation
uint8 count
# UTC time
time time
# ECEF X coordinate, in meters
float64 ecef_x
# ECEF Y coordinate, in meters
float64 ecef_y
# ECEF Z coordinate, in meters
float64 ecef_z
# Receiver clock offset, in meters
float64 clock_offset
# Velocity vector, X component, in m/s
float64 v_x
# Velocity vector, Y component, in m/s
float64 v_y
# Velocity vector, Z component, in m/s
float64 v_z
# Receiver clock drift, in m/s
float64 clock_drift
# Positional dilution of precision
float64 pdop
# Horizontal dilution of precision
float64 hdop
# Vertical dilution of precision
float64 vdop
# Time dilution of precision
float64 tdop
# Firmware version ID (4 letters)
char[5] firmware

