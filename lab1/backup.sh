#!/bin/bash
if [ $# -ne 1 ]; then
    echo "Ошибка: укажите абсолютный путь к каталогу" >&2; exit 1
fi
case "$1" in
    /*) ;;
    *) echo "Ошибка: '$1' - не абсолютный путь" >&2; exit 1 ;;
esac
if [ ! -d "$1" ]; then
    echo "Ошибка: '$1' не является каталогом" >&2; exit 1
fi
BACKUP_DIR="$HOME/backups"
mkdir -p "$BACKUP_DIR"
ARCHIVE="$(date '+%Y-%m-%d_%H-%M-%S').tgz"
tar -czf "$BACKUP_DIR/$ARCHIVE" -C "$(dirname "$1")" "$(basename "$1")"
echo "Создан архив: $BACKUP_DIR/$ARCHIVE"

FTP_HOST="192.168.122.1"
FTP_USER="ftpuser"
FTP_PASS="ftppass"

echo "Передача $ARCHIVE на FTP"
curl -T "$BACKUP_DIR/$ARCHIVE" "ftp://$FTP_USER:$FTP_PASS@$FTP_HOST/backups/$ARCHIVE" \
    && echo "OK: ftp://$FTP_HOST/backups/$ARCHIVE" \
    || echo "Ошибка передачи" >&2
