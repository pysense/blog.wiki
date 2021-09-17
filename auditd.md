## 参考

- [第 5 章 系统审核 Red Hat Enterprise Linux 7 | Red Hat Customer Portal](https://access.redhat.com/documentation/zh-cn/red_hat_enterprise_linux/7/html/security_guide/chap-system_auditing)


Debian 系默认未安装

```
apt install auditd
```

## Tips

- 重启 auditd 服务需要使用 `service auditd restart`
- audit 规则可通过 auditctl 命令或 /etc/audit/rules.d/audit.rules 配置文件来更改
	- auditctl 命令使配置立即生效，但重启服务后会丢失配置的规则
	- /etc/audit/rules.d/audit.rules 配置文件规则可持久化，需要重启服务（重启后更新配置文件 /etc/audit/audit.rules）
	- /etc/audit/rules.d/audit.rules 配置也可通过 augenrules --load 导入 /etc/audit/audit.rules
- 配置规则示例可参考 /usr/share/doc/audit-2.8.5/rules/
- 查看状态：auditctl -s
- 查看规则：auditctl -l
- 添加规则：auditctl -w 路径 -p 规则 -k 关键字
	- -p 规则包含：w, r, x, a
	- -k 是可选项，用于日志过滤
- 删除规则：auditctl -W 路径 -p 规则 -k 关键字
- 定义系统调用规则：auditctl -a  action,filter -S system_call -F field=value -k key_name
	-  action 可以为：always, never
	-  filter 可以为：task, exit, user, exclude
	-  system_call 明确出系统调用的名字，多个系统调用就指定多个 -S 参数
		-  `ausyscall --dump` 可以查看 auditd 支持的所有 SYSCALL 选项，或者查看文件：/usr/include/asm/unistd_64.h
	-  field=value 作为附加选项，修改规则以匹配特定架构、GroupID、ProcessID 等的事件
