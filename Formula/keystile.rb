# Written by scripts/homebrew-formula.sh in getkeystile/keystile for each
# release; changes made here are replaced by the next one.
class Keystile < Formula
  desc "Credential-brokering proxy for AI agents"
  homepage "https://github.com/getkeystile/keystile"
  version "0.2.4"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/getkeystile/keystile/releases/download/v0.2.4/keystile_0.2.4_darwin_arm64.tar.gz"
      sha256 "ec6f8c9028ff90861cb5295b63e029bf00634575f432eb369ebd2f9b3f82600b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/getkeystile/keystile/releases/download/v0.2.4/keystile_0.2.4_linux_amd64.tar.gz"
      sha256 "27ccbb06c1f98c6e7d97511d895547e4ba309a5c45c79de9cd6b3a7686e8553c"
    end

    on_arm do
      url "https://github.com/getkeystile/keystile/releases/download/v0.2.4/keystile_0.2.4_linux_arm64.tar.gz"
      sha256 "8adcc0c2312c310785dc6a6cade0af76bbc4147c7001dcec92e162e64e124111"
    end
  end

  def install
    bin.install "keystile"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/keystile --version").strip
  end
end
