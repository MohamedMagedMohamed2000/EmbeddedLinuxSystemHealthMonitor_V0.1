#!/usr//bin/env bash

list_file=($(ls -l ./Reports/ |awk '{print $9}'))

read_logs(){
n=0
if [[ -s "./Logs/logs.txt" ]];then
echo "Your Logs History is : "
cat ./Logs/logs.txt |xargs -I {} echo {} #I use xargs,instead of mapfile , it is very useful command 
else
echo "there is no logs"
fi
if [[ -n "$(ls -A ./Reports/)" ]];then #To Check if that directory empty or not
ls -l ./Reports/ |awk '{print $9}'|xargs -I {}  echo {}
echo "Copy  The Log_File That You want to See"
read -r name
for item in "${list_file[@]}";do
if [[ "$item" == "$name"  ]];then
cat ./Reports/$name
echo "      "
n=0
return 0
fi
done
else
echo "there is no Logs Files"
exit 0
fi
echo "file not Found"
}
SYS_Logs_Info(){
echo "====> read_Logs press [1]
====> Delete_Logs press [2]
====> Exit Press [0]"
read -r log_option
case "$log_option" in
1)
read_logs
SYS_Logs_Info
;;
2)
rm -f ./Reports/*
 > ./Logs/logs.txt
SYS_Logs_Info
;;
0)
return 0
;;
*)
echo "This not a valid option, try again"
SYS_Logs_Info
;;
esac
}
