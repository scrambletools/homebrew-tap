cask "viib" do
  version "1.0.0"
  sha256 :no_check

  url "https://viib.run/kit/viib-app-macos.zip"
  name "viib"
  desc "Make personal apps in seconds and run them everywhere"
  homepage "https://viib.run/"

  livecheck do
    skip "trial"
  end

  depends_on macos: :sonoma

  app "viib.app"

  zap trash: [
    "~/Library/Application Scripts/run.viib",
    "~/Library/Containers/run.viib",
  ]
end
