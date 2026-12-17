# Written by scripts/homebrew-formula.sh in getkeystile/keystile for each
# release; changes made here are replaced by the next one.
class Keystile < Formula
  desc "Credential-brokering proxy for AI agents"
  homepage "https://github.com/getkeystile/keystile"
  version "0.2.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/getkeystile/keystile/releases/download/v0.2.0/keystile_0.2.0_darwin_arm64.tar.gz"
      sha256 "ed443efd8ed10d5aff07d5b77e07d3159a3cc088d568f65eb1d9eb4b4a4497cb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/getkeystile/keystile/releases/download/v0.2.0/keystile_0.2.0_linux_amd64.tar.gz"
      sha256 "caf46eab210d3598d941f5d7895a3050b408a346b012762e311ccd2418dba26d"
    end

    on_arm do
      url "https://github.com/getkeystile/keystile/releases/download/v0.2.0/keystile_0.2.0_linux_arm64.tar.gz"
      sha256 "32b8c1798c18c1e466af03288babae3b9db1b772e1b019e726ad9eb9d4159e6e"
    end
  end

  def install
    bin.install "keystile"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/keystile --version").strip
  end
end
