class Agentvault < Formula
  desc "AI agent orchestration and secret management vault"
  homepage "https://github.com/iAhmadZain/agentvault"
  version "0.1.0"

  on_macos do
    on_arm64 do
      url "https://github.com/iAhmadZain/agentvault/releases/download/v#{version}/agentvault-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER_SHA256_ARM64"
    end
    on_intel do
      url "https://github.com/iAhmadZain/agentvault/releases/download/v#{version}/agentvault-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER_SHA256_X86_64"
    end
  end

  def install
    bin.install "agentvault"
  end

  test do
    assert_match "agentvault", shell_output("#{bin}/agentvault --help")
  end
end
