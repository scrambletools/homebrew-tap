cask "dreem" do
  version "0.5.0"
  sha256 "a60c429588ed49f8f694e763ff414106cb37b81ed3ce74cd37211c76c8b47cc9"

  url "https://github.com/scrambletools/dreem-releases/releases/download/v#{version}/dreem-#{version}-macos.dmg"
  name "dreem"
  desc "Interactive 3D robot simulator"
  homepage "https://dreem.run/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "dreem.app"

  zap trash: [
    "~/Library/Application Support/dreem",
    "~/Library/Caches/dreem",
    "~/Library/Saved Application State/tools.scramble.dreem.savedState",
  ]
end
