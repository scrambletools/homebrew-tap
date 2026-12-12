cask "plaa" do
  arch arm: "arm64", intel: "x86_64"

  version "0.8.0"
  sha256 arm:   "edf095e74f74ccd8ebe5975bcceabbdeedb04c9127b958816c3b467354dd44f2",
         intel: "8b35ac5e2bdd7daa9e6bb3dd8031d1c930d1a016c4e076a3929296fcf0029aff"

  url "https://github.com/scrambletools/plaa/releases/download/v#{version}/plaa-#{version}-#{arch}.pkg"
  name "plaa"
  desc "Media player for video and audio files and streams"
  homepage "https://plaa.run/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  pkg "plaa-#{version}-#{arch}.pkg"

  uninstall launchctl: "run.plaa.bpf",
            pkgutil:   "run.plaa"

  zap trash: [
    "~/Library/Application Support/plaa",
    "~/Library/Caches/plaa",
    "~/Library/Saved Application State/run.plaa.savedState",
  ]
end
