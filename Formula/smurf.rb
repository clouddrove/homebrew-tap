class Smurf < Formula
  desc "CloudNative CI/CD Management Tool"
  homepage "https://github.com/clouddrove/smurf"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/clouddrove/smurf/releases/download/v1.5.0/smurf-v1.5.0-darwin-arm64.tar.gz"
      sha256 "a3e6af5864c7432a2812edc2df9ec58a3086cbf61528f2d94ea1c254cc0bb612"
    end

    on_intel do
      url "https://github.com/clouddrove/smurf/releases/download/v1.5.0/smurf-v1.5.0-darwin-amd64.tar.gz"
      sha256 "d6aee535b670e5b982164ce815c114f7922a806869aff52522d6e6eb46cb901e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/clouddrove/smurf/releases/download/v1.5.0/smurf-v1.5.0-linux-amd64.tar.gz"
      sha256 "51055c568526f54e6cf62af2666a420780bd842e9c29d98e7f463d35d733e32d"
    end

    on_arm do
      url "https://github.com/clouddrove/smurf/releases/download/v1.5.0/smurf-v1.5.0-linux-arm64.tar.gz"
      sha256 "5308e364b3de5cbb4033c675c6f50a4026e8b922b43d33d7b9070a38cf392aba"
    end
  end

  def install
    bin.install "smurf"
  end

  test do
    system "#{bin}/smurf", "--version"
  end
end
