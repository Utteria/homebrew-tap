cask "photodew-agent" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.1"
  sha256 arm:   "109fbd84bf90f6b496360dc1d75209ef16c3e60543a648ef39650a857e6b7f49",
         intel: "d6e6cdaa373c48fe6ccf26a9a7b263e8a4b7d0c84c5e97b77950074a8f6cfe2c"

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
