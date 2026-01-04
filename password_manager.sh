#!/bin/bash

echo "パスワードマネージャーへようこそ！"

while true; do
  read -rp "次の選択肢から入力してください(Add Password/Get Password/Exit)：" menu

  case "$menu" in

  "Add Password")
    read -rp "サービス名を入力してください：" service
    read -rp "ユーザー名を入力してください：" user
    read -rp "パスワードを入力してください：" password

    echo "サービス名：${service}ユーザー名：${user}パスワード：${password}" >>./password_list.txt
    echo "パスワードの追加は成功しました。"
    ;;

  "Get Password")
    read -rp "サービス名を入力してください：" service
    # -qでifの条件式のgrepと実行内容のgrepの表示が防げた
    # "サービス名："まで含めることでuserとpasswordからのgrepを防ぐ
    if grep -q "サービス名：${service}" ./password_list.txt; then
      # sed "s/置換前/置換後/"が置換の基本形
      grep $service ./password_list.txt | sed "s/ユーザー名：/\nユーザー名：/; s/パスワード：/\nパスワード：/"
    else
      echo "そのサービスは登録されていません。"
    fi
    ;;

  "Exit")
    echo "Thank you!"
    break
    ;;

  *)
    echo "入力が間違えています。Add Password、Get Password、Exitのから入力してください。"
    ;;
  esac
done
