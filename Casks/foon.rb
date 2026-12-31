cask "foon" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.0"
  sha256 arm:   "e934acb93b41337e9c073e96d39cd9e55c0059d0f3b6509e2359df2076cc5045",
         intel: "2f13c61e4a0d755126e9bf12ff4f8472240e7a43850647a98092b6f546fbf85b"

  url "https://github.com/scrambletools/foon/releases/download/v#{version}/foon-#{version}-#{arch}.dmg"
  name "foon"
  desc "Video chat over WebRTC and AVB networks"
  homepage "https://foon.run/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "foon.app"

  uninstall launchctl: "run.foon"

  zap trash: [
    "~/Library/Application Support/foon",
    "~/Library/Caches/foon",
    "~/Library/Saved Application State/run.foon.savedState",
  ]
end
