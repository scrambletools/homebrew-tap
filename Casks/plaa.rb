cask "plaa" do
  arch arm: "arm64", intel: "x86_64"

  version "0.7.1"
  sha256 arm:   "5c83f902e0b9ca153b7a6b0f743ab96a65f3af50f4f01d93bcd6eaabe96f7535",
         intel: "2adca31bb1d31d544a1d288de74eb179fb0ffb95931a539be111c3a8e9d0af12"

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
