# Project 13: Shell Scripting

## Create a Backup Script
![Backup-Script](./images/backup-script.png)

Run the script

Run the script to back up a directory.

./backup.sh /home/user/projects /mnt/backups
![Backup](./images/backup-sh.png)

## Schedule the Script with Cron
Schedule the script to run daily using cron.

crontab -e
Add the following line to run the script at 2 AM daily:

0 2 * * * /path/to/backup.sh /home/user/projects /mnt/backups
![Schedule](./images/schedule.png)


## Verify the Backup 
![Verify-Backup](./images/verify-backup.png) 
