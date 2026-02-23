# awd-tools

#### 介绍
awd所需要的各类工具

文件名|用途
---|----
./flagfly101.py|    用于批量提取flag，并提交flag的python脚本，可以作为模版文件根据实际情况修改。
./linux/linux-kernel-exploits.zip|    linux提权exp合集
./linux/Linux-Exploit-Suggester.zip|  linux提权检测器，根据内核版本给出推荐的exp
./linux/chkrootkit.tar.gz | rootkit检查工具，需要root权限
./linux/FileZilla_3.41.2_x86_64-linux-gnu.tar.bz2|    sftp文件传输工具
./linux/rkhunter-1.4.6.tar.gz|    rootkit检查工具，需要root权限
./linux/filemon.c-linux.zip|        网站文件监控工具c语言版，修改提醒，防修改，需用gcc编译。
./linux/linux_check.sh| linux系统异常检查脚本，需配合chkrootkit、rkhunter、lynis、seayfindshell使用，全部上传至/tmp目录，然后运行此脚本。
./linux/lynis-2.5.2.tar.gz| linux审计工具
./linux/SeayFindShell.tar.gz|   查找php网站的webshell的工具
./linux/linux文件监控脚步.py|   文件监控工具python版
./linux/nodie.php|  php不死马，可用于给自己留后门。
./linux/kick.txt|   踢掉其他linux用户的脚本。
./web/克制不死马.txt| 杀死不死马的方法
./web/waf.php|  一个php的waf,包含到网站首页或者公共文件，或者所有需要防护的php网页。
./web/rips-0.55.zip|   php网站源码审计工具，以php网站的形式存在，需要放在自建web目录下访问。
./web/weblogger.zip|    php网站流量记录工具，可查看别人的攻击payload为我所用，可用指定的攻击流量生成一键获取flag和提交的python脚本，且具备waf功能，强烈推荐！！！
./windows/d_safe_2.1.5.3.zip|     D盾防护墙，前身是D盾web审计工具，必用！
./windows/HA-Proxifier329-LDR.rar|    sock5代理转发工具，配合xshell的ssh隧道功能可穿透漫游内网。
./windows/seayphpsafe-v2.1.zip|   php网站源码审计工具.
./windows/Xshell6_wm.exe.zip|      ssh连接工具，和SecureCRT软件类似，具有ssh隧道功能建立功能，可以和Proxifier配合使用穿透漫游内网。内含xftp可以实现sftp文件传输。
./windows/Web日志安全分析工具v2.0.rar|  apache日志的分析工具。
