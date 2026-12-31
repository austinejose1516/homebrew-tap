# Homebrew cask for Zonely. Lives in the tap repo (austinejose1516/homebrew-tap) as Casks/zonely.rb.
# Update `version` and `sha256` (from the .dmg.sha256 file) on each release.
cask "zonely" do
  version "0.4.0"
  sha256 "424d85ddc54be7ae3e5819059a4e196d80bba4ee438d053f0f23caacb7e0d6a0"

  url "https://github.com/austinejose1516/zonely/releases/download/v#{version}/Zonely-#{version}.dmg"
  name "Zonely"
  desc "World clock in the menu bar with a time slider"
  homepage "https://github.com/austinejose1516/zonely"

  depends_on macos: :tahoe

  app "Zonely.app"

  zap trash: "~/Library/Preferences/com.austinejose.zonely.plist"
end
