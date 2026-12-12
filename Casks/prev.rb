cask "prev" do
  arch arm: "arm64", intel: "x86_64"

  version "2.4.3"
  sha256 arm:   "27e4c80e6758cdf23b8bbb362fb8888baba84d2bd9750fbf2b2c65a60fb51daa",
         intel: "1a1465df86c0c773dbfc10a5960b11179ca1cfdef0909ea6717d6fd47764f922"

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
