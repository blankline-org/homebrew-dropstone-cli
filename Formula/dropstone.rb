class Dropstone < Formula
  desc "Dropstone CLI — agentic coding for your terminal"
  homepage "https://dropstone.io"
  version "1.0.70"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://download.dropstone.io/v1.0.70/dropstone-darwin-arm64.zip"
      sha256 "bb2f7ea7df8c419f3179d438cd76ee936d8a5acbffe9c7b1b2ffdb6341604567"
    end
    on_intel do
      url "https://download.dropstone.io/v1.0.70/dropstone-darwin-x64.zip"
      sha256 "e2061cb8b3a53af13fe2c95c630a49e7f94bad432a98686d45e47ae5f992e5fe"
    end
  end

  on_linux do
    on_arm do
      url "https://download.dropstone.io/v1.0.70/dropstone-linux-arm64.tar.gz"
      sha256 "8a9a717b0caecb21954aaff1091160ddeca78f87b89ffb214afbc1c1fc47ffe4"
    end
    on_intel do
      url "https://download.dropstone.io/v1.0.70/dropstone-linux-x64.tar.gz"
      sha256 "a0736f7254d477ef05ede9156899782aa929897b7b73a1fe110d34491e095bef"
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
