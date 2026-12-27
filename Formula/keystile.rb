# Written by scripts/homebrew-formula.sh in getkeystile/keystile for each
# release; changes made here are replaced by the next one.
class Keystile < Formula
  desc "Credential-brokering proxy for AI agents"
  homepage "https://github.com/getkeystile/keystile"
  version "0.2.1"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/getkeystile/keystile/releases/download/v0.2.1/keystile_0.2.1_darwin_arm64.tar.gz"
      sha256 "d0171ec3a52e146ddb7d891c3a40b6979061b2ed35807b652065db4e1730c2a1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/getkeystile/keystile/releases/download/v0.2.1/keystile_0.2.1_linux_amd64.tar.gz"
      sha256 "070802a045658f6323c92bd6b4ddcee452107aa9591a4488ddc419145abe02aa"
    end

    on_arm do
      url "https://github.com/getkeystile/keystile/releases/download/v0.2.1/keystile_0.2.1_linux_arm64.tar.gz"
      sha256 "392347b4b33fd54dc864f03dd39cf9de3c656ff1cf1c50953ba5382e13e30b27"
    end
  end

  def install
    bin.install "keystile"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/keystile --version").strip
  end
end
