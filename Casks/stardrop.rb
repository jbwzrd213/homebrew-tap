cask "stardrop" do
  arch arm: "arm64", 
       intel: "x64"

  version "1.11.0"
  sha256 arm:   "4f4a49804a6fd03debb36ef4476cf53150737a02edd2f5b2dbb82e708fce5d7b",
         intel: "5218892756acec0c871d70398dff1200aa2c2ff0ca3031baf8795f16e503b061"

  url "https://github.com/Floogen/Stardrop/releases/download/v#{version}/Stardrop-osx-#{arch}.zip"
  name "Stardrop"
  desc "Mod manager for Stardew Valley"
  homepage "https://github.com/Floogen/Stardrop"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Stardrop.app"

  zap trash: [
    "~/.config/Stardrop",
    "~/Library/Saved Application State/stardrop.savedState",
  ]
end
