cask "spatiality" do
  version "1.0.1"
  sha256 "3e8b26b29906970a2a54bb363bcdb5a61d1a1ee651877298c9c9a26f06ef89f5"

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
