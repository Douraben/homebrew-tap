class Raben < Formula
  desc "Headless local-first AI-native office MCP engine (Doc .md, Sheet .csv, Deck .html)"
  homepage "https://github.com/Douraben/rabenfolio-core"
  version "0.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Douraben/rabenfolio-core/releases/download/v0.1.1/raben-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "f9ee34191deac508877b397587e85dbb93f7beea39ec8ee029ff537470a7dda6"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/Douraben/rabenfolio-core/releases/download/v0.1.1/raben-0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9e5e5aea4547afdc5bba02924e8eb3c37ab228e255eef5b7b0aeb04f1fba0989"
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
