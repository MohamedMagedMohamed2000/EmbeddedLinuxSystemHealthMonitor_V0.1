#!/usr/bin/env bash



# /sys/class/net hold all network information of your sys
Network_Interface_Name=($(ls /sys/class/net))
Network_Interface_Number=${#Network_Interface_Name[@]}

Network_Interface_Info(){
echo -e "\e[34m===============================
      Network Interface Information
===============================\e[0m"
printf "you have %d number of Network Interface\n" "$Network_Interface_Number"
num=0
for ((i=0;i<Network_Interface_Number;i++));do
((num++))
echo -e "\e[34m==================================\e[0m"
printf "Network_Interface_name_%d : %s \n" $num  ${Network_Interface_Name[i]}
case $(cat /sys/class/net/"${Network_Interface_Name[i]}"/type) in # In that file i noticed that it saves the type in numirac form.
1) 
type="Ethernet" ;;
512)
type="Piont to Piont  Interface";;
772)
type="Loop Back Interface";;
801)
type="WIFI";;
*)
type=$(/sys/class/net/"${Network_Interface_Name[i]}"/type);;
esac
echo -e "Network_Interface_Type: " "$type"
echo -e "Network_Interface_State: " $(cat /sys/class/net/"${Network_Interface_Name[i]}"/operstate)
echo -e "MAC_Address : " $(cat /sys/class/net/"${Network_Interface_Name[i]}"/address)

echo -e "\e[34m==================================\e[0m"

done
num=0
}
Network_IP_Info(){
IP_Adress=$(ip route|cut -d " " -f 9|head -n 1)
IP_Subnet=$(ip route|cut -d " " -f 1|tail -n +2)
Communication_protocol=$(ip route|cut -d " " -f 7|head -n 1)

echo -e "\e[35m===============================
      Network IP Information
===============================\e[0m"
echo -e "\e[34m**********************************\e[0m"
echo -e " IP_Adress= " $IP_Adress
echo -e " IP_Subnet= " $IP_Subnet
echo -e " Communication_protocol= " $Communication_protocol
echo -e "\e[34m**********************************\e[0m" 

}

Network_info()
{
echo -e "\e[35m===============================
      Network Information
===============================\e[0m"
Network_Interface_Info
Network_IP_Info
}
