cask "iroha" do
  version "0.22.0"
  sha256 "0ee65a66511146670596d2bc594dace9b353076a9ce5df069db286db98ae1488"

  url "https://github.com/TetsuakiBaba/iroha/releases/download/v#{version}/iroha-#{version}.zip"
  name "iroha"
  name "いろは"
  desc "Japanese input method with on-device neural kana-kanji conversion"
  homepage "https://tetsuakibaba.github.io/iroha/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  input_method "iroha.app"

  # 入れ替えたあとに古いプロセスが動き続けないように終える（次に入力したときに macOS が起動する）。
  # on_upgrade を配列にしているのは、記号 1 つだけだと更新のときに無視されるため（Homebrew 7.0.7 で確認）
  uninstall signal:     [["TERM", "dev.iroha.inputmethod.iroha"]],
            on_upgrade: [:signal]

  zap trash: [
    "~/Library/Application Support/iroha",
    "~/Library/Caches/iroha",
    "~/Library/Preferences/dev.iroha.inputmethod.iroha.plist",
  ]

  caveats <<~EOS
    入力ソースに追加してください:
      システム設定 > キーボード > 入力ソース > 編集 > ＋ > 日本語 > iroha
    一覧に出ないときは、一度ログアウトしてからもう一度開いてください。

    新しい版が出ると、iroha が知らせます（brew upgrade は使いません）。
  EOS
end
