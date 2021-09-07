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
