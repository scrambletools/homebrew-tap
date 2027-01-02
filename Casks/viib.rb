cask "viib" do
  version "1.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/scrambletools/viib-releases/releases/download/v#{version}/viib-#{version}-macos.zip"
  name "viib"
  desc "Make personal apps in seconds and run them everywhere"
  homepage "https://viib.run/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "viib.app"

  zap trash: [
    "~/Library/Application Scripts/run.viib",
    "~/Library/Containers/run.viib",
  ]
end
