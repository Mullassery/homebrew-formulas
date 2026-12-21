# frozen_string_literal: true

# Stream multi-sheet .xlsx files row by row in constant memory.
class Pystreamxl < Formula
  desc "Stream multi-sheet .xlsx files row by row in constant memory"
  homepage "https://github.com/Mullassery/PyStreamXL"
  # The source release pins the version. What is installed is the published
  # wheel for this Mac plus one wheel per dependency, all declared below with
  # their checksums; pip installs only those files (--no-index), so nothing
  # unverified is fetched at install time.
  url "https://files.pythonhosted.org/packages/b4/32/014456b36da96d842b359fd650c3ca59f82fe152be28c47d7155f3bed156/pystreamxl-6.2.0.tar.gz"
  sha256 "d9c70f0843545d8532d0fbcc891c5d6eaf547409f376195393c5f79fcbfc3773"
  license "MIT"

  depends_on "python@3.12"

  resource "pystreamxl-wheel" do
    on_arm do
      url "https://files.pythonhosted.org/packages/b9/3e/c8cb1c68aba2151e5ddd5f06b0d1d2f786a0338c2ba8afb84245121f77a5/pystreamxl-6.2.0-cp312-cp312-macosx_11_0_arm64.whl", using: :nounzip
      sha256 "b35ece60dc443cadccf7e5a7e1e666b4d033dff6b56a9b0a961b78f3cdca5dcf"
    end
    on_intel do
      url "https://files.pythonhosted.org/packages/55/ee/699c08b4293d218c313b468a00c5384e6abdd01392ffe1ad9e2fed10345f/pystreamxl-6.2.0-cp312-cp312-macosx_10_12_x86_64.whl", using: :nounzip
      sha256 "de5462bce8770a80eba5c026c43b8abb8c81e599edd441121dcf1b769f3be073"
    end
  end

  resource "rich" do
    url "https://files.pythonhosted.org/packages/82/3b/64d4899d73f91ba49a8c18a8ff3f0ea8f1c1d75481760df8c68ef5235bf5/rich-15.0.0-py3-none-any.whl", using: :nounzip
    sha256 "33bd4ef74232fb73fe9279a257718407f169c09b78a87ad3d296f548e27de0bb"
  end

  resource "markdown-it-py" do
    url "https://files.pythonhosted.org/packages/18/9e/fe8e0e95757f448e97099819bdfcd0efeea28b85abb4944c13fa9165fe16/markdown_it_py-4.4.0-py3-none-any.whl", using: :nounzip
    sha256 "54aabf22be5c222fb6267aa11bed4c616658c7cee1ba0dc9bd87a1e3258395ad"
  end

  resource "pygments" do
    url "https://files.pythonhosted.org/packages/71/46/17f022dd3e953bf20a04a028a21ec746d942f8d2af30fa0f124fa0e6a684/pygments-2.21.0-py3-none-any.whl", using: :nounzip
    sha256 "2363c69b61c4a97c838da3b130dcd6468f4848992b21a82f2a63ec34377137d9"
  end

  resource "mdurl" do
    url "https://files.pythonhosted.org/packages/b3/38/89ba8ad64ae25be8de66a6d463314cf1eb366222074cfda9ee839c56a4b4/mdurl-0.1.2-py3-none-any.whl", using: :nounzip
    sha256 "84008a41e51615a49fc9966191ff91509e3c40b939176e643fd50a5c2196b8f8"
  end

  def install
    wheels = buildpath/"wheels"
    resources.each { |r| r.stage(wheels) }
    system formula_opt_bin("python@3.12")/"python3.12", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "install", "--no-index", "--no-deps",
           "--no-cache-dir", *wheels.glob("*.whl")
    # Fails if the resources above no longer cover every dependency.
    system libexec/"bin/python", "-m", "pip", "check"
    bin.install_symlink libexec/"bin/pystreamxl" if (libexec/"bin/pystreamxl").exist?
  end

  test do
    system libexec/"bin/python", "-c", "import pystreamxl; print(pystreamxl.__version__)"
  end
end
