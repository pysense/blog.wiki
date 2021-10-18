## 审计日志

相关命令

```
auditctl
ausearch
aureport
```

## 登录日志

### 日志文件与相关命令

参考：[What is the purpose of utmp, wtmp and btmp files in Linux – The Geek Diary](https://www.thegeekdiary.com/what-is-the-purpose-of-utmp-wtmp-and-btmp-files-in-linux/)

- **/var/run/utmp** 记录当前登录用户的信息，如登录的终端、注销、系统启动时间等，可使用 `w` `who` `users` 查看
- **/var/log/wtmp** 提供 utmp 历史数据，相关命令 `last`
- **/var/log/btmp** 仅记录失败登录，相关命令 `lastb`

`last` `lastb` 可通过 `-f` 参数指定读取的文件

```
last -f /var/run/utmp
last -f /var/log/btmp
lastb -f /var/log/btmp-20210902
```

`utmpdump` 可将 UTMP 与 WTMP 文件以原始（文本）格式输出

```
utmpdump /var/run/utmp
```

### 关于 `/var/log/secure` 日志文件的 SSH 日志解读

通过密钥登录成功

```
# 开启 DEBUG 模式会出现下面一行日志
Sep 15 23:21:02 VM-16-16-centos sshd[32140]: Connection from x.x.x.x port 56033 on y.y.y.y port 22

Sep 15 23:21:02 VM-16-16-centos sshd[32140]: Accepted publickey for root from x.x.x.x port 56033 ssh2: RSA SHA256:JnYX2DEP2kgMNKMwYpRnYnSyBITERF0hPXZtuz6MRh4
Sep 15 23:21:02 VM-16-16-centos sshd[32140]: pam_unix(sshd:session): session opened for user root by (uid=0)
Sep 15 23:21:02 VM-16-16-centos sshd[32140]: Starting session: shell on pts/6 for root from x.x.x.x port 56033 id 0
```

通过密钥验证后执行命令（不登录到系统）

```
Sep 17 20:04:23 VM-16-16-centos sshd[26575]: Accepted publickey for root from x.x.x.x port 1382 ssh2: RSA SHA256:JnYX2DEP2kgMNKMwYpRnYnSyBITERF0hPXZtuz6MRh4
Sep 17 20:04:23 VM-16-16-centos sshd[26575]: pam_unix(sshd:session): session opened for user root by (uid=0)
Sep 17 20:04:23 VM-16-16-centos systemd-logind[663]: New session 3304 of user root.
Sep 17 20:04:23 VM-16-16-centos sshd[26575]: Received disconnect from x.x.x.x port 1382:11: disconnected by user
Sep 17 20:04:23 VM-16-16-centos sshd[26575]: Disconnected from user root x.x.x.x port 1382
Sep 17 20:04:23 VM-16-16-centos sshd[26575]: pam_unix(sshd:session): session closed for user root
Sep 17 20:04:23 VM-16-16-centos systemd-logind[663]: Session 3304 logged out. Waiting for processes to exit.
Sep 17 20:04:23 VM-16-16-centos systemd-logind[663]: Removed session 3304.
```

已登录用户主动登出

```
Sep 15 23:16:56 VM-16-16-centos sshd[24040]: Received disconnect from x.x.x.x port 56157:11: disconnected by user
Sep 15 23:16:56 VM-16-16-centos sshd[24040]: Disconnected from x.x.x.x port 56157
Sep 15 23:16:56 VM-16-16-centos sshd[24040]: pam_unix(sshd:session): session closed for user root
```

一些登录失败的日志

```
Sep 15 23:29:52 VM-16-16-centos sshd[823]: Connection closed by 112.20.179.152 port 49704 [preauth]
Sep 17 20:10:53 VM-16-16-centos sshd[320]: Connection closed by authenticating user root 101.32.76.161 port 1896 [preauth]
```

上面的日志通过 `journalctl | grep sshd` 及 `lastb` 查看不到，但可以通过 `aureport -l --failed` 查看到，目前产生这种单一日志的可能原因是此次行为并非登录的完整过程，而是执行命令而已。

虽然 `ssh-keyscan` 能产生这样的日志（仅获取主机密钥并断开连接），但测试过程中通常是出现连续的 3 条日志记录，与上面单独一条记录不符合。
另外 https://sshcheck.com/ 也能产生类似的日志。

```
Sep 15 23:30:41 VM-16-16-centos sshd[869]: Received disconnect from 104.248.253.192 port 40248:11: Bye Bye [preauth]
Sep 15 23:30:41 VM-16-16-centos sshd[869]: Disconnected from 104.248.253.192 port 40248 [preauth]
```

```
Sep 15 23:31:01 VM-16-16-centos sshd[888]: Invalid user warehouse from 103.102.153.143 port 33590
Sep 15 23:31:01 VM-16-16-centos sshd[888]: input_userauth_request: invalid user warehouse [preauth]
Sep 15 23:31:01 VM-16-16-centos sshd[888]: Received disconnect from 103.102.153.143 port 33590:11: Bye Bye [preauth]
Sep 15 23:31:01 VM-16-16-centos sshd[888]: Disconnected from 103.102.153.143 port 33590 [preauth]
```

```
Sep 15 23:46:20 VM-16-16-centos sshd[5925]: refused connect from 104.248.253.192 (104.248.253.192)
```

上面的日志是由于登录 IP 被添加到 `/etc/hosts.deny`

### 统计登录信息

如果启用 auditd 服务，优先读取 auditd 日志，其次 journalctl，再次 wtmp/btmp（虽然可能存在被篡改但读取更方便），最后 secure（也可能被篡改但信息比较丰富）。

#### 读取 auditd 日志

日志格式

```
Login Report
============================================
# date time auid host term exe success event
============================================
1. 2021年09月04日 07:12:59 root x.x.x.x ssh /usr/sbin/sshd no 151992
```

统计登录失败记录

```
aureport -l --failed | awk '{print$5}' | sort | uniq -c | sort -rn
aureport -l | awk '$8~/no/{print$5}' | sort | uniq -c | sort -rn
```

#### 读取 journalctl 日志

统计失败 IP 及次数（由于是通过关键字过滤，可能不准确）

```
journalctl -u sshd |\
awk '/sshd/{if(/Connection closed/){print$9}else if(/Invalid user/){print$10}}' |\
sort | uniq -c | sort -rn

journalctl | grep sshd |\
awk '/sshd/{if(/Connection closed/){print$9}else if(/Invalid user/){print$10}else if(/refused connect/){print$9}}' |\
sort | uniq -c | sort -rn
```

注意：`journalctl -u sshd` 可能会缺少部分日志，例如部分情况下 `sshd[3019]: Connection closed by x.x.x.x port 39340 [preauth]` 并不会打印出来，并且 Debian 系需要使用 `journalctl -u ssh` 命令，所以建议使用 `journalctl | grep sshd`

产生 `sshd[3019]: Connection closed by x.x.x.x port 39340 [preauth]` 日志的原因可能是尝试验证并执行命令（不登录到系统），当开启 `LogLevel DEBUG` 设置后完整的日志如下：

```
sshd[3018]: Connection from x.x.x.x port 55018 on y.y.y.y port 22 # 这条可以在 `journalctl -u sshd` 打印出来
sshd[3019]: Connection closed by x.x.x.x port 39340 [preauth]
```

#### 读取 wtmp/btmp 文件

从 wtmp/btmp 获取数据时需要注意：

- user 字段可能为空
- btmp 文件可能存在因日志轮询而产生存档的文件

在写脚本时需要注意处理这两种情况。

日志格式

```
# lastb 输出
user     ssh:notty    x.x.x.x    Thu Sep  2 16:01 - 16:01  (00:00)
```

统计失败 IP 及次数

```
for i in $(find /var/log -type f -name btmp*); do lastb -f $i; done |\
awk '/ssh:/{if(/^[ ]/){print$2}else{print$3}}' | sort | uniq -c | sort -rn
```

统计失败的登录用户名及次数

```
for i in $(find /var/log -type f -name btmp*); do lastb -f $i; done |\
awk '/ssh:/{if(/^[ ]/){print""}else{print$1}}' | sort | uniq -c | sort -rn
```

#### 读取 secure 文件

日志格式

```
# 1）服务端主动断开连接
#Sep  2 16:29:14 VM-16-16-centos sshd[18537]: Connection closed by 127.0.0.1 port 40208 [preauth]

# 2）如果登录用户名不存在将提示：Invalid user
#Sep  2 16:30:44 VM-16-16-centos sshd[18740]: Invalid user test from 127.0.0.1 port 40220
#Sep  2 16:30:44 VM-16-16-centos sshd[18740]: input_userauth_request: invalid user test [preauth]
#Sep  2 16:30:44 VM-16-16-centos sshd[18740]: Connection closed by 127.0.0.1 port 40220 [preauth]

# 3）客户端主动断开连接
Sep  2 16:44:07 VM-16-16-centos sshd[19784]: Received disconnect from x.x.x.x port 30044:11: Bye Bye [preauth]
Sep  2 16:44:07 VM-16-16-centos sshd[19784]: Disconnected from x.x.x.x port 30044 [preauth]

# 4）基于密码验证的失败记录
Sep  6 16:51:32 localhost unix_chkpwd[17993]: password check failed for user (root)
Sep  6 16:51:32 localhost sshd[17971]: pam_succeed_if(sshd:auth): requirement "uid >= 1000" not met by user "root"
Sep  6 16:51:34 localhost sshd[17971]: Failed password for root from 10.0.2.2 port 54132 ssh2

# 5）登录成功记录
Sep  2 16:27:25 VM-16-16-centos sshd[18244]: Accepted publickey for root from x.x.x.x port 5611 ssh2: RSA SHA256:JnYX2DEP2kgMNK................
Sep  2 16:27:25 VM-16-16-centos sshd[18244]: pam_unix(sshd:session): session opened for user root by (uid=0)

# 6）已登录会话客户端主动断开（情况1：putty）
Sep  2 16:57:42 VM-16-16-centos sshd[18244]: pam_unix(sshd:session): session closed for user root

# 7）已登录会话客户端主动断开（情况2：ssh）
Sep  2 16:59:24 VM-16-16-centos sshd[6024]: Received disconnect from x.x.x.x port 6998:11: disconnected by user
Sep  2 16:59:24 VM-16-16-centos sshd[6024]: Disconnected from x.x.x.x port 6998
Sep  2 16:59:24 VM-16-16-centos sshd[6024]: pam_unix(sshd:session): session closed for user root
```

统计失败 IP 及次数（由于是通过关键字过滤，可能不准确）

```
cat /var/log/secure |\
awk '/sshd/{if(/Connection closed/){print$9}else if(/Invalid user/){print$10}}' |\
sort | uniq -c | sort -rn
```
