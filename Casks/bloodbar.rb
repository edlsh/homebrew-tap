# Written by tools/ci/tap.sh in edlsh/bloodbar for each release. Changes here are overwritten.
cask "bloodbar" do
  arch arm: "arm64", intel: "x86_64"

  version "0.11.1"
  sha256 arm:   "47bb7319d8ed8cbb1ea83824fa29bc372b28483530209537840ff505fb9fc61b",
         intel: "e5bd9ec84e19eb370a2be0c02ff3e9ab704761e980c355d3c3332b871c33c477"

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
