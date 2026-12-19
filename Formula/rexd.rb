class Rexd < Formula
  desc "Plugin manager and process supervisor for Rex"
  homepage "https://github.com/tornikegomareli/rexd"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tornikegomareli/rexd/releases/download/v0.5.0/rexd_darwin_arm64.tar.gz"
      sha256 "261cf4993ef5047ea4c8bdf3f2154f7a7782a0520a30c3935a3a850dd883e87a"
    end
    on_intel do
      url "https://github.com/tornikegomareli/rexd/releases/download/v0.5.0/rexd_darwin_amd64.tar.gz"
      sha256 "1f978397a5d24520926737a1d389981b7b844af93b3c49239f011f462c9515b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tornikegomareli/rexd/releases/download/v0.5.0/rexd_linux_arm64.tar.gz"
      sha256 "6bf9e9e84a06134ac6131434d6064b09ed1fecfe6d74d3486e43d3ace3c18c16"
    end
    on_intel do
      url "https://github.com/tornikegomareli/rexd/releases/download/v0.5.0/rexd_linux_amd64.tar.gz"
      sha256 "81dabc8947bd47c133c57b283df7641004a73f2fc1dd44fb2a029854a12ed3a0"
    end
  end

  def install
    bin.install "rexd"
  end

  def caveats
    <<~EOS
      Run `rexd setup` to connect rexd to Rex and start its daemon.
      Run it again after each upgrade, to restart the daemon with the new version.

      For the menu bar app: brew install --cask tornikegomareli/tap/rexd-app
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rexd version")
  end
end
