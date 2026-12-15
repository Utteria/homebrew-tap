cask "photodew-agent" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.6"
  sha256 arm:   "1ef3014c0c26e487fececa546f5c59285ef2722d111cfe9520e6a610ca5538e8",
         intel: "52cd68039e075b8dfe876d89ab6bd8ca439106f92cbf1ded34cef948777f47b4"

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
