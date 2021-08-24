## 安装 WSL

参考：

- [Install WSL on Windows 10 | Microsoft Docs](https://docs.microsoft.com/en-us/windows/wsl/install-win10)
- [下载 Windows 10 虚拟机](https://developer.microsoft.com/en-us/windows/downloads/virtual-machines/) 微软提供的带有 WSL 的 Win10 虚拟机

首先执行 `winver` 确认系统版本是否支持安装 WSL2，对于 x64 系统：

- 版本号至少需要 1903 Build 18362 或以上
- 版本号为 2004 Build 20262 或以上可以直接通过 `wsl --install` 安装
- 确认系统版本支持后可通过以下方式手动安装

1）启用 WSL 功能

```
dism.exe /online /enable-feature /featurename:Microsoft-Windows-Subsystem-Linux /all /norestart
```

2）启用虚拟机平台功能（执行完重启系统）

```
dism.exe /online /enable-feature /featurename:VirtualMachinePlatform /all /norestart
```

3）安装 Linux 内核更新包

下载地址：https://wslstorestorage.blob.core.windows.net/wslblob/wsl_update_x64.msi

4）设置缺省版本为 WSL2（如果在 VirtualBox 安装，缺省不支持 WSL2，请跳过此步骤使用默认的 WSL1）

```
wsl --set-default-version 2
```

版本区别：https://aka.ms/wsl2

5）安装 Linux 发行版

在 Microsoft Store 搜索 WSL，安装选择的 Linux 发行版。

## Tips

### 显示中文

```bash
sudo apt-get install language-pack-zh-hans
```

### WSL 与 Windows 文件系统互访

1）资源管理器访问 WSL 文件系统：`\\wsl$`

2）WSL 访问 Windows 文件系统（已自动挂载）：`ls /mnt/`