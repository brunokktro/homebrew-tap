class Eksdemo < Formula
  desc "Easy button for learning, testing and demoing Amazon EKS (maintained fork)"
  homepage "https://github.com/brunokktro/eksdemo"
  version "0.28.0"
  license "MIT-0"

  depends_on "eksctl"

  on_macos do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.28.0/eksdemo_Darwin_arm64.tar.gz"
      sha256 "50fa74592a8e9bed499d8b0ff8a1b7d62307ebe3f213ff26d7065ca5bd96717b"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.28.0/eksdemo_Darwin_x86_64.tar.gz"
      sha256 "8dc428ff134a56ef78ba98ce34f41b9fc29529a41ed6fb41c10aebf9ba9da468"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.28.0/eksdemo_Linux_arm64.tar.gz"
      sha256 "c427d74098da362eea0d7b49b39e3720c1d2b2b836d0a6a6a14cc3574fd1bbee"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.28.0/eksdemo_Linux_x86_64.tar.gz"
      sha256 "52997ed96ed4196c1933f8517342843629fa1fac826c2c595049e98308b18383"
    end
  end

  def install
    bin.install "eksdemo"
    bash_completion.install "completions/eksdemo.bash" => "eksdemo"
    zsh_completion.install "completions/eksdemo.zsh" => "_eksdemo"
    fish_completion.install "completions/eksdemo.fish"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eksdemo version")
  end
end
