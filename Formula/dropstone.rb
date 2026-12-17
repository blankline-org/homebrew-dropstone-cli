class Dropstone < Formula
  desc "Dropstone CLI — agentic coding for your terminal"
  homepage "https://dropstone.io"
  version "1.0.73"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://download.dropstone.io/v1.0.73/dropstone-darwin-arm64.zip"
      sha256 "ac5ced3109dacf1e98e536846289fbbcf6c1352d3d52e3da4396c37a87879292"
    end
    on_intel do
      url "https://download.dropstone.io/v1.0.73/dropstone-darwin-x64.zip"
      sha256 "f0513ebbf7d522faad49fac2c9cbd0644e9f761e86ced71a0226b9faa2deed1a"
    end
  end

  on_linux do
    on_arm do
      url "https://download.dropstone.io/v1.0.73/dropstone-linux-arm64.tar.gz"
      sha256 "4d004a5e15ae74539e7f503b4a9c734caa96fb46bd54f231959322f766504da7"
    end
    on_intel do
      url "https://download.dropstone.io/v1.0.73/dropstone-linux-x64.tar.gz"
      sha256 "e58417ebd6ed28b6303c929945629729e1d705b8d2649c7757e2cc3e6b3a2e74"
    end
  end

  def install
    bin.install "dropstone"
    prefix.install "LICENSE"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dropstone --version")
  end
end
