cask "plaa" do
  arch arm: "arm64", intel: "x86_64"

  version "0.7.0"
  sha256 arm:   "f438b4682185b28abe389153d2e9f65dd24987a997c38a8c502e94906c99ac03",
         intel: "dff73345dd9d7887fb2e240c96904c6010c3c9a4a20f5ef9b8af68fc61de2f4e"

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
