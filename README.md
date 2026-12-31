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

## Updates

The release workflow of [Aureuma/ryp](https://github.com/Aureuma/ryp) points the formula to each new
release. If that ever fails, do it by hand:

1. In a clone of this repository, run:

   ```sh
   brew ruby -- scripts/update.rb X.Y.Z
   brew style Formula/ryp.rb
   ```

   The script takes the checksums from
   `https://github.com/Aureuma/ryp/releases/download/vX.Y.Z/checksums.txt`, and raises
   [`VERSION`](VERSION), the version of this tap.
2. Commit and push.
3. Check the published formula:

   ```sh
   brew update
   brew audit --strict --online aureuma/ryp/ryp
   brew upgrade ryp || brew install aureuma/ryp/ryp
   brew test aureuma/ryp/ryp
   ```

## Checks

[`ci.yml`](.github/workflows/ci.yml) checks every change: the versions, the checksums, `brew style`,
`brew audit`, an installation and `brew test`. It also runs after each automatic update. It has read access only.

## License

[MIT](LICENSE)
