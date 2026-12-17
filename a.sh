cat <<'EOF' > README.md
# Corvus

基于 FastAPI + PostgreSQL (`pgvector`) + React 的渐进式轻量化 Agentic RAG 知识库问答系统。

- 技术演进指南见 [docs/tech-design.md](docs/tech-design.md)
- 项目工程约定见 [AGENTS.md](AGENTS.md)
EOF

# 复用 ai-dev-kit 的 MIT LICENSE（如需 Apache-2.0 可自行替换）
cp -f ../ai-dev-kit/LICENSE ./LICENSE

cat <<'EOF' > AGENTS.md
# 项目 Agent 规则

> 本文件只记录当前项目的事实、命令、架构约束与验证门禁；通用协作原则由设备全局规则提供。
> Cursor、Codex、Antigravity 原生读取本文件；Claude Code 通过根目录 `CLAUDE.md`（`@AGENTS.md`）导入，不在 `CLAUDE.md` 中复制正文。

## 规则优先级

1. 用户当前明确指令
2. 本仓库 `AGENTS.md`
3. 工具专属规则
4. 设备全局通用底座
5. 工具默认行为

## 项目事实

- **技术栈与版本**：Python 3.14、FastAPI、PostgreSQL 16+（`asyncpg` + SQLAlchemy 2.0 + `pgvector`）、`structlog`；演进路线见 `docs/tech-design.md`
- **依赖管理与锁文件**：使用 `uv` 与 `uv.lock`，禁止使用 `uv pip`
- **目录结构**：源码 `src/corvus/`、测试 `tests/`、文档 `docs/`
- **常用命令**：
  - 单元测试：`uv run pytest`
  - 代码检查：`uv run ruff check .` / `uv run ruff format .` / `uv run pyright`
  - 最终质量门禁：`uv run pre-commit run --all-files`
- **协作约定**：核心模块由开发者主导手写，AI 负责设计评审、机制讲解与 Code Review；未经明确指令不直接代写核心业务代码
- **高风险操作与禁区**：禁止提交 `.env` 与真实凭据；禁止使用 `--no-verify` 绕过检查
EOF
