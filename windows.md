## 激活

### Win10

参考：[https://github.com/luodaoyi/kms-server](https://github.com/luodaoyi/kms-server)

注：激活时确保系统时间正确。

```
slmgr /skms kms.luody.info
slmgr /ato
```

腾讯云的主机可以使用以下地址激活

```
slmgr /skms kms.tencentyun.com:1688
slmgr /ato
```

腾讯云参考脚本：http://mirrors.tencentyun.com/install/windows/activate-win.bat

```bat
@echo off

ver > C:\ver.txt
findstr "6." C:\ver.txt >nul
if %ERRORLEVEL% == 0 (
    cscript /nologo %windir%/system32/slmgr.vbs -skms kms.tencentyun.com:1688
    sc query w32time | findstr RUNNING >null
    if %ERRORLEVEL% == 0 ( net start w32time )
    w32tm /config /syncfromflags:manual /manualpeerlist:"ntpupdate.tencentyun.com"
    net stop w32time
    net start w32time
    for /l %%i in (1,1,10) do (
      w32tm /resync | findstr successfully >null
      if %ERRORLEVEL% == 1 ( goto _break ) else ( C:\Windows\system32\timeout.exe /t 1 /nobreak >null )
      cscript /nologo %windir%/system32/slmgr.vbs -ato
      if %ERRORLEVEL% == 0 ( goto _break )
    )
)
:_break
del C:\ver.txt
```

阿里云的主机可以使用以下地址激活

```
slmgr /skms kms.aliyun-inc.com
slmgr /ato
```

### Win7

参考：microKMS 神龙版

### Windows Server 2019

Windows Server 2019 Standard

```
slmgr /upk
slmgr /ipk N69G4-B89J2-4G8F4-WWYCC-J464C
slmgr /skms zh.us.to
slmgr /ato
```

查看过期时间

```
slmgr /xpr
```

## Tips

### 同步时间

```
w32tm /config /syncfromflags:manual /manualpeerlist:"ntpupdate.tencentyun.com"
w32tm /resync
```