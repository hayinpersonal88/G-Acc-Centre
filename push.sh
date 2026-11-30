#!/data/data/com.termux/files/usr/bin/bash

set -e

# Pastikan berada di repository Git
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || {
    echo "Error: bukan folder Git."
    exit 1
}

# Tambahkan seluruh perubahan
git add -A

# Cek apakah ada perubahan untuk di-commit
if git diff --cached --quiet; then
    echo "Tidak ada perubahan untuk di-commit."
    exit 0
fi

# Commit otomatis dengan tanggal dan waktu
git commit -m "Auto push $(date '+%Y-%m-%d %H:%M:%S')"

# Push ke GitHub
git push origin HEAD

echo "Push berhasil."
