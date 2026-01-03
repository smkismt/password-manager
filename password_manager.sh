#!/bin/bash

echo "パスワードマネージャーへようこそ！"

read -rp "サービス名を入力してください：" service
read -rp "ユーザー名を入力してください：" user
read -rp "パスワードを入力してください：" password

echo "Thank you!"

echo "サービス名:${service}ユーザー名:${user}パスワード:${password}" >> ./password_list.txt
