# Homebrew cask for Zonely. Lives in the tap repo (austinejose1516/homebrew-tap) as Casks/zonely.rb.
# Update `version` and `sha256` (from the .dmg.sha256 file) on each release.
cask "zonely" do
  version "0.1.1"
  sha256 "5bc0b0c9ab8a56dbc4337eb60b82db1af0fa7738b69207333011a098345e7084"

  url "https://github.com/austinejose1516/zonely/releases/download/v#{version}/Zonely-#{version}.dmg"
  name "Zonely"
  desc "World clock in the menu bar with a time slider"
  homepage "https://github.com/austinejose1516/zonely"

  depends_on macos: :tahoe

  app "Zonely.app"

  zap trash: "~/Library/Preferences/com.austinejose.zonely.plist"
end
