cask "photodew-agent" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.2"
  sha256 arm:   "b022ddf4a077ea1a5966e145372cbb659f0e7626cd9171dd61ec8e1471857371",
         intel: "da937248fececad609fc274f8c4e9f124b3c8f4fd9afe877225a78741810cb9d"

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
