cask "opolua" do
  arch arm: "arm64", intel: "x86_64"

  version "2.12.2"
  sha256 arm:   "64d7c7a7405042bc13641d1cae5673b001f2045700333d4da8686dae8b098aea",
         intel: "64d7c7a7405042bc13641d1cae5673b001f2045700333d4da8686dae8b098aea"

  url "https://github.com/inseven/opolua/releases/download/2.12.2/OpoLua-Qt-macOS-2.12.2-261204095605716052.zip"
  name "OpoLua Qt"
  desc "Runtime and Viewer for EPOC Programs and Files"
  homepage "https://opolua.org"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates false
  depends_on macos: :ventura

  app "OpoLua Qt.app"
  binary "#{appdir}/OpoLua Qt.app/Contents/MacOS/OpoLua"

  zap trash: [
  #   "~/Library/Application Support/MyApp",
  #   "~/Library/Preferences/com.example.myapp.plist",
  ]
end
