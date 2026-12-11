class Smurf < Formula
  desc "CloudNative CI/CD Management Tool"
  homepage "https://github.com/clouddrove/smurf"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/clouddrove/smurf/releases/download/v1.3.0/smurf-v1.3.0-darwin-arm64.tar.gz"
      sha256 "b31e36bd4f724a72e1dc4290a102787bdaad0a0cee16dc638b494a1df31275f8"
    end

    on_intel do
      url "https://github.com/clouddrove/smurf/releases/download/v1.3.0/smurf-v1.3.0-darwin-amd64.tar.gz"
      sha256 "4b9d25ddac76279c813fe14fd5bd444988fd7a7825b80acb961f450b33736e2a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/clouddrove/smurf/releases/download/v1.3.0/smurf-v1.3.0-linux-amd64.tar.gz"
      sha256 "ad4b16c94f1abe6b4ec79d64dde362ec417e00942decc37ca1c413b82d36eccb"
    end

    on_arm do
      url "https://github.com/clouddrove/smurf/releases/download/v1.3.0/smurf-v1.3.0-linux-arm64.tar.gz"
      sha256 "d85a669f3ceefbd77c778d10b688550cfc6eae1529280a70e8e80e637780c685"
    end
  end

  def install
    bin.install "smurf"
  end

  test do
    system "#{bin}/smurf", "--version"
  end
end
