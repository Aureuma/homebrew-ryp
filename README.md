# TerraBillion Homebrew tap

| Formula | What it installs |
|---|---|
| `ryp` | [TerraBillion RYP](https://github.com/SHi-ON/ryp), a command-line tool for file encryption |

## Install

```sh
brew install shi-on/terrabillion/ryp
```

It installs the prebuilt binary from the GitHub Release for macOS or Linux, on ARM or x86-64.
Update it with `brew upgrade ryp`, remove it with `brew uninstall ryp`.

## Update the formula for a new release

```sh
brew ruby -- scripts/update.rb X.Y.Z
brew style Formula/ryp.rb
```

The script takes the checksums from the `checksums.txt` of the release. Raise `VERSION`, commit and
push. Then check the published formula:

```sh
brew update
brew audit --strict --online shi-on/terrabillion/ryp
brew upgrade ryp || brew install shi-on/terrabillion/ryp
brew test shi-on/terrabillion/ryp
```
