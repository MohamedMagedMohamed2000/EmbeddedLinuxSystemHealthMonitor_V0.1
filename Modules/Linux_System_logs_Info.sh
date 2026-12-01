#!/usr/bin/env bash
Recent_Massage_System=$(sudo dmesg -T | tail -n 20 | awk '{print "LOG: " $0}')

LinuxSystemLogs(){
echo -e "\e[31m 
===============================================================
                            Warning
======>You Should be In Sudors Group To Run That Feature<======
===============================================================
\e[0m"
echo -e "\e[34m
===============================================================
                           System Loges
                  1- Recent_Massage_System
                  2- Error_Massage_System
                  3- Warning_Massage_System
===============================================================

\e[0m"
read -r choice

case "$choice" in
1)
sudo dmesg -T | tail -n 20 | awk '{print "LOG: " $0}'
;;
2)
sudo dmesg -T --level=err
;;
3)
sudo dmesg -T --level=warn
;;
*)
echo "Please enter a vaild number"
esac

}
