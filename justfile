# shellcheck shell=bash

set unstable := true

# List available recipes
default:
    @just --list

# Format all source files
format:
    #!/usr/bin/env bash
    set -euo pipefail
    find src test -name '*.hs' -print0 | xargs -0 fourmolu -i
    cabal-fmt -i cardano-read-ledger.cabal
    nixfmt ./*.nix nix/*.nix

# Run hlint
hlint:
    #!/usr/bin/env bash
    set -euo pipefail
    find src test -name '*.hs' -print0 | xargs -0 hlint

# Build all components
build:
    #!/usr/bin/env bash
    set -euo pipefail
    cabal build all --enable-tests --enable-benchmarks

# Run tests
test:
    #!/usr/bin/env bash
    set -euo pipefail
    cabal test --enable-tests --enable-benchmarks

# Full CI pipeline
CI:
    #!/usr/bin/env bash
    set -euo pipefail
    just format
    just hlint
    just build
    just test

# Serve docs locally
watch-docs:
    #!/usr/bin/env bash
    set -euo pipefail
    mkdocs serve

# Deploy docs to GitHub Pages
deploy-docs:
    #!/usr/bin/env bash
    set -euo pipefail
    mkdocs gh-deploy --clean
