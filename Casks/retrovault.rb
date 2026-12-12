cask "retrovault" do
  version "2026.11.9"
  sha256 "5bf62d5d8b61cebf2d809ec18ba2c19e5cbe1309218bddb71637f4655c878ba5"

  url "https://github.com/kennethreitz/RetroVault/releases/download/v#{version}/RetroVault-#{version}-arm64.dmg"
  name "RetroVault"
  desc "Native client for RomM"
  homepage "https://github.com/kennethreitz/RetroVault"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "RetroVault.app"

  zap trash: [
    "~/Library/Containers/org.kennethreitz.RetroVault",
    "~/Library/Saved Application State/org.kennethreitz.RetroVault.savedState",
  ]
end
