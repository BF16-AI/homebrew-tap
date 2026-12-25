class Bf16 < Formula
  desc "Official CLI for bf16.ai — run Claude Code, Codex, OpenCode, Goose, and Pi on uncensored 1M-context models"
  homepage "https://bf16.ai"
  url "https://registry.npmjs.org/bf16ai/-/bf16ai-1.2.4.tgz"
  sha256 "c4dd48c739bac8287a56b31184d12ac8ef2e4c66918991686d506e2c2eb27002"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"bf16").write_env_script Formula["node"].opt_bin/"node", "#{libexec}/bin/bf16.mjs", {}
    (bin/"bf16ai").write_env_script Formula["node"].opt_bin/"node", "#{libexec}/bin/bf16.mjs", {}
  end

  test do
    assert_match "1.2.4", shell_output("#{bin}/bf16 --version")
  end
end
