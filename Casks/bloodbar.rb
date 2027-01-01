# Written by tools/ci/tap.sh in edlsh/bloodbar for each release. Changes here are overwritten.
cask "bloodbar" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.1"
  sha256 arm:   "880b98ccd242c5b36d29dc6f9580ba140cfe446501cc1b65a5cd2396953ee727",
         intel: "9bb81da555c5b616fd811a1f0e9b2734660ab1bf9614d6f5a9e25a3ec3a21378"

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

  app "BloodBar.app"
  binary "#{appdir}/BloodBar.app/Contents/MacOS/BloodBar", target: "bloodbar"

  uninstall quit:   "sh.edl.bloodbar",
            signal: ["TERM", "sh.edl.bloodbar"]

  zap trash: "~/.config/bloodbar"
end
