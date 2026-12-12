cask "gen1recomp" do
  version "0.4.10"
  sha256 "619386ad7e768cccee2d80211e552dcc1307a5571d0499c494fa4fd93e23779d"

  url "https://github.com/bryanthaboi/gen1recomp/releases/download/v#{version}/gen1recomp-#{version}-macos.zip"
  name "Gen1Recomp"
  name "G1R Deluxe"
  desc "Native Lua/LÖVE recreation of the Gen 1 Pokémon games"
  homepage "https://github.com/bryanthaboi/gen1recomp"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "gen1recomp.app"

  zap trash: [
    "~/Library/Application Support/pokemon-love2d",
    "~/Library/Saved Application State/com.github.bryanthaboi.gen1recomp.savedState",
  ]

  caveats <<~EOS
    #{token} requires your own legally obtained ROM (.gb/.gbc/.gba).
    It will ask for one on first launch.
  EOS
end