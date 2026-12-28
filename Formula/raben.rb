class Raben < Formula
  desc "Headless local-first AI-native office MCP engine (Doc .md, Sheet .csv, Deck .html)"
  homepage "https://github.com/Douraben/rabenfolio-core"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Douraben/rabenfolio-core/releases/download/v0.1.0/raben-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "3d6bfcbcc70f2496aa6efa0206764016c68cf9c41d3cc7f8a704590ca2b0d99a"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/Douraben/rabenfolio-core/releases/download/v0.1.0/raben-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "50cc2938b35a6cc3d84fb635da6db80ea304dae1b503a373e7cce0ecb34d0f88"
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
