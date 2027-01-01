<p align="center"><img src="assets/logo.png" width="96" alt="Kosmodrom"></p>

# Kosmodrom plugin for ChatGPT and Codex

Connects ChatGPT to [Kosmodrom](https://www.kosmodrom.ai/en/), a task tracker for product teams, through the Kosmodrom MCP server.
ChatGPT can show your work queue and task cards, read and update projects, features, tasks and bugs, and work with team
chats, worklogs and agent memory - on behalf of the signed-in user and within their privileges.

The plugin uses the open [Agent Plugins 1.0](https://agent-plugins.org) format.

## Server

| Server | Address | Sign-in |
|---|---|---|
| `kosmodrom` | `https://mcp.kosmodrom.ai` | OAuth: ChatGPT opens Kosmodrom sign-in and asks to allow access |

## Install

The plugin is not in the ChatGPT plugin directory yet. Until it is published, connect the server by its address: the
steps are in your Kosmodrom profile, **AI agents** tab, **ChatGPT**.

## What ChatGPT gets

- Tools to search and read tasks, features and products, create and update them, move tasks through their stages,
  read and write chat messages.
- Interactive widgets for the work queue and task cards.

Deleting data and releasing versions happen only at the user's explicit request.

## Files

| File | Purpose |
|---|---|
| `plugin.json` | Directory listing, test cases for the OpenAI review and release notes |
| `mcp.json` | Address of the Kosmodrom MCP server and its OAuth endpoints, required by the OpenAI portal |
| `scripts/build.sh` | Builds `dist/kosmodrom-chatgpt-<version>.zip` for the [OpenAI plugin portal](https://platform.openai.com/plugins) |

OpenAI accepts a ZIP rather than a link to a repository: after changing the listing or the test cases, raise `version`
in `plugin.json`, build a new ZIP and upload it. The test cases use a demo company. Demo account credentials and the
domain verification token are entered in the portal and are never stored here.

## Other clients

Kosmodrom plugins for [Cursor](https://github.com/Kosmodrom-ai/plugin-cursor), [VS Code and Copilot CLI](https://github.com/Kosmodrom-ai/plugin-vscode), [Google Antigravity](https://github.com/Kosmodrom-ai/plugin-antigravity) and [Kimi Code](https://github.com/Kosmodrom-ai/plugin-kimi-code) live in their own repositories.

## License

[MIT](LICENSE)

---

## Кратко по-русски

Плагин Космодрома для ChatGPT и Codex, открытый формат Agent Plugins 1.0. Сервер `kosmodrom` входит через OAuth
(`https://mcp.kosmodrom.ai`). В каталоге ChatGPT плагина пока нет: до публикации подключите сервер по адресу, шаги - в
профиле Космодрома, вкладка «AI Агенты», ChatGPT.

OpenAI принимает ZIP, а не ссылку на репозиторий. Сборка: `scripts/build.sh`, архив появится в `dist/`. Перед новой
сборкой поднимите `version` в `plugin.json`.
