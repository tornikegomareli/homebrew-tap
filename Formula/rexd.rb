class Rexd < Formula
  desc "Plugin manager and process supervisor for Rex"
  homepage "https://github.com/tornikegomareli/rexd"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tornikegomareli/rexd/releases/download/v0.4.0/rexd_darwin_arm64.tar.gz"
      sha256 "e70fd2eebb64afe954c983d7e7469369d23bf35b565804f2335d94c1a7c3ec07"
    end
    on_intel do
      url "https://github.com/tornikegomareli/rexd/releases/download/v0.4.0/rexd_darwin_amd64.tar.gz"
      sha256 "a1e9683e2bfb464de37ec498254cd0ee6f1c29442bc753572ac9de9c887a4a0a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tornikegomareli/rexd/releases/download/v0.4.0/rexd_linux_arm64.tar.gz"
      sha256 "1ffdbe9a8ac6973d06fc788fb9eb463d40b443981f66eb3c6b7f7f20c8739bef"
    end
    on_intel do
      url "https://github.com/tornikegomareli/rexd/releases/download/v0.4.0/rexd_linux_amd64.tar.gz"
      sha256 "080e28bc7c05cc358bcf2c43e7e0d29e440b13646e22e599488f9a24c0ca442d"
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
