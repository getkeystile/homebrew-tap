# Written by scripts/homebrew-formula.sh in getkeystile/keystile for each
# release; changes made here are replaced by the next one.
class Keystile < Formula
  desc "Credential-brokering proxy for AI agents"
  homepage "https://github.com/getkeystile/keystile"
  version "0.2.2"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/getkeystile/keystile/releases/download/v0.2.2/keystile_0.2.2_darwin_arm64.tar.gz"
      sha256 "2892af1ba7d0a11722793774a2585d8af2839ed4fbd7c363258effe6462eeff5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/getkeystile/keystile/releases/download/v0.2.2/keystile_0.2.2_linux_amd64.tar.gz"
      sha256 "0e5a7a86f586ae62a99dee3e0281468b653cd492ab476deb69a131608221888d"
    end

    on_arm do
      url "https://github.com/getkeystile/keystile/releases/download/v0.2.2/keystile_0.2.2_linux_arm64.tar.gz"
      sha256 "d719ab98b17df5a3a3c1f0d44fd91ca817f015dc96f65dc1a588324a3fa9abb1"
    end
  end

  def install
    bin.install "keystile"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/keystile --version").strip
  end
end
