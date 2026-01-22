# WSL2用Nix環境セットアップ

会社のプロキシ環境下でも簡単にWSL2環境構築ができるようにするためのNix環境設定です。GitHub Actionsでビルドしたnix-storeをエクスポートし、オフラインでインポートできるようにします。

## 環境

| 項目 | 値 |
|------|------|
| OS | Windows + WSL2 (Ubuntu) |
| ホームディレクトリ | `/home/ubuntu` |
| ユーザー名 | `ubuntu` |

## 管理対象ツール

- **Neovim**: Luaベース + lazy.nvim + ddc/ddu
- **fishシェル**: VIモード + starship + zoxide
- **mise**: Node.js (LTS, 23, 24), Bun, Deno, Go, Python, Rust (Nightly)
- **zellij**: ペイン管理
- **CLIツール**: ripgrep, fd, jq, yq, bat, eza, fzf, just

## セットアップ手順

### 1. リポジトリのクローン

```bash
git clone <repository-url>
cd <repository>
```

### 2. GitHub Actionsでビルド

以下のいずれかの方法でnix-storeをビルド・エクスポートします。

#### 手動トリガー

1. GitHub Actionsページに移動
2. "Build and Export Nix Store" ワークフローを選択
3. "Run workflow" をクリック
4. バージョン番号（例: `v1.0.0`）を入力して実行

#### 自動ビルド

- `main` ブランチへのプッシュ時に自動ビルド
- 毎週日曜日の0:00（UTC）に自動ビルド

### 3. WSL2でインストール

```bash
# Nixが未インストールの場合は先にインストール
curl -L https://install.determinate.systems/nix | sh -s -- install

# セットアップスクリプトを実行
bash scripts/install-wsl2.sh
```

## プロジェクト構成

```
working-development/
├── .github/
│   └── workflows/
│       └── build-and-export.yml    # GitHub Actions workflow
├── flake.nix                         # ルートflake定義
├── home-manager/
│   ├── flake.nix                     # WSL2用ホームマネージャー設定
│   └── modules/                      # 各ツールの設定モジュール
│       ├── neovim/
│       ├── fish/
│       ├── mise/
│       ├── starship/
│       ├── zellij/
│       ├── eza/
│       └── git/
├── scripts/
│   ├── export-nix-store.sh           # nix-store exportスクリプト
│   ├── import-nix-store.sh           # nix-store importスクリプト
│   └── install-wsl2.sh               # WSL2初期セットアップスクリプト
└── README.md
```

## 動作確認

```bash
# Neovim
nvim --version

# Fishシェル（starshipプロンプト、VIモード）
fish

# mise
mise ls

# Zellij
zellij --version

# ripgrep
rg --version
```

## Nix Storeパス確認

```bash
nix-store --query --requisites ~/.local/state/home-manager
```

## ライセンス

MIT
