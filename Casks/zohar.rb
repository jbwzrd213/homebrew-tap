cask "zohar" do
  version "0.2.1"
  sha256 "551c16c062ff13a5f6df359373de8dfbdc3366bd61935f7f281ae68596896a4a"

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
