class Bf16 < Formula
  desc "Official CLI for bf16.ai — run Claude Code, Codex, OpenCode, Goose, and Pi on uncensored 1M-context models"
  homepage "https://bf16.ai"
  url "https://registry.npmjs.org/bf16ai/-/bf16ai-1.2.6.tgz"
  sha256 "99ce9b96eaf6dff1e8eba5f6867ef9c0c668822b305e2576ff653ffa3fca9437"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"bf16").write_env_script Formula["node"].opt_bin/"node", "#{libexec}/bin/bf16.mjs", {}
    (bin/"bf16ai").write_env_script Formula["node"].opt_bin/"node", "#{libexec}/bin/bf16.mjs", {}
  end

  test do
    assert_match "1.2.6", shell_output("#{bin}/bf16 --version")
  end
end
