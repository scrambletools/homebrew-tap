cask "plaa" do
  arch arm: "arm64", intel: "x86_64"

  version "0.9.0"
  sha256 arm:   "5fe6875790adf83918d50e3aed58762b377e572b8edd7939f3da2ceb50c20d56",
         intel: "39dbcba68565fd552a6d6a6562e5c975f3b8bfefb3d45194ce234902ecadab72"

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
