cask "photodew-agent" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.7"
  sha256 arm:   "96bcbd62989f09f18e02ab36b49f3769d8f28aea7200835fff3e2bd581830a8f",
         intel: "62efc29c164e274a3ceb5506ef96629e5f4f23704ba6ef67384b783fa49cecad"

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
