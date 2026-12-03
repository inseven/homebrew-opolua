cask "OpoLua Qt" do
  arch arm: "arm64", intel: "x86_64"

  version "2.12.0"
  sha256 arm:   "ce0854d94f459ea46a7926672a2b70fd55133afc07c0e700a00cb2166b7f8e95",
         intel: "ce0854d94f459ea46a7926672a2b70fd55133afc07c0e700a00cb2166b7f8e95"

  url "https://github.com/inseven/opolua/releases/download/2.12.0/OpoLua-Qt-macOS-2.12.0-261201041815415495.zip"
  name "OpoLua Qt"
  desc "Runtime and Viewer for EPOC Programs and Files"
  homepage "https://opolua.org"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates false
  depends_on macos: ">= :ventura"

  app "OpoLua Qt.app"
  binary "#{appdir}/OpoLua Qt.app/Contents/MacOS/OpoLua"

  zap trash: [
  #   "~/Library/Application Support/MyApp",
  #   "~/Library/Preferences/com.example.myapp.plist",
  ]
end
