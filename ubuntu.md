## 更换镜像源

```bash
sudo sed -i.bak "s#//.*/ubuntu#//mirrors.ustc.edu.cn/ubuntu#" /etc/apt/sources.list
```

## Tips

### apt-get

```
apt-get clean all
apt-get update
apt-get install curl vim
apt-get upgrade
```