# firewalld

> 参考：[firewall-cmd 命令](https://wangchujiang.com/linux-command/c/firewall-cmd.html)

|                                命令                                 |                        备注                        |
| ------------------------------------------------------------------ | -------------------------------------------------- |
| systemctl status firewalld                                         | 服务是否启用                                        |
| firewall-cmd --state                                               | 服务是否运行                                        |
| firewall-cmd --get-active-zones                                    | 查看激活的 zone 及对应的网卡接口                    |
| firewall-cmd --list-all                                            | 查看放行的服务和端口信息                            |
| firewall-cmd --get-services                                        | 查看所有支持的服务                                  |
| firewall-cmd --add-service=ssh                                     | 添加放行服务（立即生效，重启后不保留规则）           |
| firewall-cmd --add-service=ssh --permanent                         | 添加放行服务（需要执行 reload 命令，重启后保留规则） |
| firewall-cmd --reload                                              | 针对持久化（`--permanent`）规则执行该命令后生效      |
| firewall-cmd --remove-service=ssh --permanent                      | 删除放行服务                                        |
| firewall-cmd --zone=public --add-port=8000/tcp --permanent         | 添加放行端口                                        |
| firewall-cmd --zone=trusted --add-source=192.168.88.30 --permanent | 添加放行 IP 白名单                                  |

## 自定义服务

以下自定义 myrsyncd 服务，并指定服务端口为 22873

```
cd /usr/lib/firewalld/services
cp rsyncd.xml myrsyncd.xml
sed -i 's/873/22873/' myrsyncd.xml
firewall-cmd --permanent --add-service=myrsyncd
firewall-cmd --reload
```
