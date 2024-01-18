cmake_minimum_required(VERSION 2.8.3)
project(pavin_drawing)

add_definitions(-std=c++14)

set(DEPS
  gps_nmea
)

find_package(catkin REQUIRED COMPONENTS
  roscpp
  visualization_msgs
  sensor_msgs
  cv_bridge
  roscpp
  std_msgs
  image_transport
  ${DEPS}
)
find_library(gdal_library gdal ${gdal_lib_dir})

#find_package(Qt4 COMPONENTS QtSql QtCore QtGui REQUIRED)
#      set(QT_USE_QTSQL TRUE)
#      include(${QT_USE_FILE})
#      include_directories(${QT_INCLUDE_DIR} ${QT_QTSQL_INCLUDE_DIR})
#      ADD_DEFINITIONS(${QT_DEFINITIONS})   

find_package(Qt5Core REQUIRED)     
find_package(Qt5Sql REQUIRED)
find_package(Qt5Gui REQUIRED)
if (Qt5Core_FOUND)
	message("QT5 FOUND !")
	include_directories(
		${Qt5Core_INCLUDE_DIRS}
		${Qt5Gui_INCLUDE_DIRS}
		${Qt5Sql_INCLUDE_DIRS}
	)
# Use the compile definitions defined in the Qt 5 modules
	add_definitions(${Qt5Core_DEFINITIONS})
	add_definitions(${Qt5Sql_DEFINITIONS})
	add_definitions(${Qt5Gui_DEFINITIONS})    
endif ()

catkin_package(
  INCLUDE_DIRS include
  LIBRARIES ${PROJECT_NAME}
  CATKIN_DEPENDS  ${DEPS}
#  DEPENDS system_lib
)


include_directories(include ${catkin_INCLUDE_DIRS})

add_executable(draw_a_line src/draw_a_line.cpp)
add_executable(${PROJECT_NAME} 
     src/draw_pavin.cpp
     src/map_pavin.cpp)
add_executable(draw_position src/draw_position.cpp)
add_executable(draw_image src/draw_image.cpp)


## Add cmake target dependencies of the executable
add_dependencies(${PROJECT_NAME}
   ${${PROJECT_NAME}_EXPORTED_TARGETS} 
   ${catkin_EXPORTED_TARGETS}
 )

target_link_libraries(draw_a_line ${catkin_LIBRARIES})
target_link_libraries(${PROJECT_NAME} ${catkin_LIBRARIES})
target_link_libraries(draw_position ${catkin_LIBRARIES})
target_link_libraries(draw_image ${catkin_LIBRARIES})

 install(DIRECTORY include/${PROJECT_NAME}/
   DESTINATION ${CATKIN_PACKAGE_INCLUDE_DESTINATION}
   FILES_MATCHING PATTERN "*.h"
   PATTERN ".svn" EXCLUDE
 )

install(DIRECTORY
  map
  launch
  DESTINATION ${CATKIN_PACKAGE_SHARE_DESTINATION}
)

