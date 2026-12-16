cask "photodew-agent" do
  arch arm: "arm64", intel: "amd64"

  version "0.6.2"
  sha256 arm:   "aece98d05475b77e74d67f7c7cc5cf7fc73190061907625a63a47e9013b6759f",
         intel: "64ae962706e6ec60a887923a21c6d98078b4fbf79c0ccb09514d41d492e9e152"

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
