# cavanaug/msmps-homebrew-pilotty

Homebrew tap for installing `pilotty` from release binaries.

## Install

```bash
brew tap cavanaug/msmps-homebrew-pilotty
brew install pilotty
```

## Verify

```bash
pilotty --version
```

## Install Pilotty Skills

```bash
npx skills add msmps/pilotty
```

If Node.js/npm is missing, install Node.js/npm first, then run the command above.

## Maintainer: Release Update Workflow

For each new `msmps/pilotty` release:

1. Publish release assets for target platforms.
2. Capture SHA256 values for each asset.
3. Update `Formula/pilotty.rb` (`version`, `url`, `sha256`).
4. Run validation:

```bash
brew audit --strict --online pilotty --tap=cavanaug/msmps-homebrew-pilotty
brew install cavanaug/msmps-homebrew-pilotty/pilotty
brew test pilotty
```

5. Commit, push, and open PR.

## Rollback

If a bad formula update is merged:

1. Revert the faulty commit.
2. Merge the revert.
3. Publish corrected formula update.
4. Notify users to run `brew update` and retry install.
