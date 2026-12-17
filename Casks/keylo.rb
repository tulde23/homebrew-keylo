# Updated by Keylo's release workflow (tulde23/keylo, .github/workflows/release.yml) on every release.
cask "keylo" do
  version "2.5.139"
  sha256 "a17209b060e8a423358c2b007fce0159c77af73ae42d4996c14a80f11c5d61bd"

  url "https://github.com/tulde23/keylo/releases/download/v#{version}/keylo-#{version}-macos-arm64.zip"
  name "Keylo"
  desc "Secrets manager that lets AI agents use credentials without seeing them"
  homepage "https://keylo.dev"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Keylo.app"
  binary "#{appdir}/Keylo.app/Contents/MacOS/keylo"

  # Secrets themselves are in the login keychain (service "Keylo") and aren't removed.
  zap trash: [
    "~/Library/Application Support/Keylo",
    "~/Library/Caches/io.github.tulde23.keylo",
    "~/Library/Preferences/io.github.tulde23.keylo.plist",
    "~/Library/Saved Application State/io.github.tulde23.keylo.savedState",
    "~/Library/WebKit/io.github.tulde23.keylo",
  ]
end
