class Smurf < Formula
  desc "CloudNative CI/CD Management Tool"
  homepage "https://github.com/clouddrove/smurf"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/clouddrove/smurf/releases/download/v1.4.1/smurf-v1.4.1-darwin-arm64.tar.gz"
      sha256 "e76c67043eb55231e53b267db2f9adb12517a2ae0c99f7a656907913f6ccb08f"
    end

    on_intel do
      url "https://github.com/clouddrove/smurf/releases/download/v1.4.1/smurf-v1.4.1-darwin-amd64.tar.gz"
      sha256 "bf75740837c91b738bf5f17a1c38568466297bd7b25b7c84534c98cbda73b859"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/clouddrove/smurf/releases/download/v1.4.1/smurf-v1.4.1-linux-amd64.tar.gz"
      sha256 "50880871dfdce666be4fe1072d7eea328c8dff77c93c6d69305328bc9cc21657"
    end

    on_arm do
      url "https://github.com/clouddrove/smurf/releases/download/v1.4.1/smurf-v1.4.1-linux-arm64.tar.gz"
      sha256 "9f4006ec9f3d037dc494ba73d0dfa24424a264d37f5f6fac82ab12c101523bf6"
    end
  end

  def install
    bin.install "smurf"
  end

  test do
    system "#{bin}/smurf", "--version"
  end
end
