#!/bin/sh
# Запуск на Amvera: рабочие папки бота переносятся в постоянное хранилище.
set -e
DATA="${PERSIST_DIR:-/data}"

for dir in castor_data storage configs plugins; do
    mkdir -p "$DATA/$dir"
    if [ -d "$dir" ] && [ ! -L "$dir" ]; then
        cp -Rn "$dir/." "$DATA/$dir/" 2>/dev/null || true
        rm -rf "$dir"
    fi
    ln -sfn "$DATA/$dir" "$dir"
done

exec python main.py --no-dialog
