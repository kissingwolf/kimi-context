# 🧠 Kimi Context

为 Kimi Coder 添加长期记忆能力的上下文管理工具。

## ✨ 特性

- 📋 **项目上下文** - 自动加载技术栈、开发规范
- 📝 **会话历史** - 记录关键决策和待办事项
- 🚀 **一键复制** - 快速复制上下文到剪贴板
- ⚡ **轻量快速** - 单个脚本，无需依赖

## 🚀 快速开始

### 安装

```bash
curl -fsSL https://raw.githubusercontent.com/kissingwolf/kimi-context/main/install.sh | bash
```

或手动安装：

```bash
curl -fsSL https://raw.githubusercontent.com/kissingwolf/kimi-context/main/kimi-context > ~/bin/kimi-context
chmod +x ~/bin/kimi-context
```

### 使用

```bash
# 进入项目目录
cd your-project

# 初始化 Kimi 记忆系统
kimi-context -i

# 复制上下文到剪贴板（粘贴到 Kimi 使用）
kimi-context

# 查看帮助
kimi-context --help
```

## 📋 命令

| 命令 | 说明 |
|------|------|
| `kimi-context` | 复制完整上下文到剪贴板 |
| `kimi-context -s` | 复制摘要版本 |
| `kimi-context -t` | 复制待办事项 |
| `kimi-context -o` | 编辑上下文文件 |
| `kimi-context -i` | 初始化新项目 |

## 🏗️ 项目结构

初始化后会在项目中创建：

```
your-project/
├── .kimi/
│   ├── CONTEXT.md      # 项目背景和规范
│   ├── sessions/       # 会话历史
│   └── snippets/       # 代码片段
└── .vscode/
    └── tasks.json      # VS Code 任务
```

## 💡 使用流程

1. **开始会话前**：运行 `kimi-context` 复制上下文
2. **粘贴到 Kimi**：在 Kimi 对话框中粘贴上下文
3. **对话结束后**：更新 `.kimi/CONTEXT.md` 的会话历史

## 📝 CONTEXT.md 模板

```markdown
# Kimi Coder 项目上下文

## 项目概述
**项目名称**: MyApp
**技术栈**: React + TypeScript + Node.js
**主要语言**: TypeScript

## 开发规范
- 使用函数组件
- 状态管理: Zustand
- 样式: Tailwind CSS

## 待办事项
- [ ] 完成用户认证
- [ ] 添加单元测试

## 会话历史
### 2026-02-07
**主题**: 初始化项目
**决策**: 使用 Vite 作为构建工具
```

## 🔧 配置

### 环境变量

| 变量 | 说明 | 默认值 |
|------|------|--------|
| `EDITOR` | 编辑上下文的编辑器 | `vim` 或系统默认 |

### VS Code 集成

在 `.vscode/keybindings.json` 中添加：

```json
[
  {
    "key": "ctrl+shift+k",
    "command": "workbench.action.tasks.runTask",
    "args": "🚀 Kimi: 复制上下文"
  }
]
```

## 🛠️ 系统要求

- macOS / Linux / Windows (WSL)
- `pbcopy` (Mac) 或 `xclip`/`xsel` (Linux)

## 🤝 贡献

欢迎提交 Issue 和 PR！

## 📄 许可

MIT License
