# Updated by Keylo's release workflow (tulde23/keylo, .github/workflows/release.yml) on every release.
cask "keylo" do
  version "2.5.138"
  sha256 "2ca4f642517321fc04f9bc8c5a721b0a374da5b2bdab476fb315ce5f8bfb73b1"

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
