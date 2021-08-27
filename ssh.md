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

# 公钥登陆的相关配置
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

```
TCPKeepAlive yes
ServerAliveInterval 300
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