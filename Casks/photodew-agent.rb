cask "photodew-agent" do
  arch arm: "arm64", intel: "amd64"

  version "0.7.0"
  sha256 arm:   "f0b8398058d37d02bf14ccf2a7640b2ef508b12f947c7c7f3b77bcab3aa86117",
         intel: "a609287f38ff8f2502b3a9b55941f7b570ad3fef9326934c15bc3156b7881fa2"

  url "https://downloads.photodew.com/agent/releases/v#{version}/PhotoDew-Agent-macos-#{arch}.dmg"
  name "PhotoDew Agent"
  desc "Open-source local companion bridging fonts, ICC profiles, creative assets & direct-save workspaces to photodew.com"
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
