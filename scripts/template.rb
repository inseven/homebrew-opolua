cask "$TOKEN" do
  arch arm: "arm64", intel: "x86_64"

  version "$VERSION"
  sha256 arm:   "$SHA",
         intel: "$SHA"

  url "$URL"
  name "$NAME"
  desc "$DESCRIPTION"
  homepage "$HOMEPAGE"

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
