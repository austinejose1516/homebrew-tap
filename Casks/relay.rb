# Homebrew cask for Relay. Lives in the tap repo (austinejose1516/homebrew-tap)
# as Casks/relay.rb. scripts/release.sh prints this file with the new
# version and sha256 filled in.
cask "relay" do
  version "0.14.10"
  sha256 "186e7e6a7c7fe8761571950d4bfcaa998554788a94fc83ed167bbd4933f9deda"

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
