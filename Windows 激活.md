## 通过 KMS 服务激活

- 参考：[https://github.com/luodaoyi/kms-server](https://github.com/luodaoyi/kms-server)

KMS 服务器

```
kms.luody.info
kms.tencentyun.com:1688
kms.aliyun-inc.com
zh.us.to
```

激活命令

```
slmgr /skms kms.luody.info
slmgr /ato
```

查看过期时间

```
slmgr /xpr
```

### Win10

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

### Windows Server 2019

Windows Server 2019 Standard

```
slmgr /upk
slmgr /ipk N69G4-B89J2-4G8F4-WWYCC-J464C
slmgr /skms zh.us.to
slmgr /ato
```

## 通过激活工具激活

- 激活工具 HEU_KMS_Activator 可激活 VL 版本
- 激活工具 microKMS 神龙版，除了激活 VL 版本，可能还能激活其他版本

### Win7

参考：microKMS 神龙版

## 序列号

Windows XP

```
MRX3F-47B9T-2487J-KWKMF-RPWBY
```

Windows Server 2012 R2 x64_2707961

```
NB4WH-BBBYV-3MPPC-9RCMV-46XCB
```

Windows Server 2012 R2 x64_4051059

```
YJQK4-VNR69-QGGY4-86FQQ-2WDW8
NCJG2-987GH-WW786-HDHY6-VCC2M
```

Windows Server 2003 Ent

```
HXCRB TQW9R 42JK8 TQ7X2 PJRDY
```

Windows Server 2003 Std

```
JCGMJ-TC669-KCBG7-HB8X2-FXG7M
```

Windows Server 2003 x64 Std

```
BTR9T-8BJJM-K9DH8-W8GRH-7QBQY
```

Windows Server 2003 Datacenter R2

```
QQ39Y-9MGXF-C8F8Y-94XXC-3YH38
```

