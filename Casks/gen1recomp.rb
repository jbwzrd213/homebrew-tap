cask "gen1recomp" do
  version "0.4.18"
  sha256 "e0f46fda0d56a4caa66c8bb43561573a2716973245f19f7e237bff07485b13fd"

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