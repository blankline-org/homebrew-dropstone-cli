class Dropstone < Formula
  desc "Dropstone CLI — agentic coding for your terminal"
  homepage "https://dropstone.io"
  version "1.0.74"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://download.dropstone.io/v1.0.74/dropstone-darwin-arm64.zip"
      sha256 "9452e1e56063fa5bc209e36d73b5a0bcc2720f7cd4d79e91aaff453bf15c9854"
    end
    on_intel do
      url "https://download.dropstone.io/v1.0.74/dropstone-darwin-x64.zip"
      sha256 "05ab7ce8892976e45eefa990755272179ead3b6d586c9288939dd1c4991b6f7c"
    end
  end

  on_linux do
    on_arm do
      url "https://download.dropstone.io/v1.0.74/dropstone-linux-arm64.tar.gz"
      sha256 "4a729b1de9785ea8e7b3448be92a1ebbbd7f235380ea01efb97b06631af0b5ef"
    end
    on_intel do
      url "https://download.dropstone.io/v1.0.74/dropstone-linux-x64.tar.gz"
      sha256 "1d3516d105474d40b88149b3678815ee66f879ca9af5de32b2136747fb232831"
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
