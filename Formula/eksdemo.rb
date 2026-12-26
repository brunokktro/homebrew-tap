class Eksdemo < Formula
  desc "Easy button for learning, testing and demoing Amazon EKS (maintained fork)"
  homepage "https://github.com/brunokktro/eksdemo"
  version "0.29.0"
  license "MIT-0"

  depends_on "eksctl"

  on_macos do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.29.0/eksdemo_Darwin_arm64.tar.gz"
      sha256 "2b58b4321f7c8b71d75a6c6447561ae6520d97848ae47022d32e23718e594a40"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.29.0/eksdemo_Darwin_x86_64.tar.gz"
      sha256 "6229ba760e2dd1ff390c351dd837a1142d82c97bf61df53eb26f3b3e161c8000"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.29.0/eksdemo_Linux_arm64.tar.gz"
      sha256 "50c36d41bc3d6afe7279c8575287efc7420f274e4d257a196410f9c6c22c87b4"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.29.0/eksdemo_Linux_x86_64.tar.gz"
      sha256 "4c0464aebdae88cedebb84eade3c1974589d2c9356a2eea81f06a84f6b6735e0"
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
