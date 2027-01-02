cask "viib" do
  version "1.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://viib.run/kit/macos/#{version}/viib-app-macos.zip"
  name "viib"
  desc "Make personal apps in seconds and run them everywhere"
  homepage "https://viib.run/"

  livecheck do
    url "https://viib.run/kit/macos/releases.json"
    strategy :json do |json|
      json["latest"]
    end
  end

  depends_on macos: :sonoma

  app "viib.app"

  zap trash: [
    "~/Library/Application Scripts/run.viib",
    "~/Library/Containers/run.viib",
  ]
end
