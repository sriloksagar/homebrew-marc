cask "marc" do
  version "2.0.0"
  sha256 "34f1990399b42bf2f9f4836568c7b0e256cda9b1ac859f43fad0d3316f104bc6"

  url "https://github.com/sriloksagar/MARC/releases/download/v#{version}/MARC.dmg"
  name "MARC"
  desc "Multi Audio Routing Control for Mac speakers, DDC/CI monitors, and Bluetooth"
  homepage "https://github.com/sriloksagar/MARC"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "MARC.app"
  binary "marc"

  zap trash: [
    "~/Library/Application Support/MARC",
    "~/Library/Preferences/com.srilok.marc.plist",
  ]

  caveats <<~EOS
    MARC is ad-hoc signed, so macOS Gatekeeper may quarantine it on first launch.
    Remove the quarantine attribute before opening:
      xattr -cr #{appdir}/MARC.app

    Or install directly without quarantine:
      brew install --cask --no-quarantine sriloksagar/marc/marc
  EOS
end
