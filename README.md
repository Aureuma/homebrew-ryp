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

[`update-formula.yml`](.github/workflows/update-formula.yml) looks for the latest release of
[Aureuma/ryp](https://github.com/Aureuma/ryp), and points the formula to it. If nothing is new, it changes
nothing. Start it after a release:

```sh
gh workflow run update-formula -R Aureuma/homebrew-ryp
```

It also runs by a schedule. In return for this delay, there is no secret to create or to renew: the token that
GitHub gives to a workflow can write to the repository of that workflow.

- The schedule is set to every hour, but GitHub often starts it only every 5 to 8 hours.
- GitHub turns the schedule off after 60 days without activity in this repository. To turn it on again:
  `gh workflow enable update-formula -R Aureuma/homebrew-ryp`.
- The formula always follows the release that GitHub marks as latest. To go back to an older version, mark
  that one: `gh release edit vX.Y.Z --latest -R Aureuma/ryp`. Otherwise the next run undoes the change.

If the workflow fails, update by hand:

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
`brew audit`, an installation and `brew test`. `update-formula` runs it after each update. It has read access
only.

## License

[MIT](LICENSE)
