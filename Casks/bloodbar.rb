# Written by tools/ci/tap.sh in edlsh/bloodbar for each release. Changes here are overwritten.
cask "bloodbar" do
  arch arm: "arm64", intel: "x86_64"

  version "0.11.0"
  sha256 arm:   "4c845ed0e0d5632671a67e66b6891948cd3912aebb99e27fe3a19dcddc2c98e8",
         intel: "4323924875cea89ada4906dc1f05d9dd8fdeaeb31c1bfde5d25e950c687d2f23"

  url "https://github.com/edlsh/bloodbar/releases/download/v#{version}/BloodBar-#{version}-macos-#{arch}.zip"
  name "BloodBar"
  desc "AI quotas in the menu bar"
  homepage "https://github.com/edlsh/bloodbar"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  # depends_on knows only major versions of macOS.
  preflight do
    raise "BloodBar needs macOS 14.4 or later." if MacOS.full_version < "14.4"
  end

  app "BloodBar.app"
  binary "#{appdir}/BloodBar.app/Contents/MacOS/BloodBar", target: "bloodbar"

  uninstall quit:   "sh.edl.bloodbar",
            signal: ["TERM", "sh.edl.bloodbar"]

  zap trash: "~/.config/bloodbar"
end
