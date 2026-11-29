class Dropstone < Formula
  desc "Dropstone CLI — agentic coding for your terminal"
  homepage "https://dropstone.io"
  version "1.0.68"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://download.dropstone.io/v1.0.68/dropstone-darwin-arm64.zip"
      sha256 "e86de4035598809a43e78fc985876357ab92e8127a696ac1111e56ad0e7a7b37"
    end
    on_intel do
      url "https://download.dropstone.io/v1.0.68/dropstone-darwin-x64.zip"
      sha256 "447b6becf8d19e3f72558b580500038a75f6d6db771479b11f12e3ef4d6ee9b5"
    end
  end

  on_linux do
    on_arm do
      url "https://download.dropstone.io/v1.0.68/dropstone-linux-arm64.tar.gz"
      sha256 "50838a4e4ede3df536bb4d9a6050255fc1210a5548e7d8d75ffdf204c07b2fd8"
    end
    on_intel do
      url "https://download.dropstone.io/v1.0.68/dropstone-linux-x64.tar.gz"
      sha256 "9d7b9cf74299cca0956e71702c95480ed0bff40052071e6d4079bf0612265696"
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
