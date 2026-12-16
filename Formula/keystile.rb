# Written by scripts/homebrew-formula.sh in getkeystile/keystile for each
# release; changes made here are replaced by the next one.
class Keystile < Formula
  desc "Credential-brokering proxy for AI agents"
  homepage "https://github.com/getkeystile/keystile"
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/getkeystile/keystile/releases/download/v0.1.0/keystile_0.1.0_darwin_arm64.tar.gz"
      sha256 "1bd9f0eb1b08088ffe167610a4343bfc1082ee93ecdf7f7bd5ea90aec37d2bb0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/getkeystile/keystile/releases/download/v0.1.0/keystile_0.1.0_linux_amd64.tar.gz"
      sha256 "6f8ab3f2e3bbe73d650b2c2d7cbf378d3c7ed4935553682960505ac7e7289b56"
    end

    on_arm do
      url "https://github.com/getkeystile/keystile/releases/download/v0.1.0/keystile_0.1.0_linux_arm64.tar.gz"
      sha256 "527374910404ca307c872ee5cce503963a265754a403782c0b93a43f90ef371b"
    end
  end

  def install
    bin.install "keystile"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/keystile --version").strip
  end
end
