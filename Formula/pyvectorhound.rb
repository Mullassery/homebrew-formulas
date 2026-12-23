# frozen_string_literal: true

# Diagnostics for RAG retrieval: embedding, ranking and faithfulness checks.
class Pyvectorhound < Formula
  desc "Diagnostics for RAG retrieval: embedding, ranking and faithfulness checks"
  homepage "https://github.com/Mullassery/PyVectorHound"
  # The source release pins the version. What is installed is the published
  # wheel for this Mac plus one wheel per dependency, all declared below with
  # their checksums; pip installs only those files (--no-index), so nothing
  # unverified is fetched at install time.
  url "https://files.pythonhosted.org/packages/16/d4/a7a32c22f829c5074b385a0294aed0ba4161c2c7a853499553c1d9847f88/pyvectorhound-1.9.3.tar.gz"
  sha256 "c864bf943532b205bdf895629b0a07484466bb65b0c8649af21494642179adb4"
  license "MIT"

  # Only an Apple Silicon wheel is published.
  depends_on arch: :arm64
  depends_on "python@3.12"

  resource "pyvectorhound-wheel" do
    on_arm do
      url "https://files.pythonhosted.org/packages/fb/bb/71b9e9daa008c1d9ce3575f374aafb9b608928f02ac44ec02af76cac7331/pyvectorhound-1.9.3-cp312-cp312-macosx_11_0_arm64.whl", using: :nounzip
      sha256 "d2a698befea21e6a04c3841c5c7615aa20c4f798dc0a62f8ebd6f113c9543dfb"
    end
  end

  resource "numpy" do
    on_arm do
      url "https://files.pythonhosted.org/packages/5c/f4/06db317e93dd6d618786004c1761214b113832bb77294c8513776956702a/numpy-2.5.5-cp312-cp312-macosx_11_0_arm64.whl", using: :nounzip
      sha256 "b96e9ee49ccbdb5676359f852a4497f7a9c5df6c377d8877f5330d6fd3ff42e4"
    end
    on_intel do
      url "https://files.pythonhosted.org/packages/20/74/5b99f425938870958d43dc9f7b17c684e793ce47ec46b7885cdc7acea285/numpy-2.5.5-cp312-cp312-macosx_10_13_x86_64.whl", using: :nounzip
      sha256 "7da9a248f149cfbb220c6da964a59c8d051d516704f7758acfb81eb382a05d97"
    end
  end

  resource "requests" do
    url "https://files.pythonhosted.org/packages/a0/f4/c67b0b3f1b9245e8d266f0f112c500d50e5b4e83cb6f3b71b6528104182a/requests-2.34.2-py3-none-any.whl", using: :nounzip
    sha256 "2a0d60c172f83ac6ab31e4554906c0f3b3588d37b5cb939b1c061f4907e278e0"
  end

  resource "python-frontmatter" do
    url "https://files.pythonhosted.org/packages/49/87/3c8da047b3ec5f99511d1b4d7a5bc72d4b98751c7e78492d14dc736319c5/python_frontmatter-1.1.0-py3-none-any.whl", using: :nounzip
    sha256 "335465556358d9d0e6c98bbeb69b1c969f2a4a21360587b9873bfc3b213407c1"
  end

  resource "pydantic" do
    url "https://files.pythonhosted.org/packages/8a/8c/824a686c4ba815ddb0722f9e66272088bccd4e1ae1d2f7015375e4a4fc7f/pydantic-2.14.4-py3-none-any.whl", using: :nounzip
    sha256 "653a2ad9f6d8858529c77c72717d0ea991d6c6837fe683246b2f4b2bbfc3fadc"
  end

  resource "charset-normalizer" do
    url "https://files.pythonhosted.org/packages/d2/0d/07ab8eb9b7015274353eac2add4067bde1ab1b51912bbae505392905eedd/charset_normalizer-3.5.3-py3-none-any.whl", using: :nounzip
    sha256 "96e268b0cbda016ac519513294fcd17032264085b600abaac58b93049477e132"
  end

  resource "idna" do
    url "https://files.pythonhosted.org/packages/30/a7/caf58945e4b58d65a2e1600a58874c054186ed409c4ea39de423a0862dcb/idna-3.22-py3-none-any.whl", using: :nounzip
    sha256 "31a31af1332d71003834bba75d6ace36b5c68932a27e803d745d3fb0e78988e4"
  end

  resource "urllib3" do
    url "https://files.pythonhosted.org/packages/2a/6c/4df62db7d535c9b55abf7dfc92f86f15234eb82f7f45ce9ffc2be9f70743/urllib3-2.8.1-py3-none-any.whl", using: :nounzip
    sha256 "12e17a1ecf5a4b92c85b50e43c624b039033bf0ffadb98f77cd8e53fa57b0435"
  end

  resource "certifi" do
    url "https://files.pythonhosted.org/packages/6d/39/5eec3296860b94ac20bb8ed807725b88f6adfab3f343df592afd975f5f86/certifi-2026.11.20-py3-none-any.whl", using: :nounzip
    sha256 "7422df25243767b9877031a2248cb14d09ddac9beee846f4cef3d5c9191d488f"
  end

  resource "pyyaml" do
    on_arm do
      url "https://files.pythonhosted.org/packages/b1/7a/7f92e1d4288a0b20e2657a2438b3d1df8a07bc3c65dc16eed469a0e7bf7e/pyyaml-6.0.5-cp312-cp312-macosx_11_0_arm64.whl", using: :nounzip
      sha256 "33484b3c959ab405a3b120f664b0d8eb6aeae302b4e3fe3eab0e558d9eac7b5c"
    end
    on_intel do
      url "https://files.pythonhosted.org/packages/ce/95/99ed2e118f4082357a8d1fba4f305a03f39311a7983241a318aa6043f7dc/pyyaml-6.0.5-cp312-cp312-macosx_10_15_x86_64.whl", using: :nounzip
      sha256 "0fffddba0026fe4ef2b98b7a6f0066e70b83dff1cf0fb51749d779c139cf6872"
    end
  end

  resource "annotated-types" do
    url "https://files.pythonhosted.org/packages/99/91/8acff4f5e50511b911bbccb72b8628a49c68ce14148cd9f6431094859a90/annotated_types-0.8.0-py3-none-any.whl", using: :nounzip
    sha256 "f072f4d804ea359e4eaf198b1af7a8b0943881a87f31bb764f8bf219bb9419e0"
  end

  resource "pydantic-core" do
    on_arm do
      url "https://files.pythonhosted.org/packages/9f/6f/4e172894c2a4ca3bacd6c5f823ea5576df25eafe7593ffeb3576895b92aa/pydantic_core-2.50.5-cp312-cp312-macosx_11_0_arm64.whl", using: :nounzip
      sha256 "a9bcf23628860d5a90cacdc188ee3b7d0547a38eb985214f03e7002a6ca0e558"
    end
    on_intel do
      url "https://files.pythonhosted.org/packages/2e/ce/c79f87db419571137da902afa5cb16f7a981943bb9e0a520886fc4ed06e6/pydantic_core-2.50.5-cp312-cp312-macosx_10_12_x86_64.whl", using: :nounzip
      sha256 "24d23de96195ff9637e5940a7fbde3bea6a355b26fb5f491737dd803aa5d5a93"
    end
  end

  resource "typing-extensions" do
    url "https://files.pythonhosted.org/packages/49/d3/b8441a820a491ddfc024b0b0cf0393375b75ea13866d9c66727e54c2fc80/typing_extensions-4.16.0-py3-none-any.whl", using: :nounzip
    sha256 "481caa481374e813c1b176ada14e97f1f67a4539ce9cfeb3f350d78d6370c2e8"
  end

  resource "typing-inspection" do
    url "https://files.pythonhosted.org/packages/de/0c/ea2544850a7c135e15033a5c7a8e7211136184b7ae63e2239d557c2b3019/typing_inspection-0.4.5-py3-none-any.whl", using: :nounzip
    sha256 "bc210535442b39e1bf2805e0c7a17dfd6a4ace760c84c7f7d16245d23a6b1c39"
  end

  def install
    wheels = buildpath/"wheels"
    resources.each { |r| r.stage(wheels) }
    system formula_opt_bin("python@3.12")/"python3.12", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "install", "--no-index", "--no-deps",
           "--no-cache-dir", *wheels.glob("*.whl")
    # Fails if the resources above no longer cover every dependency.
    system libexec/"bin/python", "-m", "pip", "check"
    bin.install_symlink libexec/"bin/pyvectorhound" if (libexec/"bin/pyvectorhound").exist?
  end

  test do
    system libexec/"bin/python", "-c", "import pyvectorhound; print(pyvectorhound.__version__)"
  end
end
