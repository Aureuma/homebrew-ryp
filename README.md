# Homebrew tap for ryp

| Formula | What it installs |
|---|---|
| `ryp` | [ryp](https://github.com/Aureuma/ryp), a command-line tool for file encryption |

## Install

```sh
brew install aureuma/ryp/ryp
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
brew audit --strict --online aureuma/ryp/ryp
brew upgrade ryp || brew install aureuma/ryp/ryp
brew test aureuma/ryp/ryp
```
