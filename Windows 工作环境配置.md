## 系统配置

### 禁用默认共享

```bat
reg add "HKLM\System\CurrentControlSet\Services\LanmanServer\Parameters" /v AutoShareServer /t REG_DWORD /d 0
```

### 禁用服务

```bat
sc config "Spooler" start= DISABLED
```

## 常用工具

### Google Chrome

用来用去还是 [[Google Chrome]] 好用，登录 Google 账号即可同步浏览器设置、书签、扩展程序等。

### 7-Zip

https://www.7-zip.org/

### Everything

https://www.voidtools.com/zh-cn/downloads/

### Double Commander

https://sourceforge.net/p/doublecmd/wiki/Download/

### VeraCrypt

https://www.veracrypt.fr/en/Downloads.html

### Snipaste

https://zh.snipaste.com/

### Duplicati

https://www.duplicati.com/

## 开发工具

### CMD

### WSL

### Docker

> 依赖 WSL

### Scoop

### PowerShell

```powershell
Update-Help -UICulture zh-CN -ErrorAction SilentlyContinue
```

### Python

pyenv-win