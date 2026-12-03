class OpoLua < Formula

  desc "Runtime and Viewer for EPOC Programs and Files"
  homepage "https://opolua.org"
  url "https://github.com/inseven/incontext/releases/download/3.14.28/incontext-3.14.28-261201042300254829.zip"
  sha256 "168e6558955c5cb7d24da547a83264ff6d8ccc4751b52a2103c3d5f94698e46c"

  def install
    bin.install Dir["./*"]
  end

end
