class Smurf < Formula
  desc "CloudNative CI/CD Management Tool"
  homepage "https://github.com/clouddrove/smurf"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/clouddrove/smurf/releases/download/v1.4.0/smurf-v1.4.0-darwin-arm64.tar.gz"
      sha256 "0475cada6add2d34b9246b0141e1e2e129f80b5ead1ed33543d7e8540da2227f"
    end

    on_intel do
      url "https://github.com/clouddrove/smurf/releases/download/v1.4.0/smurf-v1.4.0-darwin-amd64.tar.gz"
      sha256 "70d77a71ae04ec516e5bb550f50eba4b95e614dad3e7060b6c923c80aa4e4174"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/clouddrove/smurf/releases/download/v1.4.0/smurf-v1.4.0-linux-amd64.tar.gz"
      sha256 "e560c9800d456fd656331260b6dad6f37d9f8d042a349615095f311711fe4c79"
    end

    on_arm do
      url "https://github.com/clouddrove/smurf/releases/download/v1.4.0/smurf-v1.4.0-linux-arm64.tar.gz"
      sha256 "275a806e95adc264124b512cc75b7191ceb5b5e998a112b7419362f3dd77c0a4"
    end
  end

  def install
    bin.install "smurf"
  end

  test do
    system "#{bin}/smurf", "--version"
  end
end
