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
セットアップスクリプトを実行する
```shell
curl -fsSL https://raw.githubusercontent.com/kawamori0323/kawamori0323/main/shell/init/setup.sh | bash
```
セットアップしたら読み込み直しておくこと ```source ~/.bashrc```

> スクリプト内でやっていることは以下の通り
> - リポジトリ内のファイルを、shellディレクトリごとHOMEにダウンロードする
> - ~/.bashrc から読み込むようにする

