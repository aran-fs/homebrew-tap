# Aran Homebrew Tap

Official [Homebrew](https://brew.sh) tap for **Aran** CLI tools ([aran.ivjn.us](https://aran.ivjn.us)).

## Install `aran-cli`

```bash
brew install aran-fs/tap/aran-cli
```

Or tap first and install:

```bash
brew tap aran-fs/tap
brew install aran-cli
```

Both `aran-cli` and `aran-client` executables are installed into Homebrew's `bin/` directory.

## Upgrade

```bash
brew update
brew upgrade aran-cli
```

## Supported Platforms

- **macOS** Apple Silicon (`arm64`, with native menu bar tray) & Intel (`amd64`)
- **Linux** `arm64` & `x86_64` (static Go binaries)

## Documentation

See [aran-fs/aran-cli](https://github.com/aran-fs/aran-cli) for full CLI usage, offline post-quantum (`ML-KEM`) tools, local WebDAV/SMB2/NFSv3 gateway, and MetaServer sync.
