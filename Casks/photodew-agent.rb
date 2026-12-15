cask "photodew-agent" do
  arch arm: "arm64", intel: "8e16374e2d36a701d1ef189d0f97d617bef937f0d13c9b31f88aa9faec60d633"

  version "0.3.0"
  sha256 arm:   "dbe4a75a0301ea245d40603a5df8d921adb02bea3ebacb51845be0f9760a3071",
         intel: "8e16374e2d36a701d1ef189d0f97d617bef937f0d13c9b31f88aa9faec60d633"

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
