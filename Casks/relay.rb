# Homebrew cask for Relay. Lives in the tap repo (austinejose1516/homebrew-tap)
# as Casks/relay.rb. scripts/release.sh prints this file with the new
# version and sha256 filled in.
cask "relay" do
  version "0.14.15"
  sha256 "3e50de0ce8d2a77b9eba296ad169e825e33c2233ec4d4a3e0b66fe596f664802"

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
