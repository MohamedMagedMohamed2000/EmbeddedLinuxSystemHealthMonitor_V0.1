#!/bin/usr/env bash

RAM_Total_Capacity=$(free -h| grep -i mem|awk '{print $2}')
RAM_Used_Space=$(free -h| grep -i mem|awk '{print $3}')
RAM_Free_Space=$(free -h| grep -i mem|awk '{print $4}')
RAM_Available_Space=$(free -h| grep -i mem|awk '{print $7}')
SWAP_Total_Capacity=$(free -h| grep -i swap|awk '{print $2}')
SWAP_Free_Space=$(free -h| grep -i swap|awk '{print $4}')
# I used the Free command to get the MEM information
MEM_info(){
echo -e "\e[32m========================================
          Memory Information
========================================\e[0m "
echo -e "RAM_Total_Capacity= " $RAM_Total_Capacity
echo -e "RAM_Used_Space= " $RAM_Used_Space 
echo -e "RAM_Free_Space= " $RAM_Free_Space 
echo -e "RAM_Available_Space= " $RAM_Available_Space
echo -e "SWAP_Total_Capacity= " $SWAP_Total_Capacity
echo -e "SWAP_Free_Space= " $SWAP_Free_Space
}

