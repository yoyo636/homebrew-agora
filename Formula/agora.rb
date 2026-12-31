class Agora < Formula
  include Language::Python::Virtualenv

  desc "Coding agent whose capabilities compound: self-forged tools, lessons, capital book"
  homepage "https://yoyo636.github.io/agora/"
  url "https://github.com/yoyo636/agora/releases/download/v0.2.1/agora_agent-0.2.1.tar.gz"
  sha256 "772b8d9507e7457ff5c8c76637435963a3b48fdac05cb90982fc9aa149c33d1f"
  license "MIT"
  head "https://github.com/yoyo636/agora.git", branch: "main"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "usage: agora", shell_output("#{bin}/agora --help")
    assert_match "backend", shell_output("#{bin}/agora domains")
  end
end
