cask "opolua" do
  arch arm: "arm64", intel: "x86_64"

  version "2.12.3"
  sha256 arm:   "55ffcb40202bff270cd9405ee72d8db6a127bf4cb2928432bb6223938ac0bf7d",
         intel: "55ffcb40202bff270cd9405ee72d8db6a127bf4cb2928432bb6223938ac0bf7d"

  url "https://github.com/inseven/opolua/releases/download/2.12.3/OpoLua-Qt-macOS-2.12.3-261205034504416449.zip"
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
