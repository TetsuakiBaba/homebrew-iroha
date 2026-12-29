# homebrew-iroha

日本語入力 [iroha](https://github.com/TetsuakiBaba/iroha)（いろは）の Mac 版を [Homebrew](https://brew.sh/ja/) で入れるための tap です。

## 入れる

```sh
brew install --cask tetsuakibaba/iroha/iroha
```

入れたあと、「システム設定」→「キーボード」→「入力ソース」の「編集」→「＋」→「日本語」→「iroha」を選びます。一覧に出ないときは、一度ログアウトしてから試してください。

- macOS 14 以降、Apple シリコンの Mac が必要です。
- 入るのは、iroha の [Releases](https://github.com/TetsuakiBaba/iroha/releases/latest) にある zip と同じものです。Apple の Developer ID で署名し、公証を受けています。
- `brew install iroha` のように短い名前だけで打つと、この tap のものは入りません。上の形で打ってください。

### zip から入れた iroha がすでにあるとき

```sh
brew install --cask --adopt tetsuakibaba/iroha/iroha
```

今ある iroha をそのまま Homebrew の管理に加えます。先に iroha を最新の版にしておいてください。

## 更新する

新しい版が出ると iroha が知らせるので、そこから更新します。`brew upgrade` は、自分で更新するアプリを既定では対象にしません。`brew reinstall` や `brew upgrade --greedy` で入れ替えると、入力ソースの一覧から iroha が外れることがあります。そのときは、もう一度追加してください。

## 消す

「システム設定」の入力ソースの一覧から iroha を外してから、次を実行します。

```sh
brew uninstall --cask tetsuakibaba/iroha/iroha
```

ユーザ辞書・学習・変換モデル・設定は残ります。これらも消すときは `--zap` を付けます。データの置き場所を iCloud Drive や Dropbox に変えている場合、そのフォルダは消えません。仮想マイク「iroha mic」を入れている場合は、先に iroha の設定 → 「入力」→「専用デバイス」の「取り除く…」で取り除いてください。

## この tap の更新

`.github/workflows/update.yml` が 1 日 1 回 iroha の最新の Release を確かめ、新しければ `Casks/iroha.rb` の版と SHA-256 を書き換えます。

## ライセンス

この tap の定義ファイルは MIT ライセンスです。iroha 本体と変換モデルのライセンスは [iroha のリポジトリ](https://github.com/TetsuakiBaba/iroha)にあります。
