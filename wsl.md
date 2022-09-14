## 1. 安装 WSL

参考：

- [Install WSL on Windows 10 | Microsoft Docs](https://docs.microsoft.com/en-us/windows/wsl/install-win10)
- [安装 WSL | Microsoft Docs](https://docs.microsoft.com/zh-cn/windows/wsl/install)

首先执行 `winver` 确认系统版本是否支持安装 WSL2，对于 x64 系统：版本号至少需要 1903 Build 18362 或以上，如果版本号为 2004 Build 20262 或以上可以直接选择自动安装。

### 1.1. 自动安装

执行命令：`wsl --install`

### 1.2. 手动安装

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

在 Microsoft Store 搜索 WSL，安装选择的 Linux 发行版，或者执行以下命令安装

```
wsl --list --online # 查看可安装的系统列表
wsl --install -d ubuntu # 安装 Ubuntu
```

### 1.3. WSL on VirtualBox

在 VirtualBox 虚拟的系统上安装 WSL，需要满足以下条件：

- VirtualBox 虚拟机配置开启【嵌套 VT-x/AMD-V】扩展特性
- 禁用 Hyper-V 虚拟化 `bcdedit /set hypervisorlaunchtype off`

如果需要 VirtualBox 与 Hyper-V+WSL2 共存，目前网上的做法如下（实际测试未成功）：

1）设置 `hypervisorlaunchtype` 为 `auto`（需要管理员权限）

```
bcdedit /set hypervisorlaunchtype auto
```

2）VirtualBox 版本需要 6.0 以上

3）VirtualBox 虚拟机配置开启【嵌套 VT-x/AMD-V】扩展特性

```
VBoxManage modifyvm Win10 --nested-hw-virt on
```

执行该命令后，虚拟机配置页【系统】-【处理器】将选中【启用嵌套 VT-x/AMD-V】（默认灰色不可选）

4）VirtualBox 设置 `VBoxInternal/NEM/UseRing0Runloop` 为 0（与 Hyper-V+WSL2 共存）

```
VBoxManage setextradata global "VBoxInternal/NEM/UseRing0Runloop" 0
```

目前测试设置失败，启动时提示错误（VirtualBox 6.1.22）：

> Cannot enable nested VT-x/AMD-V without nested-paging and unresricted guest execution!

### 1.4. 预装 WSL 的虚拟机

微软提供预装 WSL 的 Win10 开发机，从这里下载：[下载 Windows 10 虚拟机](https://developer.microsoft.com/en-us/windows/downloads/virtual-machines/)

## 2. Tips

### 2.1. 显示中文

```bash
sudo apt-get install language-pack-zh-hans
```

### 2.2. WSL 与 Windows 文件系统互访

1）资源管理器访问 WSL 文件系统：`\\wsl$`

2）WSL 访问 Windows 文件系统（已自动挂载）：`ls /mnt/`

### 2.3. WslRegisterDistribution failed with error: 0x80370102

- https://www.thewindowsclub.com/error-0x80370102-the-virtual-machine-could-not-be-started