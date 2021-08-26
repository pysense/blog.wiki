## 更换镜像源

```bash
sudo cp /etc/apt/sources.list{,.orig}
sudo sed -i.bak "s#//.*/ubuntu#//mirrors.ustc.edu.cn/ubuntu#" /etc/apt/sources.list
sudo sed -i.bak "s#//.*/ubuntu#//mirrors.tencent.com/ubuntu#" /etc/apt/sources.list
```

更新缓存

```bash
sudo apt-get clean all
sudo apt-get update
```

## Tips

### apt-get

```
apt-get install curl vim
apt-get upgrade
```