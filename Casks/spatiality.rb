cask "spatiality" do
  version "1.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/sushanshakya77/spatiality/releases/download/v#{version}/Spatiality.dmg"
  name "spatiality."
  desc "Spatial audio with head tracking for music and video apps"
  homepage "https://github.com/sushanshakya77/spatiality"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Spatiality.app"

  # The app is signed but not notarized, so macOS would refuse to open it without a detour.
  postflight_steps do
    if_path_exists "{{appdir}}/Spatiality.app" do
      run "/usr/bin/xattr",
          args: ["-dr", "com.apple.quarantine", "{{appdir}}/Spatiality.app"]
    end
  end

  uninstall quit: "np.com.sushanshakya.spatiality"

  zap trash: "~/Library/Preferences/np.com.sushanshakya.spatiality.plist"
end
