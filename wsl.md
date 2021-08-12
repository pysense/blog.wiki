参考：[Install WSL on Windows 10 | Microsoft Docs](https://docs.microsoft.com/en-us/windows/wsl/install-win10)

```
dism.exe /online /enable-feature /featurename:Microsoft-Windows-Subsystem-Linux /all /norestart
dism.exe /online /enable-feature /featurename:VirtualMachinePlatform /all /norestart
```

## Tips

### 显示中文

```bash
sudo apt-get install language-pack-zh-hans
```

### WSL 与 Windows 文件系统互访

1）资源管理器访问 WSL 文件系统：`\\wsl$`

2）WSL 访问 Windows 文件系统（已自动挂载）：`ls /mnt/`