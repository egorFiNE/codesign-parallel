# codesign_parallel

A wrapper that accepts standard `codesign` arguments plus a list of binaries, then distributes the signing work across multiple CPU cores for improved throughput.

## Usage

```
codesign_parallel [PARALLEL_OPTIONS] [CODESIGN_OPTIONS...] -- BINARY1 [BINARY2 ...]
```

Note: unlike with original `codesign`, `--` is a mandatory delimiter before the list of binaries for `codesign_parallel`.

### codesign_parallel options (wrapper-specific, stripped before passing to codesign)

| Flag | Description |
|------|-------------|
| `--parallel=N` | Override auto-detected CPU count with N workers |
| `--fail-fast` | Kill all workers immediately when any `codesign` fails (default: power through to the bitter end) |

All other arguments before `--` are passed directly to `codesign`.

### Examples

```bash
# Sign multiple binaries with identity
codesign_parallel -s "Developer ID" --options runtime -- app1 app2 app3

# Limit parallelism to 4 workers
codesign_parallel --parallel=4 -s "Developer ID" -- *.dylib
```

## Installation

```bash
make
make install
```

No homebrew formula yet.

## License

MIT.
