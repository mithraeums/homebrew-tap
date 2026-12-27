# mithraeums/homebrew-tap

Homebrew formulas for the Mithraeum tools.

```sh
brew tap mithraeums/tap
```

| Formula | What | Install |
|---|---|---|
| `hako` | Coding agent in one C file: local models or 14 cloud providers | `brew install mithraeums/tap/hako` |
| `hake` | Terminal editor in one C file: vim, emacs or nano keys, an agent in a pane | `brew install mithraeums/tap/hake` |
| `hakm` | Inference engine in plain C: runs hako's local models, Qwen3 and Qwen3.5 | `brew install mithraeums/tap/hakm` |

Each installs the prebuilt release binary for your platform (macOS universal, Linux x86_64 / arm64).
`--HEAD` builds from source with `make` and a C compiler, nothing else.

Formulas follow upstream releases automatically (`.github/workflows/bump-formulas.yml`).
