# homebrew-ryp

The [Homebrew](https://brew.sh) tap for ryp, a command-line tool that encrypts files with passwords,
key pairs and key thresholds.

| Formula | What it installs |
|---|---|
| `ryp` | the prebuilt binary from the [ryp](https://github.com/Aureuma/ryp) release |

## Installation

```sh
brew install aureuma/ryp/ryp
```

Update or remove it:

```sh
brew upgrade ryp
brew uninstall ryp
```

How to use it: [ryp's README](https://github.com/Aureuma/ryp#usage).

## Supported platforms

- macOS: Apple silicon (`arm64`), Intel (`amd64`)
- Linux: `arm64`, `amd64`

## Update the formula for a new release

1. Publish the release in [Aureuma/ryp](https://github.com/Aureuma/ryp/releases).
2. In a clone of this repository, point the formula to it:

   ```sh
   brew ruby -- scripts/update.rb X.Y.Z
   brew style Formula/ryp.rb
   ```

   The script takes the checksums from
   `https://github.com/Aureuma/ryp/releases/download/vX.Y.Z/checksums.txt`.
3. Raise [`VERSION`](VERSION), the version of this tap, then commit and push.
4. Check the published formula:

   ```sh
   brew update
   brew audit --strict --online aureuma/ryp/ryp
   brew upgrade ryp || brew install aureuma/ryp/ryp
   brew test aureuma/ryp/ryp
   ```

## License

[MIT](LICENSE)
