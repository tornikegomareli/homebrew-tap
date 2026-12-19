class Rexd < Formula
  desc "Plugin manager and process supervisor for Rex"
  homepage "https://github.com/tornikegomareli/rexd"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tornikegomareli/rexd/releases/download/v0.6.0/rexd_darwin_arm64.tar.gz"
      sha256 "ff0e03cf74a601d4969b8002ec2ca666e1b7aa16e7114a1e61afc586c14e7bf2"
    end
    on_intel do
      url "https://github.com/tornikegomareli/rexd/releases/download/v0.6.0/rexd_darwin_amd64.tar.gz"
      sha256 "efb76d5a97a9d9f82cabbfc39eb53dfdb43dfdd0395dd8ff531d270f6701f5d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tornikegomareli/rexd/releases/download/v0.6.0/rexd_linux_arm64.tar.gz"
      sha256 "4d6e082d02972d5138f913718e68b9465c40680c1fed823cabd39d6aea60c56e"
    end
    on_intel do
      url "https://github.com/tornikegomareli/rexd/releases/download/v0.6.0/rexd_linux_amd64.tar.gz"
      sha256 "1d9c70361445ded9cb4519b13270828204c6ab8ba8a35d360cab0958bb17119c"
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
