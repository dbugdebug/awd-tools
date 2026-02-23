#!/bin/bash

cd /tmp
tar xvf chkrootkit.tar.gz
tar xvf rkhunter-1.4.6.tar.gz
tar xvf SeayFindShell.tar.gz
tar xvf lynis-2.5.2.tar.gz

#find webshell
cd SeayFindShell
echo "[check Shell]------------------------------------" > /tmp/0-shell.txt
python main.py /var/www/html>>/tmp/0-shell.txt

#find info
echo "[check driver/mod]------------------------------------" > /tmp/1-driver.txt

#dmesg >> /tmp/dmesg.txt 
lsmod >> /tmp/1-driver.txt
ls /sys/module >> /tmp/1-driver.txt

echo "[check net connections]------------------------------------" > /tmp/2-info.txt 
netstat -tln >> /tmp/2-info.txt
netstat -anop >> /tmp/2-info.txt
ps -aux | grep root >> /tmp/2-info.txt
ps -aux >> /tmp/2-info.txt

echo "[check 777 file]------------------------------------" >> /tmp/2-info.txt
find / -perm 777 -type f -ls >> /tmp/2-info.txt 2>/dev/null
echo "[check sid/gid]------------------------------------" >> /tmp/2-info.txt
#find / -perm +6000 -type f -ls >> /tmp/2-info.txt 2>/dev/null
find / \( -perm -4000 -o -perm -2000 \) -ls >> /tmp/2-info.txt 2>/dev/null

echo "[check autorun]------------------------------------" >> /tmp/2-info.txt
cat /etc/rc.local >> /tmp/2-info.txt
cat /etc/rc.d/rc.local >> /tmp/2-info.txt
ls /etc/init.d >> /tmp/2-info.txt

echo "[check passwd/shadow]------------------------------------" >> /tmp/2-info.txt
cat /etc/passwd >> /tmp/2-info.txt
cat /etc/shadow >> /tmp/2-info.txt

echo "[check linux log]------------------------------------" > /tmp/3-log.txt
last >> /tmp/3-log.txt
last -f /var/log/lastlog >> /tmp/3-log.txt

echo "[check bash_history vim log]------------------------------------" >> /tmp/3-log.txt
cat ~/.bash_history >> /tmp/3-log.txt
cat ~/.viminfo >> /tmp/3-log.txt
ls -la ~ >> /tmp/3-log.txt

echo "[check apache log]------------------------------------" >> /tmp/3-log.txt
cat /var/log/apache2/error.log >> /tmp/3-log.txt
cat /var/log/apache2/access.log >> /tmp/3-log.txt


#check rootkit
echo "[check rootkit]------------------------------------" > /tmp/4-chkrootkit.txt
cd ../chkrootkit-0.49/
./chkrootkit | grep -v "not found" | grep -v "nothing found" | grep -v "not infected" >> /tmp/4-chkrootkit.txt


#find rkhunter
cd ../rkhunter-1.4.6/
./installer.sh --layout default --install
echo "[check rkhunter]------------------------------------" > /tmp/5-rkhunter.txt
/usr/local/bin/rkhunter -c --sk
cat /var/log/rkhunter.log | grep -v "Not found" | grep -v "None found" | grep -v " OK " | grep -v " Skipped " | grep -v "Checking for" >> /tmp/5-rkhunter.txt

#find lynis
cd ../lynis
echo "[check lynis]------------------------------------" > /tmp/6-lynis.txt
./lynis audit system > /tmp/6-lynis.txt

#check lsof
echo "[check lsof]------------------------------------" > /tmp/7-lsof.txt
lsof -i > /tmp/7-lsof.txt
lsof >> /tmp/7-lsof.txt
