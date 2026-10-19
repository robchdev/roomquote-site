#!/bin/sh
# Publishes this folder as the public site https://robchdev.github.io/roomquote-site/
cd "$(dirname "$0")" || exit 1
gh repo create robchdev/roomquote-site --public --source=. --push --description "RoomQuote support and privacy pages" || exit 1
gh api -X POST repos/robchdev/roomquote-site/pages -f "source[branch]=main" -f "source[path]=/" >/dev/null && echo "Pages on: https://robchdev.github.io/roomquote-site/"
