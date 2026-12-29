cask "verelay" do
  version "1.4.0"
  sha256 "10d920b07e575c6d2a56edfbefa8e9d758c0458f7bdca5f50cab4e2d27618680"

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
