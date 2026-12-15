cask "photodew-agent" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.0"
  sha256 arm:   "c7bde70f14449009a8fb40333a895dfe7f706205d85adb0ae772fcb292d83cdb",
         intel: "2ccca5a424bd1797ea51bdce74ffca0f5b465eae24fad1c2ad3c8e50a95bd2b9"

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
