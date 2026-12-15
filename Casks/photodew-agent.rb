cask "photodew-agent" do
  arch arm: "arm64", intel: "amd64"

  version "0.3.1"
  sha256 arm:   "42639864c6c8a75a3195fd241fe9d7b8ffa9a9262bf2153e0be0c27c3bb82fcf",
         intel: "8cfadbaa7afc882944ff082a7defe724ea6e79e4fb27810192942d8450b93eda"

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
