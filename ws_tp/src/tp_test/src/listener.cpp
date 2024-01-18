#include <ros/ros.h>
#include <nav_msgs/Odometry.h>
#include <nav_msgs/Path.h>

#include "tp_msgs/Sinus.h"

#include <cmath>

ofstream results("results.csv");

void odometry_callback(const geometry_msgs::PoseStamped::ConstPtr & msg)
{
    std::cout << "Odometry callback\n"
    results << msg->pose.pose.position.x << "," << msg->pose.pose.position.y << ",";
}

void gps_rtk_callback(const geometry_msgs::PoseStamped::ConstPtr& msg)
{
    std::cout << "Rtk callback\n"
    results << msg->pose.position.x << "," << msg->pose.position.y << "\n";
}

void gps_natural_callback(const geometry_msgs::PoseStamped::ConstPtr& msg)
{
    std::cout << "Natural callback\n"
    results << msg->pose.position.x << "," << msg->pose.position.y << ",";
}

int main(int argc, char ** argv)
{
    ros::init(argc, argv, "bag_pavin_listener"); 

    ros::NodeHandle n;

    ros::Subscriber odom_sub = n.subscribe("/path_odom_robot", 1000, odometry_callback);
    ros::Subscriber gps_rtk_sub = n.subscribe("/path_gps", 1000, gps_rtk_callback);
    ros::Subscriber gps_natural_sub = n.subscribe("/path_gps_natural", 1000, gps_natural_callback);

    ros::Rate loop_rate(10); // 10 Hz

    while(ros::ok())
    {
        ros::spinOnce();
        loop_rate.sleep();
    }

    return 0;
}
