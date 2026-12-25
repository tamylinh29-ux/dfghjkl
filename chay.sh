#!/bin/sh
cd "$(dirname "$0")" || exit 1
[ -d venv ] || python3 -m venv venv
venv/bin/pip install -r requirements.txt && venv/bin/python app.py "$@"
