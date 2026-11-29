class Dropstone < Formula
  desc "Dropstone CLI — agentic coding for your terminal"
  homepage "https://dropstone.io"
  version "1.0.69"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://download.dropstone.io/v1.0.69/dropstone-darwin-arm64.zip"
      sha256 "816f4b6ef1008217b407fb0f5fb05d8b605d644615a1b40719185998fa5640be"
    end
    on_intel do
      url "https://download.dropstone.io/v1.0.69/dropstone-darwin-x64.zip"
      sha256 "77a77549623c9dc5474095146107c9a370b8e8da13648b1f0ccaf19057ab988d"
    end
  end

  on_linux do
    on_arm do
      url "https://download.dropstone.io/v1.0.69/dropstone-linux-arm64.tar.gz"
      sha256 "85a3d9e5a085a59337a53d70557310b716dc6e9a61ee9a7dedc3a59feda8297c"
    end
    on_intel do
      url "https://download.dropstone.io/v1.0.69/dropstone-linux-x64.tar.gz"
      sha256 "1f9291ad3cc1b8beeba86243214808bfd342f60803b76af7088c80e93419276f"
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
