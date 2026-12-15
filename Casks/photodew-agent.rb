cask "photodew-agent" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.5"
  sha256 arm:   "16d6be0c63c8e9bef2aec67361121cab70bd3136b540afa0b75d2bd4006640c0",
         intel: "f62750fde783a29a080607342c49b9e14947b13db62fdeb2e81b92c6f3f1f084"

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
