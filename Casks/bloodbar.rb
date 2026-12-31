# Written by tools/ci/tap.sh in edlsh/bloodbar for each release. Changes here are overwritten.
cask "bloodbar" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.0"
  sha256 arm:   "3e50e975054909f33529940d6246984949acf8041716e5a535efff2d953e06e9",
         intel: "c80ec2dc002fc9f50bdf1dd8300b0bb7d076ef4f1949a9ff559c35ac50f09c75"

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
