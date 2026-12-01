#!/usr/bin/env bash

Disks_Number=$(lsblk -l |grep -w disk|wc -l)
Disks_Name=($(lsblk -l |awk '{printf $1 "\t" $4 "\t" $6 "\n"}'|grep -w disk|awk '{print  $1}'))
Disk_Physical_Size=($(lsblk -l |awk '{printf $1 "\t" $4 "\t" $6 "\n"}'|grep -w disk|awk '{print $2}'))
DiskInfo(){
echo -e "\e[31m
====================================
       Disk  Info
====================================
\e[0m"
num=0
max="$Disks_Number"
for ((i=0;i<max;i++));do # I use a loop to getthe inormation to each one 
((num++))
Disk_Total_Capacity=$(df -hT|grep ${Disks_Name[i]}|awk '{print $3}')
Disk_Usage=$(df -hT|grep ${Disks_Name[i]}|awk '{print $4}')
Disk_Free=$(df -hT|grep ${Disks_Name[i]}|awk '{print $5}')
Disk_Usage_Percent=$(df -hT|grep ${Disks_Name[i]}|awk '{print $6}')
Disk_Partitions_Num=$(lsblk -l|grep ${Disks_Name[i]}|tail -n +2 |wc -l)
echo -e "=============================\n" 
printf  "Disk_name_number_%d: %s\n" "$num" "${Disks_Name[i]}"
printf  "Disk_Physical_Size = %s\n" "${Disk_Physical_Size[i]}"
echo -e "Disk_Total_Capacity =  " "${Disk_Total_Capacity}"
echo -e "Disk_used_Space = " "${Disk_Usage}"
echo -e "Disk_Free_Space = " "${Disk_Free}"
echo -e "Disk_Usage_Percent = " "${Disk_Usage_Percent}"
echo -e "Partitions_Number:  " "${Disk_Partitions_Num}"

done
echo -e "============================="
echo "You have $num Disk"
num=0
}

