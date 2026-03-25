# codex-session-delete

把原本的 `delete_session.sh` 改成了一个可被 `.oh-my-zsh` 加载的插件。

## 目录结构

```text
codex-session-delete/
├── codex-session-delete.plugin.zsh
└── README.md
```

## 安装

把整个目录复制到：

```bash
~/.oh-my-zsh/custom/plugins/codex-session-delete
```

然后修改 `~/.zshrc`：

```zsh
plugins=(
  ...
  codex-session-delete
)
```

最后执行：

```bash
source ~/.zshrc
```

## 用法

```bash
codex-delete-session <session-id>
```

或使用别名：

```bash
codex-del-session <session-id>
```

## 可选环境变量

- `CODEX_HOME`: 默认是 `~/.codex`
- `CODEX_HISTORY_CLI`: 如果你想手动指定 `history-cli.js` 路径，可以覆盖默认值

## 这次改造的关键点

- 去掉了脚本的 shebang，因为插件不是独立脚本执行
- 把 `exit` 改成了 `return`，避免插件函数直接退出整个 shell
- 把逻辑包装进 `codex-delete-session` 函数，供 oh-my-zsh 加载后直接调用
- 保留了原始脚本对 `session-id`、`CODEX_HOME` 和 `history-cli.js` 的兼容逻辑
