## 安装

```
yum install tmux -y
```

## 命令行参数

|                参数                 |   说明   |
| ---------------------------------- | -------- |
| `new [-s session-name]`            | 新建会话 |
| `ls`                               | 列出会话 |
| `a [-t target-session]`            | 连接会话 |
| `kill-session [-t target-session]` | 删除会话 |

## 快捷键

|      窗口管理       |      说明      |
| ------------------ | -------------- |
| `PREFIX` + `c`     | 新建窗口        |
| `PREFIX` + `p`     | 切换上一个窗口  |
| `PREFIX` + `[0-9]` | 切换[0-9]号窗口 |
| `PREFIX` + `f`     | 查找窗口        |
| `PREFIX` + `w`     | 选择窗口        |
| `PREFIX` + `&`     | 关闭窗口        |


|      面板管理       |       说明       |
| ------------------ | ---------------- |
| `PREFIX` + `%`      | 新建垂直分割面板   |
| `PREFIX` + `"`      | 新建水平分割面板   |
| `PREFIX` + `o`      | 循环切换面板       |
| `PREFIX` + `方向键` | 通过方向键切换面板 |
| `PREFIX` + `空格`   | 切换面板布局       |
| `PREFIX` + `x`      | 关闭面板          |


|    其他操作    |    说明     |
| -------------- | ----------- |
| `PREFIX` + `:` | 进入命令模式 |

## 配置文件

~/.tmux.conf

适用 tmux 版本：

```bash
bind r source-file ~/.tmux.conf \; display "Reload tmux setting."

bind h select-pane -L
bind j select-pane -D
bind k select-pane -U
bind l select-pane -R
bind -r H resize-pane -L 5
bind -r J resize-pane -D 5
bind -r K resize-pane -U 5
bind -r L resize-pane -R 5
set -g repeat-time 2000

set -g status-fg white
set -g status-bg black
setw -g window-status-fg cyan
setw -g window-status-bg default
setw -g window-status-attr dim
setw -g window-status-current-fg white
setw -g window-status-current-bg red
setw -g window-status-current-attr bright
setw -g monitor-activity on
set -g visual-activity on

set -g message-fg white
set -g message-bg black
set -g message-attr bright

set -g status-utf8 on
set -g status-justify centre
set -g status-left-length 40
set -g status-left "#[fg=green]Session: [#S]  "
set -g status-right "#h %m-%d %R"

#set -g mode-mouse on
#set -g mouse-select-pane on
#set -g mouse-resize-pane on
#set -g mouse-select-window on
set -g mouse on
```