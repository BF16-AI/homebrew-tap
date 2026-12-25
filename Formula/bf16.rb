class Bf16 < Formula
  desc "Official CLI for bf16.ai — run Claude Code, Codex, OpenCode, Goose, and Pi on uncensored 1M-context models"
  homepage "https://bf16.ai"
  url "https://registry.npmjs.org/bf16ai/-/bf16ai-1.2.5.tgz"
  sha256 "a49742c5493e60c8427f213cf7045090925621273ca28ac3179805bf2875cc3f"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"bf16").write_env_script Formula["node"].opt_bin/"node", "#{libexec}/bin/bf16.mjs", {}
    (bin/"bf16ai").write_env_script Formula["node"].opt_bin/"node", "#{libexec}/bin/bf16.mjs", {}
  end

  test do
    assert_match "1.2.5", shell_output("#{bin}/bf16 --version")
  end
end
