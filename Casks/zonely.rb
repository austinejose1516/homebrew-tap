# Homebrew cask for Zonely. Lives in the tap repo (austinejose1516/homebrew-tap) as Casks/zonely.rb.
# Update `version` and `sha256` (from the .dmg.sha256 file) on each release.
cask "zonely" do
  version "0.4.1"
  sha256 "c2adc4063f173b01f92c7ba271941c7ab2c9ad911d354fc0830dc89b8edceebd"

  url "https://github.com/austinejose1516/zonely/releases/download/v#{version}/Zonely-#{version}.dmg"
  name "Zonely"
  desc "World clock in the menu bar with a time slider"
  homepage "https://github.com/austinejose1516/zonely"

  depends_on macos: :tahoe

  app "Zonely.app"

  zap trash: "~/Library/Preferences/com.austinejose.zonely.plist"
end
