# Homebrew tap for Pointsman

[Pointsman](https://github.com/Ohadbasan/pointsman) is a macOS link router and browser picker.

```bash
brew install --cask ohadbasan/pointsman/pointsman
```

Then finish setup as the install message says: make Pointsman the default browser, grant access to browser profiles,
and optionally load the Chrome extension from `/Applications/Pointsman.app/Contents/Resources/ChromeExtension`.

The app is ad-hoc signed, not notarized; the cask removes the download quarantine so it opens normally.

## Releasing a new version

In the Pointsman repo: bump `CFBundleShortVersionString`, run `scripts/release.sh`, then
`gh release create v<version> build/Pointsman-<version>.zip`. Here: update `version` and `sha256` in
`Casks/pointsman.rb` and push.
