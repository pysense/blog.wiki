# Google Chrome

- 官网：[Google Chrome 网络浏览器](https://www.google.com/chrome/)
- 下载离线安装包：https://www.google.com/chrome/browser/desktop/index.html?system=false&standalone=1

## Tips

绕过 `Your connection is not private` 警告：在当前页面直接输入 `thisisunsafe`

### 手动下载商店扩展程序的方法

1）方法1：访问[应用商店](https://chrome.google.com/webstore/category/home)，将URL中的ID部分替换到以下的“【ID】”

```
https://clients2.google.com/service/update2/crx?response=redirect&x=id%3D【ID】%26uc
```

2）方法2：从以下网址下载：http://chrome-extension-downloader.com/

### 安装第三方扩展程序的方法

1）方法1：在扩展页面：`chrome://chrome/extensions` 拖动安装（好像已经无效）
2）方法2：在 `Chrome.exe` 启动参数加上：`--enable-easy-off-store-extension-install`
3）方法3：开发模式安装，将 crx 文件改名为 rar 后缀，解压后从开发模式选择目录安装。

### chrome:// 命令

```
chrome://flags/#device-discovery-notifications 关闭设备反向通知
chrome://net-internals/#proxy 代理
chrome://net-internals/#dns DNS缓存
chrome://net-internals/#events&q=type:SOCKET%20is:active Socket事件
chrome://extensions/configureCommands 配置键盘快捷键
```

## 命令行参数

```
"C:\Program Files (x86)\Google\Chrome\Application\chrome.exe" --app="https://wx.qq.com"
```

## 扩展

- Proxy SwitchyOmega
    - 规则列表：`https://raw.githubusercontent.com/gfwlist/gfwlist/master/gfwlist.txt`
- [LastPass](https://chrome.google.com/webstore/detail/lastpass/hdokiejnpimakedhajhdlcegeplioahd) 密码管理器
- OneTabs
- Adblock Plus
- Copy as Markdown
- 阅读模式
- [Tampermonkey](https://chrome.google.com/webstore/detail/tampermonkey/dhdgffkkebhmkfjojejmpbldmpobfkfo)
- [眼不见心不烦（新浪微博）官方版](https://chrome.google.com/webstore/detail/aognaapdfnnldnjglanfbbklaakbpejm)

### Auto Copy

- [Auto Copy - Chrome 网上应用店](https://chrome.google.com/webstore/detail/auto-copy/bijpdibkloghppkbmhcklkogpjaenfkg)

![](_v_images/20200726090527194_28947.png =999x)

Auto Copy 可以自定义附加的文本到需要拷贝的文本之前或之后，我用这个功能来附加来源信息及复制时间。效果如下：

格式1

```
$crlf> 来源：[$title]($url) @ $timestamp$crlf$crlf
```

示例：

```
屈原（前335？—前296），名平，字原。是楚国王族同姓。

> 来源：[先秦·诗人:屈原--汉典诗词](http://sc.zdic.net/shiren/qin/070531/fe40f8387a842beafd35de5f98521845.html) @ 2020-07-26 09:10:02
```

格式2

```
$crlf标题：$title$crlf链接：$url$crlf时间：$timestamp$crlf来源：AutoCopy$crlf$crlf
```

示例：

```
他说，人生最可怕的便是上了轨道，你清楚地知道未来有什么在等待着你，而终点就是死。

标题：从未见过如此热爱生命的人（尼采）书评
链接：https://book.douban.com/review/5644804/
时间：2021-01-19 09:58:48
来源：AutoCopy
```

### Surfingkeys

- [Surfingkeys - Chrome 网上应用店](https://chrome.google.com/webstore/detail/surfingkeys/gfbliohnnapiefjpjlpjnehglfpaknnc)
- https://github.com/brookhong/Surfingkeys

切换 Surfingkeys 启用状态：`Ctrl+i`（参考[Hotkey to toggle Surfingkeys](https://github.com/brookhong/Surfingkeys#hotkey-to-toggle-surfingkeys)）

```
"blacklist": {
    "https://github.com": 1
},
```

### 划词翻译

打开独立翻译窗口：`Alt+S`