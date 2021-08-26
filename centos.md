## 网络配置

- `/etc/sysconfig/network-scripts/ifcfg-eth0`
- `nmtui` [使用 NetworkManager 文本用户界面进行网络配置](https://access.redhat.com/documentation/zh-cn/red_hat_enterprise_linux/7/html/networking_guide/sec-networking_config_using_nmtui)

## 重置密码

参考：[19.4 开机过程的问题解决 | 鸟哥的 Linux 私房菜：基础学习篇 第四版](https://wizardforcel.gitbooks.io/vbird-linux-basic-4e/content/169.html)

CentOS 重置密码、根文件系统修复等，需要进入到单用户模式下操作，CentOS 6 与 7 的引导过程区别如下：

- CentOS 6 使用 grub 引导，由 `init` 初始化
- CentOS 7 使用 grub2 引导，由 `systemd` 初始化

所以两个系统在进入单用户模式有稍微的区别。

**CentOS 6**

CentOS 6 可在 GRUB 启动菜单按 `a` 修改内核参数，在内核参数最后面加上 `1` 或者 `single`，按回车启动系统即可直接登入。

**CentOS 7**

CentOS 7 可在 GRUB 启动菜单按 `e` 进入编辑界面，在 `linux16` 该行末尾增加 `rd.break` 参数，按 `Ctrl-x` 进入 RAM Disk 的环境。

根文件系统默认挂载为 `/sysroot`，并且为只读状态，为了重置密码，需要将其重新挂载为可写状态。

```bash
mount -o remount,rw /sysroot #重新挂载分区为可写
chroot /sysroot #切换到实际根分区
passwd
touch /.autorelabel # 如果系统启用 SELinux，这一步很重要，否则修改操作不会生效
exit # 退回 RAM Disk 的环境才能执行重启
reboot
```
