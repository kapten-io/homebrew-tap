# Kapten Homebrew tap

Homebrew packages maintained by Kapten.

## Install the Kapten CLI

```bash
brew install --cask kapten-io/tap/kapten
```

## Update the cask

After a release of [`kapten-io/cli`](https://github.com/kapten-io/cli):

```bash
scripts/update-cask        # or scripts/update-cask X.Y.Z
```

It downloads the release's macOS and Linux archives, checks them against
`checksums.txt` and their build provenance (`gh attestation verify`), and
writes `Casks/kapten.rb`; open a pull request with it. The Cask workflow
fails every morning while the cask is behind the latest release.
