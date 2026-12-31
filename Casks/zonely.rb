# Homebrew cask for Zonely. Lives in the tap repo (austinejose1516/homebrew-tap) as Casks/zonely.rb.
# Update `version` and `sha256` (from the .dmg.sha256 file) on each release.
cask "zonely" do
  version "0.2.0"
  sha256 "e28eb4d95d64d21c6ee5bf412970f891bd09243bc9cc1e933d8ba68b6a06a895"

  url "https://github.com/austinejose1516/zonely/releases/download/v#{version}/Zonely-#{version}.dmg"
  name "Zonely"
  desc "World clock in the menu bar with a time slider"
  homepage "https://github.com/austinejose1516/zonely"

  depends_on macos: :tahoe

  app "Zonely.app"

  zap trash: "~/Library/Preferences/com.austinejose.zonely.plist"
end
