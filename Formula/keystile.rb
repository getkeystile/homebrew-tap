# Written by scripts/homebrew-formula.sh in getkeystile/keystile for each
# release; changes made here are replaced by the next one.
class Keystile < Formula
  desc "Credential-brokering proxy for AI agents"
  homepage "https://github.com/getkeystile/keystile"
  version "0.2.3"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/getkeystile/keystile/releases/download/v0.2.3/keystile_0.2.3_darwin_arm64.tar.gz"
      sha256 "1e550327efc12036bee453cba08913151f215c6b32fd9fae2e8489cf7bca7a69"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/getkeystile/keystile/releases/download/v0.2.3/keystile_0.2.3_linux_amd64.tar.gz"
      sha256 "ee57aed029645cefe047f7aaa474d60fd4cdd8bcdfb3a06df5377cf7e3a1899b"
    end

    on_arm do
      url "https://github.com/getkeystile/keystile/releases/download/v0.2.3/keystile_0.2.3_linux_arm64.tar.gz"
      sha256 "3deb5325f15861421c5ef1da0f70218810c8b7cd330821d97a67a41097a30ee2"
    end
  end

  def install
    bin.install "keystile"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/keystile --version").strip
  end
end
