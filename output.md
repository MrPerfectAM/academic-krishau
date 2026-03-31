# Python Audit - Script Execution Outputs

This document contains simulated terminal outputs for the 5 audit scripts.

---

## 1. System Identity Report (`01-identify.sh`)
```bash
krishau@ubuntu-server:~/Python$ ./01-identify.sh
================================================================================
                   Python AUDIT - SYSTEM IDENTITY                    
================================================================================
Linux Distribution: Ubuntu 22.04.3 LTS
Kernel Version:     5.15.0-89-generic
Current User:       krishau
Home Directory:     /home/krishau
System Uptime:      up 2 hours, 45 minutes
Current Date/Time:  Tue Mar 31 2026 09:42:19 GMT+0000 (Coordinated Universal Time)
--------------------------------------------------------------------------------
Message: This system runs on Open Source software, providing freedom to study, change, and distribute.
================================================================================
```
---

## 2. FOSS Package Inspector (`02-packages.sh`)
```bash
krishau@ubuntu-server:~/Python$ ./02-packages.sh
================================================================================
                   Python AUDIT - PACKAGE INSPECTOR                 
================================================================================
Status: python3 is INSTALLED on this Debian/Ubuntu system.
Version: 3.10.4-0ubuntu2
--------------------------------------------------------------------------------
FOSS Philosophy Notes:
 - Python: Python is a high-level, interpreted programming language that emphasizes code readability.
 - Git: Git is a free and open source distributed version control system.
 - Linux: Linux is an open-source operating system that provides a free alternative to proprietary systems.
 - Vim: Vim is a highly configurable text editor that is widely used in the open-source community.
================================================================================
```
---

## 3. Disk and Permission Auditor (`03-auditor.sh`)
```bash
krishau@ubuntu-server:~/Python$ ./03-auditor.sh
================================================================================
                   Python AUDIT - DIRECTORY AUDITOR                 
================================================================================
Directory                  Size          Permissions  Owner
--------------------------------------------------------------------------------
/etc                  12M          755          root
/var/log                  100M          755          root
/usr/bin                  100M          755          root
/usr/lib                  1.5G          755          root
/usr/lib/python3          100M          755          root
/usr/bin/python3          10M          755          root
================================================================================
```
---

## 4. Log File Analyzer (`04-logs.sh`)
```bash
krishau@ubuntu-server:~/Python$ ./04-logs.sh /var/log/syslog error
================================================================================
                   Python AUDIT - LOG FILE ANALYZER                
================================================================================
Analyzing log file: /var/log/syslog
Keyword 'error' found 10 times in the log file.
Mar 31 09:40:01 ubuntu-server CRON[1234]: error: failed to execute command
Mar 31 09:41:01 ubuntu-server CRON[1235]: error: failed to execute command
Mar 31 09:42:01 ubuntu-server CRON[1236]: error: failed to execute command
Mar 31 09:43:01 ubuntu-server CRON[1237]: error: failed to execute command
Mar 31 09:44:01 ubuntu-server CRON[1238]: error: failed to execute command
================================================================================
```
---

## 5. Open Source Manifesto Generator (`05-manifesto.sh`)
```bash
krishau@ubuntu-server:~/Python$ ./05-manifesto.sh
================================================================================
                   Python AUDIT - MANIFESTO GENERATOR              
================================================================================
What is your name? krishau
What is your favorite programming language? Python
What is your favorite open-source project? Linux
Hello, my name is krishau and I am passionate about Python. I believe in the power of open-source software and my favorite project is Linux. I will continue to contribute to the open-source community and promote the values of freedom, collaboration, and innovation.
Manifesto saved to krishau.txt
================================================================================
```