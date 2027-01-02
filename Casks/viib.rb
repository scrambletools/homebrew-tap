cask "viib" do
  version "1.0"
  sha256 "efd392f3a454b01d27f72f5ec1beaddaf5363add5d065f64245140adb2464568"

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
