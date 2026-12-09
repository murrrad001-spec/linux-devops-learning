#!/bin/bash

if [[ $# -ne 2 ]];then
    echo "Ошибка: укажите старый и новый IP"
    exit 1
fi

old_ip="$1"
new_ip="$2"

if [[ ! "$new_ip" =~ ^([0-9]|[1-9][0-9]|1[0-9][0-9]|2[0-4][0-9]|25[0-5])(\.([0-9]|[1-9][0-9]|1[0-9][0-9]|2[0-4][0-9]|25[0-5])){3}$ ]]; then
    echo "Ошибка: неверный формат IPv4"
    exit 6
fi
if [[ ! "$old_ip" =~ ^([0-9]|[1-9][0-9]|1[0-9][0-9]|2[0-4][0-9]|25[0-5])(\.([0-9]|[1-9][0-9]|1[0-9][0-9]|2[0-4][0-9]|25[0-5])){3}$ ]]; then
    echo "Ошибка: неверный формат IPv4"
    exit 7
fi

if [[ "$old_ip" == "$new_ip" ]]; then
    echo "Ошибка: новый IP совпадает со старым"
    exit 5
fi

if [[ ! -f server.conf ]]; then
     echo "Ошибка: файл server.conf не найден"
     exit 2
fi

if (( $(grep -c "^SERVER_IP=" server.conf) != 1 )); then
    echo "Ошибка: строка SERVER_IP должна встречаться ровно один раз"
    exit 8
fi

if grep -Fqx "SERVER_IP=$old_ip" server.conf; then
    echo "Старый IP найден"
else
    echo "Ошибка: старый IP не найден в файле"
    exit 1
fi

if [[ -f server_new.conf ]]; then
    echo "Ошибка: server_new.conf уже существует"
    exit 3
fi
if sed 's|^SERVER_IP=.*|SERVER_IP='"$new_ip"'|' server.conf > server_new.conf; then
    echo "Успешная замена IP"
else
    echo "Ошибка: IP не был заменен"
    exit 4
fi
