#!/usr/bin/env bash

cd $(git rev-parse --show-toplevel)

rm -rf \
    src/web \
    src/test \
    src/priv \
    src/lib \
    src/deps \
    src/assets \
    src/config \
    src/_build \
    src/rel

rm -f src/AGENTS.md src/README.md src/mix.exs src/mix.lock src/.formatter.exs src/.gitignore

cd -
