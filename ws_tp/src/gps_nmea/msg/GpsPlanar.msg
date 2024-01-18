Header header

# Position type
# 0 : Transform type not available or invalid
# 1 : Local geographic planar conversion
# 2 : Local UTM planar conversion
uint8 TRANSFORM_TYPE_INVALID = 0
uint8 TRANSFORM_TYPE_LOCAL_PLANAR = 1
uint8 TRANSFORM_TYPE_UTM = 2
uint8 TRANSFORM_TYPE_LAMBERT2E = 3
uint8 transform_type              

float64 east
float64 north
float64 up
