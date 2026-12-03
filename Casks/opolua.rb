cask "opolua" do
  arch arm: "arm64", intel: "x86_64"

  version "2.12.1"
  sha256 arm:   "0170b62653ba1f4af0a715cc211639e595f05ddc1938191f323ccedd54781c1d",
         intel: "0170b62653ba1f4af0a715cc211639e595f05ddc1938191f323ccedd54781c1d"

  url "https://github.com/inseven/opolua/releases/download/2.12.1/OpoLua-Qt-macOS-2.12.1-261203035510440488.zip"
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
