Python 包管理工具 pip

这篇文章详细讲解了几个包管理工具：[Python 包管理工具解惑 | ZRONG's Blog](https://blog.zengrong.net/post/2169.html)，总结就是：用 `pip`

常用命令

```
# 安装 python 后 pip 已经是自带的命令了，可能不是最新，先更新下自己
pip install -U pip

# 列出所有已安装的包
pip list

# 列出所有已安装的包，requirements 文件格式
pip freeze

# 搜索包（包名不区分大小写）
pip search django

# 安装包
pip install django

# 升级包
pip install -U django

# 删除包
pip uninstall django
```

安装模块

```bash
pip install pip -U
pip install ipython
```