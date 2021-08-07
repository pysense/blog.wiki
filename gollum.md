# gollum

## 本地预览

参考：[Gollum via Docker · gollum/gollum Wiki](https://github.com/gollum/gollum/wiki/Gollum-via-Docker#run-the-latest-docker-hub-container)

选择安装官方提供的镜像 `gollumwiki/gollum`，第三方的镜像更新日期都在几年前了。

```
docker pull gollumwiki/gollum
```

```
docker run --rm --name gollum -d -v /data/gollum:/wiki -p 4567:4567 gollumwiki/gollum:latest
```