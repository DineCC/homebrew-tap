class Didakt < Formula
  desc "Terminal workspace for discovering, reading and organizing research papers"
  homepage "https://github.com/hexaquarks/didakt"
  url "https://github.com/DineCC/didakt.git",
      branch:   "feat/pdf-dark-mode",
      revision: "da7c50757f79b34da169ea158d8fb24f73214e8f"
  version "0.5.0-darkmode3"
  license "MIT"
  head "https://github.com/DineCC/didakt.git", branch: "feat/pdf-dark-mode"

  depends_on "rust" => :build
  depends_on "mupdf-tools"

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "didakt", shell_output("#{bin}/didakt --version")
  end
end
