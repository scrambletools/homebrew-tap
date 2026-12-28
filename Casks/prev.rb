cask "prev" do
  arch arm: "arm64", intel: "x86_64"

  version "2.6.0"
  sha256 arm:   "de65c3b86df788486eb1e3b2c3cf1433ac2f69361f6b55d13ec4837061503e2b",
         intel: "3fe8cec91fbc4719c576c63f5c1b464dc8b97d83c0b40ff888ef11d9fdc9a340"

  url "https://github.com/scrambletoolsllc/prev/releases/download/v#{version}/prev-#{version}-#{arch}.dmg"
  name "prev"
  desc "View, mark up and sign PDFs and images"
  homepage "https://prev.run/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "prev.app"

  zap trash: [
    "~/Library/Application Support/prev",
    "~/Library/Caches/prev",
    "~/Library/Saved Application State/run.prev.savedState",
  ]
end
