# genai-mkdocs-hands-on

## 開発環境の準備

ランタイムとタスクはmiseで管理する。Node.js、Python、pnpm、uvのバージョンとタスク定義の正本は[mise.toml](mise.toml)である。
JavaScriptの依存パッケージはpnpm、Pythonの依存パッケージはuvで管理する。

miseが未導入の場合は、[公式インストール手順](https://mise.jdx.dev/installing-mise.html)にしたがって導入する。

WindowsではPowerShellで実行する。

```powershell
winget install jdx.mise
```

Linuxでは公式インストールスクリプトを実行する。

```bash
curl -fsSL https://mise.run | sh
```

導入後は[公式のシェル設定](https://mise.jdx.dev/cli/activate.html)にしたがってmiseを有効にし、ターミナルを開き直す。
リポジトリーのルートで設定を信頼し、必要なツールと依存パッケージを導入する。

```bash
mise trust
mise install
mise run setup
```

PDFや画像の生成に必要なブラウザーは、使用する環境で追加導入する。

```bash
mise run setup:browser
```

Debian/Ubuntuでは、PDF生成とブラウザーに必要なOSパッケージを別途導入する。

```bash
bash scripts/setup-system.sh
```

主なタスクは以下のとおりである。タスクの全一覧は`mise tasks`で確認できる。

| コマンド | 用途 |
| --- | --- |
| `mise run setup` | 依存パッケージの導入とエージェント設定の生成 |
| `mise run setup:browser` | Playwright用Chromiumの導入 |
| `mise run mkdocs` | MkDocsのプレビュー |
| `mise run mkdocs:build` | PDFと画像を含むサイトのビルド |
| `mise run marp` | Marpのプレビュー |
| `mise run marp:build` | スライドのPDF生成 |
| `mise run lint:text` | 文章の校正 |
| `mise run lint:text:fix` | 校正エラーの自動修正 |

## ハンズオン手順

1. [VS Code (code-server) の初期化](manuals/01.vscode.md)
2. [GitHub リポジトリの準備](manuals/02.github.md)
3. [MkDocs の利用](manuals/03.mkdocs.md)
4. [textlint を活用する](manuals/04.textlint.md)
5. [Pull Request を送る](manuals/05.pull_request.md)
6. [PDF 化する](manuals/06.pdf.md)
7. [Mermaid 記法](manuals/07.mermaid.md)
8. [Marp によるスライドの作成](manuals/08.marp.md)
9. [.pagesファイルによるナビゲーション指定](manuals/09.pages.md)


## AIエージェントのサインイン手順

- [Claude Code](03.claude-code.md)
- [Cursor CLI](04.cursor.md)
- [Codex CLI](05.codex.md)
- [GitHub Copilot CLI](06.copilot.md)

## WSL で VS Code から利用する

前提:

- Dockerが利用できる環境
- VS Code
- VS Code 拡張 `Dev Containers`

手順（WSL）:

1. WSLなどでこのリポジトリーをフォークし、クローンする

   ```bash
   cd ~
   git clone https://github.com/your-username/genai-mkdocs-hands-on.git
   ```

2. WSL でこのリポジトリーを開く。

   ```bash
   cd genai-mkdocs-hands-on
   code .
   ```

3. VS Code で `Reopen in Container` を実行する。
4. 初回起動時は `.devcontainer/devcontainer.json` に従って依存関係が自動で導入される。

