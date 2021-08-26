# docker

## 安装 Docker

### on Windows

参考：[Install Docker Desktop on Windows | Docker Documentation](https://docs.docker.com/docker-for-windows/install/)

### on CentOS

参考：[Install Docker Engine on CentOS | Docker Documentation](https://docs.docker.com/engine/install/centos/)

安装 Docker CE

```bash
yum install -y yum-utils device-mapper-persistent-data lvm2
yum-config-manager --add-repo https://download.docker.com/linux/centos/docker-ce.repo
sed -i 's#download.docker.com#mirrors.ustc.edu.cn/docker-ce#' /etc/yum.repos.d/docker-ce.repo
yum install -y docker-ce
```

启动 Docker 服务

```bash
systemctl start docker
```

测试

```bash
docker run hello-world
```

更改 Docker Hub 镜像（参考下文）

```bash
cat > /etc/docker/daemon.json << EOF
{
    "registry-mirrors": [
        "https://dockerhub.woa.com"
    ]
}
EOF
```

重启服务应用更改

```bash
systemctl daemon-reload
systemctl restart docker
```

## 更改镜像源

### Docker CE 仓库镜像

参考：[Docker CE 源使用帮助 — USTC Mirror Help 文档](http://mirrors.ustc.edu.cn/help/docker-ce.html)

可用镜像源

- 腾讯 http://mirrors.tencent.com/docker-ce
- 中科大 https://mirrors.ustc.edu.cn/docker-ce

### Docker Hub 镜像缓存

> Docker 默认从 https://hub.docker.com/ 仓库下载镜像

参考：

- [镜像加速器 - Docker —— 从入门到实践](https://yeasy.gitbook.io/docker_practice/install/mirror)
- [Docker Hub 源使用帮助 — USTC Mirror Help 文档](https://mirrors.ustc.edu.cn/help/dockerhub.html)

可用镜像源

- 腾讯 https://dockerhub.woa.com/
- 网易 https://hub-mirror.c.163.com/
- 中科大 https://docker.mirrors.ustc.edu.cn
- 七牛 https://reg-mirror.qiniu.com
- 百度 https://mirror.baidubce.com

列举四种方法，推荐直接看第三个。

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

4）直接在命令行中指定 Docker Hub 仓库地址

```bash
docker pull docker.mirrors.ustc.edu.cn/library/logstash
```

## 卸载 Docker

卸载旧版 Docker

```bash
yum remove docker \
                  docker-client \
                  docker-client-latest \
                  docker-common \
                  docker-latest \
                  docker-latest-logrotate \
                  docker-logrotate \
                  docker-selinux \
                  docker-engine-selinux \
                  docker-engine
```

卸载 Docker CE

```bash
yum remove -y docker-ce
```