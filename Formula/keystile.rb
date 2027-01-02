# Written by scripts/homebrew-formula.sh in getkeystile/keystile for each
# release; changes made here are replaced by the next one.
class Keystile < Formula
  desc "Credential-brokering proxy for AI agents"
  homepage "https://github.com/getkeystile/keystile"
  version "0.3.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/getkeystile/keystile/releases/download/v0.3.0/keystile_0.3.0_darwin_arm64.tar.gz"
      sha256 "c1517b4927bee5a05f937fc4b8146e4b3258e1f244c00b9e07b5bcb538746eca"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/getkeystile/keystile/releases/download/v0.3.0/keystile_0.3.0_linux_amd64.tar.gz"
      sha256 "135cddaed8566195e8f2eb12180bb188c97f2e307c229849fe9769b162a5e9b2"
    end

    on_arm do
      url "https://github.com/getkeystile/keystile/releases/download/v0.3.0/keystile_0.3.0_linux_arm64.tar.gz"
      sha256 "6f83426d713e794365ca58328642646b31676f1f9335548c630107110fdff02a"
    end
  end

  def install
    bin.install "keystile"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/keystile --version").strip
  end
end
