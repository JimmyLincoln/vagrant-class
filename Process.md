# Project 12 : Process Management
## Start a Background Process
Start a long-running process in the background (e.g., sleep).

sleep 300 &

![Start-Background_Process](./images/background-process.png)

## List Running Processes
List all running processes

![List-running](./images/list-kill.png)

## Kill a Process
Find the process ID (PID) of the sleep process and kill it.

ps aux | grep sleep
kill 300

![Kill-Process](./images/kill-process.png)

## Monitor System Resources
Use top to monitor system resources.

top

![Top](./images/top.png)

## Change Process Priority
Start a new sleep process and change its priority using nice and renice.

nice -n 10 sleep 300 &
renice -n 5 -p 10897

![Change-Process](./images/change-process.png)