## git 中文显示问题的处理方法

参考：[git log 无法正常显示中文,怎么解决? - 知乎](https://www.zhihu.com/question/57162172/answer/547538054)

```
# linux
git config --global core.quotepath false # for "git status"
git config --global i18n.commitEncoding utf-8
git config --global i18n.logOutputEncoding utf-8

# windows
set LESSCHARSET=utf-8 # for "git diff"
git config --global core.quotepath false # for "git status"

# 以下两个可以默认不设置，如果设置需要配合设置 LESSCHARSET 变量，并且值全部为 utf-8
git config --global i18n.commitEncoding utf-8 # for "git log"
git config --global i18n.logOutputEncoding utf-8 # for "git log", set LESSCHARSET=utf-8

git config --global gui.encoding utf-8 # for gitk
```

## git 设置 HTTPS 协议认证

参考：

- [Git - 凭证存储](https://git-scm.com/book/zh/v2/Git-%E5%B7%A5%E5%85%B7-%E5%87%AD%E8%AF%81%E5%AD%98%E5%82%A8)
- [在 Git 中缓存 GitHub 凭据 - GitHub Docs](https://docs.github.com/cn/github/getting-started-with-github/getting-started-with-git/caching-your-github-credentials-in-git)

> 凭证存储可以存储针对 HTTPS 协议的认证，目前针对 HTTPS 的 Git 操作已不再接受账号密码，仅接受个人令牌。首先需要 [创建个人访问令牌 - GitHub Docs](https://docs.github.com/cn/github/authenticating-to-github/keeping-your-account-and-data-secure/creating-a-personal-access-token)，再配置 `credential.helper`。

查看配置

```
git config credential.helper
```

针对 Linux 可使用以下几种配置：

- 默认未设置，每一次连接都会询问你的用户名和密码或个人令牌
- `cache` 将凭证存放在内存中（目前已不支持）
- `store` 将凭证存放在磁盘中（默认为 `~/.git-credentials`）

示例

```
git config --global credential.helper store
git config --global credential.helper 'store --file ~/.my-credentials'
```

## Tips

Git 不会跟踪空目录，可以在空目录下递归创建 `.gitkeep` 文件。

```
find . -type d -empty -not -path "./.git/*" -exec touch {}/.gitkeep \;
```