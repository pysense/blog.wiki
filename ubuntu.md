## 更换镜像源

```bash
sudo sed -i.bak "s#//.*/ubuntu#//mirrors.ustc.edu.cn/ubuntu#" /etc/apt/sources.list
```