cask "prev" do
  arch arm: "arm64", intel: "x86_64"

  version "2.5.0"
  sha256 arm:   "24108e24855c553732f22b1592c8d9676159a2bda32be2dec9f604ac34fc3a8a",
         intel: "b0d8da2fac4788645c749844028374e4eb4de1a856540ccf847fe903fdf5c03f"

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
