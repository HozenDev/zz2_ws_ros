#include <cmath>
#include <iterator>
#include <iostream>
#include <fstream>
#include <sstream>
#include <vector>
#include <string>

#include <ros/ros.h>
#include <nav_msgs/Odometry.h>
#include <nav_msgs/Path.h>

std::ofstream results;
int counter;

double odom_x;
double odom_y;
double rtk_x;
double rtk_y;
double nat_x;
double nat_y;

bool odom_done;
bool rtk_done;
bool nat_done;

void odometry_callback(const nav_msgs::Path::ConstPtr & msg)
{
    odom_done = false;
    
    std::cout << "Odometry callback\n";
    odom_x = msg->poses[counter].pose.position.x;
    odom_y = msg->poses[counter].pose.position.y;

    odom_done = true;
}

void gps_rtk_callback(const nav_msgs::Path::ConstPtr& msg)
{
    rtk_done = false;
    
    std::cout << "Rtk callback\n";
    rtk_x = msg->poses[counter].pose.position.x;
    rtk_y = msg->poses[counter].pose.position.y;

    rtk_done = true;
}

void gps_natural_callback(const nav_msgs::Path::ConstPtr& msg)
{
    nat_done = false;
    
    std::cout << "Natural callback\n";
    nat_x = msg->poses[counter].pose.position.x;
    nat_y = msg->poses[counter].pose.position.y;

    nat_done = true;
}

int main(int argc, char ** argv)
{
    ros::init(argc, argv, "bag_pavin_listener"); 

    ros::NodeHandle n;

    results.open("results.csv");
    counter = 0;

    odom_done = false;
    rtk_done = false;
    nat_done = false;

    ros::Subscriber odom_sub = n.subscribe("/path_odom_robot", 1000, odometry_callback);
    ros::Subscriber gps_rtk_sub = n.subscribe("/path_gps", 1000, gps_rtk_callback);
    ros::Subscriber gps_natural_sub = n.subscribe("/path_gps_natural", 1000, gps_natural_callback);

    ros::Rate loop_rate(10); // 300 Hz

    while(ros::ok())
    {
        ros::spinOnce();

	while (!(odom_done && rtk_done && nat_done)) {
	    results << odom_x << "," << odom_y << "," << rtk_x << "," << rtk_y << "," << nat_x << "," << nat_y << "\n";
	}
	
        loop_rate.sleep();
    }

    return 0;
}
