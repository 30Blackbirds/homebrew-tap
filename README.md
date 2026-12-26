# 30blackbirds Homebrew tap

Install [open mdHaus](https://github.com/30Blackbirds/mdhaus):

```bash
brew install --cask 30blackbirds/tap/open-mdhaus
```

Use the full name. Homebrew refuses the short name from a tap it does not trust yet.

Upgrade:

```bash
brew upgrade --cask open-mdhaus
```

## Maintainer notes

After each app release, run this from a checkout of the
[mdhaus repository](https://github.com/30Blackbirds/mdhaus), then commit and push the tap:

```bash
./scripts/update-cask-sha.sh vX.Y.Z path/to/homebrew-tap/Casks/open-mdhaus.rb
```
