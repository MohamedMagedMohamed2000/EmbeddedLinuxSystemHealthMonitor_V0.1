#!/usr/bin/env bash


#We here grep all the information we need berfore the functions starts
cpu_architure=$(uname -m)
cpu_modle=$(grep -iE '^(model name|hardware|cpu model|processor|cpu part|model)[[:space:]]*:' /proc/cpuinfo |sort -u|cut -d : -f 2|grep -i [a..z])
#Note: I tried to make cpu_modle vaild for any arch
cpu_cores=$(nproc)
cpu_vendor=$(cat /proc/cpuinfo |grep -iE "vendor"|uniq |awk '{print $3}') #If exsist
Cpu_Current_Running_Service=($(systemctl list-units --type=service --state=running --no-legend|awk '{print   $1}'))
Cpu_Current_Running_Service_Number=${#Cpu_Current_Running_Service[@]} #that will return number of elements of that array.
Cpu_USAGE=$(top -bn1|grep "Cpu(s)"|awk '{print 100 - $8"%"}') #that to get a snapshot on that second and from id(idel) ican calculate cpu usaeg

CpuInfo(){
echo -e "\e[32m======================================\e[6;0m"
echo -e "\e[32m         CPU Information              \e[6;0m"
echo -e "\e[32m======================================\e[6;0m"
echo  "
==> Cpu_Archtiure = "$cpu_architure"
==> Cpu_Modle     ="$cpu_modle" 
==> Cores_Number  = "$cpu_cores"
==> Cpu_USAGE= "$Cpu_USAGE""
[[ -n "$cpu_vendor" ]] && printf "==> CPU_Vender : %s" "$cpu_vendor"
Running_Services
}
Running_Services(){
echo " "
echo -e "\e[34m======================================\e[6;0m"
echo -e "\e[34m         Running Services             \e[6;0m"
echo -e "\e[34m======================================\e[6;0m"
echo -e "\e[35m
==> Cpu_Current_Running_Service_Number="$Cpu_Current_Running_Service_Number"
===============================================
==> Cpu_Current_Running_Service :
===============================================
\e[0m "
m=0
for i in ${Cpu_Current_Running_Service[@]};do
((m++))
echo -e "$m-$i"
echo "====================================="
done
m=0

}

