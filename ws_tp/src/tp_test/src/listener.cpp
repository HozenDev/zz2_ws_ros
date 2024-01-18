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
std::mutex results_mutex;

void odometry_callback(const nav_msgs::Path::ConstPtr & msg)
{
    results_mutex.lock();
    std::cout << "Odometry callback\n";
    results << msg->poses[counter].pose.position.x << "," << msg->poses[counter].pose.position.y << ",";
    results_mutex.unlock();
}

void gps_rtk_callback(const nav_msgs::Path::ConstPtr& msg)
{
    results_mutex.lock();
    std::cout << "Rtk callback\n";
    results << msg->poses[counter].pose.position.x << "," << msg->poses[counter].pose.position.y << "\n";
    counter++;
    results_mutex.unlock();
}

void gps_natural_callback(const nav_msgs::Path::ConstPtr& msg)
{
    results_mutex.lock();
    std::cout << "Natural callback\n";
    results << msg->poses[counter].pose.position.x << "," << msg->poses[counter].pose.position.y << ",";
    results_mutex.unlock();
}

int main(int argc, char ** argv)
{
    ros::init(argc, argv, "bag_pavin_listener"); 

    ros::NodeHandle n;

    results.open("results.csv");
    counter = 0;

    ros::Subscriber odom_sub = n.subscribe("/path_odom_robot", 1000, odometry_callback);
    ros::Subscriber gps_rtk_sub = n.subscribe("/path_gps", 1000, gps_rtk_callback);
    ros::Subscriber gps_natural_sub = n.subscribe("/path_gps_natural", 1000, gps_natural_callback);

    ros::Rate loop_rate(300); // 300 Hz

    while(ros::ok())
    {
        ros::spinOnce();
        loop_rate.sleep();
    }

    return 0;
}
