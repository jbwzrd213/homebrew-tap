cask "gen1recomp" do
  version "0.4.35"
  sha256 "18e6635497e2a4ad724d906bfc897e6bfaa37e7aca16f8f9b3add2cdf688344e"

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