cask "photodew-agent" do
  arch arm: "arm64", intel: "amd64"

  version "0.3.2"
  sha256 arm:   "087eb579db758c7d697d6f78e1a0de34cccc48334f8ae5b0aa5e7f2f24a71e98",
         intel: "6dcf4093157df6b3895c0b454c7661e1e1d0ca060cb6a9a4fc23357274c301f6"

  url "https://github.com/Utteria/photodew-agent/releases/download/v#{version}/PhotoDew-Agent-macos-#{arch}.dmg"
  name "PhotoDew Agent"
  desc "Open-source local companion app bridging system and custom fonts to photodew.com"
  homepage "https://photodew.com/agent"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "PhotoDew Agent.app"

  zap trash: [
    "~/Library/Application Support/photodew-agent",
  ]
end
