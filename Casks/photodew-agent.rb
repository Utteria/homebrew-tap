cask "photodew-agent" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.0"
  sha256 arm:   "f2533d4097c5463906a7dfd31280f4db284c2d3dedc3b9a3912fcf3d2613e60b",
         intel: "dc83d9cfe0ea0fe5c74231f04450d964acb0d3f447c105b00015d86ae06ecc62"

  url "https://github.com/Utteria/photodew-agent/releases/download/v#{version}/PhotoDew-Agent-macos-#{arch}.dmg"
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
