# Homebrew cask for Relay. Lives in the tap repo (austinejose1516/homebrew-tap)
# as Casks/relay.rb. scripts/release.sh prints this file with the new
# version and sha256 filled in.
cask "relay" do
  version "0.14.5"
  sha256 "8656b090a91af2c570b1c54ba3ce924dafb61b45bda22aae22e3f2c01021b87a"

  url "https://github.com/austinejose1516/relay-releases/releases/download/v#{version}/Relay-#{version}.dmg"
  name "Relay"
  desc "Run coding agents side by side, each in its own git worktree"
  homepage "https://github.com/austinejose1516/relay-releases"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Relay.app"
  binary "#{appdir}/Relay.app/Contents/MacOS/relay"

  zap trash: [
    "~/Library/Application Support/relay",
    "~/.config/relay",
  ]
end
