cask "zohar" do
  version "0.3.0"
  sha256 "0b5014131a01cdcbfad88d1adc643a9d10c3ad6a08c3f0db933a5e0dc4927984"

  url "https://github.com/OpokXeno/project-zohar/releases/download/#{version}/zohar-#{version}-macos-arm64.tar.gz"
  name "Project Zohar"
  desc "Unofficial PC port of the Xenosaga trilogy"
  homepage "https://github.com/OpokXeno/project-zohar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "zohar-#{version}-macos-arm64/Zohar.app"

  # The release is a bare folder of programs and data, not an app. Wrap it
  # into Zohar.app with the helper script kept in this tap (scripts/zohar/).
  preflight_steps do
    run "/bin/bash",
        args: [
          "{{HOMEBREW_PREFIX}}/Library/Taps/jbwzrd213/homebrew-tap/scripts/zohar/make-app.sh",
          "--version", "{{version}}",
          "--icon", "{{HOMEBREW_PREFIX}}/Library/Taps/jbwzrd213/homebrew-tap/scripts/zohar/zohar.ico",
          "{{staged_path}}/zohar-{{version}}-macos-arm64"
        ],
        env:  { "TMPDIR" => "{{staged_path}}" }
  end

  zap trash: [
    "~/Library/Application Support/zohar",
    "~/Library/Saved Application State/io.github.Opokxeno.zohar.savedState",
  ]
end
