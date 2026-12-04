#!/usr/bin/env bash
set -euo pipefail

root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
venv="$root/.venv"

if [[ ! -x "$venv/bin/python" ]]; then
    "${PYTHON:-python3}" -m venv "$venv"
fi

"$venv/bin/python" -m pip install --disable-pip-version-check -r "$root/src/requirements.txt"
"$venv/bin/python" "$root/src/app/app.py" --install-shortcut
echo 'Готово. Открой Majestic RP Linux в меню приложений.'
