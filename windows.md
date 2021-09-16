- [[Windows 系统安装]]
- [[Windows 激活]]
- [[Windows 工作环境配置]]

## Tips

### 同步时间

```
w32tm /config /syncfromflags:manual /manualpeerlist:"ntpupdate.tencentyun.com"
w32tm /resync
```

### 配置自动更新

执行 `gpedit.msc`，「管理模板」-「Windows 组件」-「Windows 更新」，「配置自动更新」-「已启用」-「3 - 自动下载并通知安装」。

### 命令

- `netplwiz` 自动登录
- `optionalfeatures` 启用或关闭 Windows 功能

### 打开启动目录

【运行】中执行 `shell:startup`