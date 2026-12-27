# Bootstrap formula for v0.1.0: replace SHA-256 placeholders after
# Douraben/rabenfolio-core v0.1.0 GitHub Release publishes SHA256SUMS.txt.
class Raben < Formula
  desc "Headless local-first AI-native office MCP engine (Doc .md, Sheet .csv, Deck .html)"
  homepage "https://github.com/Douraben/rabenfolio-core"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Douraben/rabenfolio-core/releases/download/v0.1.0/raben-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "REPLACE_WITH_V0_1_0_MACOS_ARM64_SHA256"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/Douraben/rabenfolio-core/releases/download/v0.1.0/raben-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "REPLACE_WITH_V0_1_0_LINUX_X64_SHA256"
    end
  end

  def install
    bin.install "raben"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/raben --version")
    schema = shell_output("#{bin}/raben --schema")
    assert_match "doc_read", schema
  end
end
