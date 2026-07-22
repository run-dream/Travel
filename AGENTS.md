## Agent skills

### Issue tracker

Issues live as markdown files under `.scratch/<feature>/`. See `docs/agents/issue-tracker.md`.

### Triage labels

Five canonical triage roles with default label strings. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context layout: `CONTEXT.md` and `docs/adr/` at the repo root. See `docs/agents/domain.md`.

### Project skills

Canonical skills live in `.claude/skills/`. Cursor Cloud also loads `.cursor/skills/` (kept in sync via `scripts/sync-cursor-skills.sh`).

| Skill | Path |
|-------|------|
| UI | `.cursor/skills/ui-skills/SKILL.md` |
| GSAP | `.cursor/skills/gsap-skills/SKILL.md` |

## Cursor Cloud specific instructions

### Environment

- Repo-level Cloud env: `.cursor/environment.json`（`install`: `cd api && npm ci`）。
- Secrets（如 `AOAI_*`）请在 Cursor Dashboard → Secrets 配置，不要写入仓库。
- 本地 Function 配置模板：`api/local.settings.example.json` → 复制为 `api/local.settings.json`（已 gitignore）。

### Verify before claiming done

```bash
# API 单元测试
cd api && npm test

# 静态前端本地预览（任选其一）
npx --yes serve -l 3000 app
# 或：python3 -m http.server 3000 -d app
```

### Local full stack（按需）

完整本地联调需要 Azurite + Azure Functions Core Tools；默认 Cloud 镜像未必预装。需要时再安装并启动：

```bash
# 示例：仅代理模式（见 scripts/dev-local.sh）
./scripts/dev-local.sh proxy
```

无 Azure 凭证时，优先跑 `api` 测试与静态前端语法/布局检查，不要为了联调去提交密钥。

### Frontend notes

- `app/`：行程生成平台（主产品面）
- `云南/`：手写云南行程页；改 `旅游计划.html` 后需同步 `云南/index.html`
- 无前端构建步骤；ES modules 不能用 `file://` 打开
