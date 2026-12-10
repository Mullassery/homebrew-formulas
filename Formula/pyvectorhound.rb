class Pyvectorhound < Formula
  desc "Diagnostics for RAG retrieval: embedding, ranking and faithfulness checks"
  homepage "https://github.com/Mullassery/PyVectorHound"
  url "https://files.pythonhosted.org/packages/16/d4/a7a32c22f829c5074b385a0294aed0ba4161c2c7a853499553c1d9847f88/pyvectorhound-1.9.3.tar.gz"
  sha256 "c864bf943532b205bdf895629b0a07484466bb65b0c8649af21494642179adb4"
  license "MIT"

  depends_on "python@3.12"

  def install
    # Installs the published wheel for this Mac (arm64 or x86_64) and its
    # dependencies from PyPI. The sdist above pins the version and checksum.
    python = Formula["python@3.12"].opt_bin/"python3.12"
    system python, "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "install", "--no-cache-dir",
           "--only-binary", ":all:", "pyvectorhound==#{version}"
    bin.install_symlink libexec/"bin/pyvectorhound" if (libexec/"bin/pyvectorhound").exist?
  end

  test do
    system libexec/"bin/python", "-c", "import pyvectorhound; print(pyvectorhound.__version__)"
  end
end
