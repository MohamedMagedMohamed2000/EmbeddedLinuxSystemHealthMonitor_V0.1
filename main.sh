#!/usr/bin/env  bash

source ./Modules/CpuInfo.sh
source ./Modules/DiskInfo.sh
source ./Modules/Memory_info.sh
source ./Modules/Network_Info.sh
source ./Modules/System_logs_Info.sh
source ./Modules/Linux_System_logs_Info.sh

counter=1
DoYouWantContinue(){
echo -e "\e[32m===>Do You Want to continue
===> for Yes  Press [1]
===> for No   Press [2]\e[0m"
read -r  num
if (( num == 1 ));then
((counter++))
main
elif (( num == 2 ));then
counter=0
echo "Thank you for using our Program"
exit 0
elif (( num !=1 && num !=2 ));then
echo "Please enter a vaild option"
DoYouWantContinue
fi
}

create_Logs_Reports(){
if (( counter != 0 ));then
echo "New Sesion Start $(date +%Y-%m-%d--%H-%M)" >> ./Logs/logs.txt
touch ./Reports/file_$(date +%Y-%m-%d--%H-%M)
file_Name=$(ls -lrt ./Reports/ |awk '{print $9}'|tail -n 1) #to get the last file created
echo "$file_Name"
else
echo "$file_Name"
fi
}
main(){
echo -e "\e[32m
==========================================================
EMBEDDED LINUX SYSTEM MONITOR HEALTH
==========================================================
[1] Cpu     Information
[2] Disk    Information
[3] Memory  Information
[4] Network Information
[5] Running Services
[6] System  logs
[7] Linux System Logs
[8] Generate Full Report
[0] Exit
==========================================================\e[5;0m "
read -r -p "Enter Your Choice Please " option
sleep 1
case "$option" in
0)
File=$(create_Logs_Reports)
echo "0" 2>&1 |tee -a ./Reports/$File
exit 0
;;
1)
echo "Your Choice Is [1] Cpu Information."
File=$(create_Logs_Reports)
CpuInfo 2>&1|tee -a ./Reports/$File
DoYouWantContinue|tee -a ./Reports/$File
;;
2)
echo "Your Choice [2] Disk   Information."
File=$(create_Logs_Reports)
DiskInfo 2>&1|tee -a ./Reports/$File
DoYouWantContinue|tee -a ./Reports/$File
;;
3)
echo "Your Choice [3] Memory  Information."
File=$(create_Logs_Reports)
MEM_info 2>&1|tee -a ./Reports/$File
DoYouWantContinue|tee -a ./Reports/$File
;;
4)
echo "Your Choice [4] Network  Information "
File=$(create_Logs_Reports)
Network_info 2>&1|tee -a ./Reports/$File
DoYouWantContinue|tee -a ./Reports/$File
;;
5)
echo "Your Choice [5] Running Services "
File=$(create_Logs_Reports)
Running_Services 2>&1|tee -a ./Reports/$File
DoYouWantContinue|tee -a ./Reports/$File
;;
6)
echo "Your Choice [6] System logs"
SYS_Logs_Info 
DoYouWantContinue
;;
7)
File=$(create_Logs_Reports)
echo "Your Choice Is [7] Linux System Logs."
LinuxSystemLogs
DoYouWantContinue
;;
8)
echo "Your Choice [8] Generate Full Report "
File=$(create_Logs_Reports)
CpuInfo 2>&1|tee -a ./Reports/$File
echo " "
DiskInfo 2>&1|tee -a ./Reports/$File
echo " "
MEM_info 2>&1|tee -a ./Reports/$File
echo " "
Network_info 2>&1|tee -a ./Reports/$File
DoYouWantContinue|tee -a ./Reports/$File
;;
*)
echo "Please Enter Valid Option"
DoYouWantContinue|tee -a ./Reports/$File
;;
esac

}

if (( counter == 1 ));then
main
fi
