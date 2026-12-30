cask "verelay" do
  version "1.4.1"
  sha256 "74324c55f2aa22872801c78573610a54bd610361d763560689f9b6f70455422e"

  tag = version.to_s == "1.3.0" ? "1.3.0" : "v#{version}"
  url "https://github.com/hoobnn/verelay/releases/download/#{tag}/Verelay-#{version}-macOS.dmg"
  name "Verelay"
  desc "Live transcription and translation for app audio and microphone"
  homepage "https://github.com/hoobnn/verelay"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Verelay.app"

  uninstall quit: "com.ikuyu.livetranslate-bridge"

  zap trash: [
    "~/Library/Caches/com.ikuyu.livetranslate-bridge",
    "~/Library/HTTPStorages/com.ikuyu.livetranslate-bridge",
    "~/Library/Preferences/com.ikuyu.livetranslate-bridge.plist",
  ]
end
