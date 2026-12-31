cask "triib" do
  arch arm: "arm64", intel: "x86_64"

  version "1.8.0"
  sha256 arm:   "44820e14833ddac471095d9077869d8a54260910612668b5f44376bcdbe94f82",
         intel: "b1faa8ad0a66997d76738b4c91e4fa6ffa5ca1cd0619ff1b54bead177521b442"

  url "https://github.com/scrambletools/triib/releases/download/v#{version}/triib-#{version}-#{arch}.pkg"
  name "triib"
  desc "Discover, connect and set up AVB and Milan devices"
  homepage "https://triib.run/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  pkg "triib-#{version}-#{arch}.pkg"

  uninstall launchctl: "run.triib.bpf",
            pkgutil:   "run.triib",
            delete:    "/usr/local/bin/triib-cli"

  zap trash: [
    "~/Library/Application Support/triib",
    "~/Library/Caches/triib",
    "~/Library/Saved Application State/run.triib.savedState",
  ]

  caveats <<~EOS
    triib reaches raw Ethernet (/dev/bpf*) through the access_bpf group,
    which the installer adds you to; it takes effect at your next login.
  EOS
end
