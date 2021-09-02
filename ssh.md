## 配置文件 sshd_config

参考：[sshd_config 中文手册 [金步国]](http://www.jinbuguo.com/openssh/sshd_config.html)

修改配置文件 `/etc/ssh/sshd_config`

```
# 禁用 root 帐号登陆
#PermitRootLogin no
# 禁用 root 帐号通过密码登录（支持使用密钥验证）
PermitRootLogin prohibit-password
# 禁用空密码登陆
PermitEmptyPasswords no
# 禁用密码验证方式
PasswordAuthentication no
# 禁用基于 GSSAPI 的验证方式
GSSAPIAuthentication no

# 公钥登陆的相关配置（此为默认设置）
RSAAuthentication yes
PubkeyAuthentication yes
AuthorizedKeysFile .ssh/authorized_keys

# 禁用客户端登陆时的反向 DNS 解析过程
UseDNS no
```

## SSH 会话过期时间

### 服务端设置

```
ClientAliveInterval 0
ClientAliveCountMax 3
```

### 客户端设置

SSH 连接自动断开时间缺省为 15 分钟。

优先使用 `ServerAliveInterval`，它在 SSH 层上运行，数据经过加密后发送，这种方式相比 `TCPKeepAlive` 工作在 TCP 层上，发送空的 TCP ACK 数据包更稳定，因为后者可能因为防火墙的配置而忽略这些数据包。

```
TCPKeepAlive yes
# 每 300 秒发送一次 keepalive 消息
ServerAliveInterval 300

ServerAliveCountMax 5
```

## 禁用 GSSAPIAuthentication

### 服务端设置

修改配置文件 `/etc/ssh/sshd_config`

```
GSSAPIAuthentication no
```

重启服务

### 客户端设置

OpenSSH 指定参数 `GSSAPIAuthentication=no`

```bash
ssh -o GSSAPIAuthentication=no username@serverIP
```

OpenSSH 修改配置文件设置 `GSSAPIAuthentication no`

- `/etc/ssh/ssh_config`
- `~/.ssh/config`

WinSCP 设置在站点【高级】-【SSH】-【验证】，取消勾选【尝试GSSAPI身份验证】

## Tips

- `sshd -T` 检查配置文件的有效性，将有效配置输出到 stdout 然后退出

### SSH 登录日志中的 RSA SHA256 对应的信息是什么意思

参考：[ssh - What is the SHA256 that comes on the sshd entry in auth.log? - Server Fault](https://serverfault.com/questions/888281/what-is-the-sha256-that-comes-on-the-sshd-entry-in-auth-log)

```
Accepted publickey for root from xxx.xxx.xxx.xxx port xxxx ssh2: RSA SHA256:JnYX2DEP2kgMNKMwY...
```

这个是 RSA 公钥的 SHA256 值，用于验证登录会话，可以用以下方法验证：

```
ssh-keygen -lf ~/.ssh/id_rsa.pub
```

或者

```
cat ~/.ssh/id_rsa.pub | awk '{print$2}' | base64 -d | sha256sum | awk '{print$1}' | xxd -r -p | base64
```