class Pystreamxl < Formula
  desc "Stream multi-sheet .xlsx files row by row in constant memory"
  homepage "https://github.com/Mullassery/PyStreamXL"
  url "https://files.pythonhosted.org/packages/b4/32/014456b36da96d842b359fd650c3ca59f82fe152be28c47d7155f3bed156/pystreamxl-6.2.0.tar.gz"
  sha256 "d9c70f0843545d8532d0fbcc891c5d6eaf547409f376195393c5f79fcbfc3773"
  license "MIT"

  depends_on "python@3.12"

  def install
    # Installs the published wheel for this Mac (arm64 or x86_64) and its
    # dependencies from PyPI. The sdist above pins the version and checksum.
    python = Formula["python@3.12"].opt_bin/"python3.12"
    system python, "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "install", "--no-cache-dir",
           "--only-binary", ":all:", "pystreamxl==#{version}"
    bin.install_symlink libexec/"bin/pystreamxl" if (libexec/"bin/pystreamxl").exist?
  end

  test do
    system libexec/"bin/python", "-c", "import pystreamxl; print(pystreamxl.__version__)"
  end
end
