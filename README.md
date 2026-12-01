==============================================Documentation Of Health Monitor Project===================================================
Note: you should download [awk] Package
==========================================================
EMBEDDED LINUX SYSTEM MONITOR HEALTH
==========================================================
[1] Cpu     Information
[2] Disk    Information
[3] Memory  Information
[4] Network Information
[5] Running Services
[6] System logs
[7] Linux System Logs
[8] Generate Full Report
[0] Exit
=========================================================
[1] Cpu     Information :
okay, I will try to create a cumtom system works any where with any structure.
That option will show:
1- cpu_architure #vaild to all
2- cpu_modle=
3- cpu_cores
4- cpu_vendor #If exsist
5- cpu_Frequence #If exsist
6- cpu_cache_size #If exsist
#the current Running
7- Cpu_Current_Running_Service_Number=
8- Cpu_Current_Running_Service=$(systemctl list-units --type=service --state=running --no-legend|awk '{printf "%s\n",$1}')
9- Cpu_USAGE 
=========================================================
[2] Disk    Information:
in This section it will show:
1- how many Disk you have 
2- How many partitions each Disk has 
3- The Physical Capacity to each disk
4- the used space of each disk
5- the free space of each disk
6- the usage  percent of each disk
=========================================================
[3] Memory  Information
in this section i will show the information of (RAM SWAP)
==> What is SWAP ?
- we can say that SWAP is an extintion of RAM
- It is a section of Disk 
- linux uses it , to lower load of RAM
==> What is the Difference of Free and Avalible in RAM ?
- Free: that is the space that completely un used in RAM
- Avalible: That the Space that linux can give to New Apllication With out Swaping (estimated Space)
========================================================
[4] Network Information
in this option i will disply :
1 - Network interface [name - type -  state - MAC address]
2 - IP Information [Ip V4 , subnet , gateway]
==> I rely on /sys/net files & ip route command
=======================================================
[5] Running Services
okay, that option is already in ([1] Cpu     Information), but I add it there in case, someone want that only
So, i Will call Running Services function from Cpu_Info file
=======================================================
[6] System logs
- in this section ,every time you Start a session the historyof that session will save into Logs/logs.txt
- And the Report will save into Reports directory
- every session have its own file with its history
- You have three options :
==> read_logs
==> delet_logs
- you choose which file you want to open 
- And you can delete it if you want
======================================================
[7] Linux System Logs
- In this section I Show an information of the  linuxs system 
- you have three Choicess at this optino: 
1- Recent_Massage_System
2- Error_Massage_System
3- Warning_Massage_System 
In this Section you should be in suders group.
======================================================
[8] Generate Full Report
with that option you can creat a report with all option do you have
