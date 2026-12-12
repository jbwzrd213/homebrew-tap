cask "duckstation" do
  version :latest
  sha256 :no_check

  url "https://github.com/stenzek/duckstation/releases/download/latest/duckstation-mac-release.zip",
      verified: "github.com/stenzek/duckstation/"
  name "DuckStation"
  desc "PlayStation 1 emulator"
  homepage "https://www.duckstation.org/"

  depends_on macos: ">= :ventura"

  app "DuckStation.app"

  zap trash: [
    "~/Library/Application Support/DuckStation",
    "~/Library/Saved Application State/com.github.stenzek.duckstation.savedState",
  ]
end
