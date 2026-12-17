class Dropstone < Formula
  desc "Dropstone CLI — agentic coding for your terminal"
  homepage "https://dropstone.io"
  version "1.0.72"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://download.dropstone.io/v1.0.72/dropstone-darwin-arm64.zip"
      sha256 "79050ab77e136670f9e1bb548df50e15673716a7bd322b94bb7859d16524b84a"
    end
    on_intel do
      url "https://download.dropstone.io/v1.0.72/dropstone-darwin-x64.zip"
      sha256 "f1e9d073b4f2362b3ca74a015290ef61fba7e337e53fd5523216e279f859b035"
    end
  end

  on_linux do
    on_arm do
      url "https://download.dropstone.io/v1.0.72/dropstone-linux-arm64.tar.gz"
      sha256 "e700410d49213ca00fad90e54a8bd57d53b654fa30cd608eff38c3dc0cea5c70"
    end
    on_intel do
      url "https://download.dropstone.io/v1.0.72/dropstone-linux-x64.tar.gz"
      sha256 "ea19980bfadce606cb8b63df5c8cf54dfe26203f6d4fe6c483f1763f0feacb2d"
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
