class Eksdemo < Formula
  desc "Easy button for learning, testing and demoing Amazon EKS (maintained fork)"
  homepage "https://github.com/brunokktro/eksdemo"
  version "0.31.0"
  license "MIT-0"

  depends_on "eksctl"

  on_macos do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.31.0/eksdemo_Darwin_arm64.tar.gz"
      sha256 "f34a27bd026b98f7af5d9cbc23e20e185068a65f7d4e93881fd022d316841e5c"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.31.0/eksdemo_Darwin_x86_64.tar.gz"
      sha256 "c868e08e100833ba7be11f9daca8eb0aeadde7da1f9ad7e44355513076e250b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.31.0/eksdemo_Linux_arm64.tar.gz"
      sha256 "4656a32389133f49a3c67d6b493f229fe8380054cd487690b6e793464cf12121"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.31.0/eksdemo_Linux_x86_64.tar.gz"
      sha256 "21d7ecd6143af2de1a319014e4302d80c79c9768ef8ed28f63c8fd02a1c6b8f2"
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
