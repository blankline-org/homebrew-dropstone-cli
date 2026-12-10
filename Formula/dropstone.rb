class Dropstone < Formula
  desc "Dropstone CLI — agentic coding for your terminal"
  homepage "https://dropstone.io"
  version "1.0.71"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://download.dropstone.io/v1.0.71/dropstone-darwin-arm64.zip"
      sha256 "d88bed90f2c12d9dd9b164bea4cb4eb421189b83ae24cd52502e7b6ea048e19d"
    end
    on_intel do
      url "https://download.dropstone.io/v1.0.71/dropstone-darwin-x64.zip"
      sha256 "b48cec2079fce650ee0709a808c31f77944e497dd79f068fc88aebcc6f206de5"
    end
  end

  on_linux do
    on_arm do
      url "https://download.dropstone.io/v1.0.71/dropstone-linux-arm64.tar.gz"
      sha256 "478c2e9c4bd1ab2b596d35984c8c334c72fbf58074626d3d37879f8a1eb9d342"
    end
    on_intel do
      url "https://download.dropstone.io/v1.0.71/dropstone-linux-x64.tar.gz"
      sha256 "634778ca01f3f71a13096e31575b679e867784ae4c7b5892d4662316bc738395"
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
