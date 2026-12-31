cask "gen1recomp" do
  version "0.4.31"
  sha256 "51c8ebdd4978c639ee0975aad8309017b7153c5abd0d25d1a70331f62611d673"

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