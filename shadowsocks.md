## 服务

https://bwgjms.com/post/how-to-buy-justmysocks/

## 服务端

依赖 python3

```
pip3 install shadowsocks
```

```
# cat /etc/shadowsocks.json
{
    "server": "0.0.0.0",
    "local_address": "127.0.0.1",
    "local_port": 1080,
    "port_password": {
        "443": "$password"
    },
    "timeout": 600,
    "method": "aes-256-cfb"
}
```

启动服务

```
ssserver -c /etc/shadowsocks.json -d start
```

自启动


停止服务

```
ssserver -d stop
```

## 客户端

### Shadowsocks for Windows

> 最后更新：2021-01-01

- [shadowsocks/shadowsocks-windows: A C# port of shadowsocks](https://github.com/shadowsocks/shadowsocks-windows)

### ShadowsocksR for Windows

> 最后更新：2017-07-27

- [shadowsocksr-backup/shadowsocksr-csharp](https://github.com/shadowsocksr-backup/shadowsocksr-csharp)