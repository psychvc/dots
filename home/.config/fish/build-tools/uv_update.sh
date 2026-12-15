#!/bin/bash

set -x

sudo pip install uv --break-system-packages
sudo pip2 install uv --break-system-packages

uv lock --check --exclude-newer="$(awk -F'"' <uv.lock '/^exclude-newer[[:space:]]*=/ {print $2}')"
uv pip install --group=dev
uv pip2 install --group=dev

python2 -c 'import sphinx; import sphinx_markdown_builder'
python3 -c 'import sphinx; import sphinx_markdown_builder'
