## 服务端配置

参考：[sshd_config 中文手册 [金步国]](http://www.jinbuguo.com/openssh/sshd_config.html)

修改配置文件 `/etc/ssh/sshd_config`

```
PermitRootLogin prohibit-password
PasswordAuthentication no
GSSAPIAuthentication no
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