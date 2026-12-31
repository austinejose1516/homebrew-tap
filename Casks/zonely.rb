# Homebrew cask for Zonely. Lives in the tap repo (austinejose1516/homebrew-tap) as Casks/zonely.rb.
# Update `version` and `sha256` (from the .dmg.sha256 file) on each release.
cask "zonely" do
  version "0.5.0"
  sha256 "bfeb8097415d6161b72682d38cd747595ddfa79d1280c72a5cf24d9fb043f4bb"

  url "https://github.com/austinejose1516/zonely/releases/download/v#{version}/Zonely-#{version}.dmg"
  name "Zonely"
  desc "World clock in the menu bar with a time slider"
  homepage "https://github.com/austinejose1516/zonely"

  depends_on macos: :tahoe

  app "Zonely.app"

  zap trash: "~/Library/Preferences/com.austinejose.zonely.plist"
end
