# docker

## 安装 Docker

### on Windows

参考：[Install Docker Desktop on Windows | Docker Documentation](https://docs.docker.com/docker-for-windows/install/)

### on CentOS

参考：[Install Docker Engine on CentOS | Docker Documentation](https://docs.docker.com/engine/install/centos/)

```bash
yum install -y yum-utils device-mapper-persistent-data lvm2
yum-config-manager --add-repo https://download.docker.com/linux/centos/docker-ce.repo
yum install -y docker-ce
```

启动服务

```bash
systemctl start docker
```

测试

```bash
docker run hello-world
```

## 更改镜像源

参考：[镜像加速器 - Docker —— 从入门到实践](https://yeasy.gitbook.io/docker_practice/install/mirror)

可用镜像源

- https://dockerhub.woa.com/ 腾讯内部使用
- https://hub-mirror.c.163.com/
- https://mirror.baidubce.com

有三种方法，直接看第三个。

1）修改服务启动文件（不推荐）

执行以下命令检查 Docker 启动参数是否包含 `--registry-mirror` 选项

```bash
systemctl cat docker | grep -i "ExecStart"
```

2）修改 Docker 配置文件（不推荐）

参考：[容器引擎CCE - 镜像仓库基本操作 | 百度智能云文档](https://cloud.baidu.com/doc/CCE/s/Yjxppt74z#%E5%A6%82%E4%BD%95%E4%BD%BF%E7%94%A8dockerhub%E9%95%9C%E5%83%8F%E5%8A%A0%E9%80%9F%E5%99%A8)

不同系统配置文件路径不统一，可能存在以下路径：

```
/etc/default/docker
/etc/sysconfig/docker
```

配置方法也不统一，因此也不推荐：

```
DOCKER_OPTS="--registry-mirror=https://mirror.baidubce.com"
OPTIONS='--registry-mirror=https://mirror.baidubce.com'
```

3）修改 Docker 配置文件（推荐）

- Linux 配置文件：`/etc/docker/daemon.json`
- Windows 配置文件：`%USERPROFILE%\.docker\daemon.json`（建议通过图形界面设置）

```json
{
    "registry-mirrors": [
        "https://hub-mirror.c.163.com",
        "https://mirror.baidubce.com"
    ]
}
```

重启服务

```bash
systemctl daemon-reload
systemctl restart docker
```

检查返回的配置中是否包含设置的镜像地址以确定是否配置生效

```bash
docker info | grep -iA1 "Registry Mirrors"
```