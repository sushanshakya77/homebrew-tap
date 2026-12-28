cask "spatiality" do
  version "1.0.0"
  sha256 "2a7f0f3a02b1c3a12301faa123e7b1dcc3d4e05b40470f5db41ee63795ff5ee0"

  url "https://github.com/sushanshakya77/spatiality/releases/download/v#{version}/Spatiality.dmg"
  name "spatiality."
  desc "Spatial audio for Spotify and other apps that play in plain stereo"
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
