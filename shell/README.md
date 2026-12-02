# Shell設定
Linux環境で利用する便利なShellスクリプト等を一元管理して  
どの環境でもすぐに利用できる＆カスタマイズしやすい構成を作る。

## 事前準備
- 必要なパッケージはインストール済みであること。以下はUbuntuの例
```shell
sudo apt install git
```

- ツール類は mise を利用してインストールすること
```shell
curl -fsSL https://mise.run | sh && grep -q 'mise activate bash' ~/.bashrc || printf '\neval "$(~/.local/bin/mise activate bash)"\n' >> ~/.bashrc
mise use -g yt-dlp@latest
```


## 使い方
- 格納したファイルを、shellディレクトリごとHOMEにダウンロードする
- ~/.bashrc に、以下の内容を記述する

```shell
# カスタムシェル関数群の読み込み
for f in "$HOME"/shell/*.sh; do
  [ -r "$f" ] && . "$f"
done
```
書き終えたら読み込んでおくこと ```source ~/.bashrc```
