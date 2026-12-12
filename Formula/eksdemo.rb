class Eksdemo < Formula
  desc "Easy button for learning, testing and demoing Amazon EKS (maintained fork)"
  homepage "https://github.com/brunokktro/eksdemo"
  version "0.20.0"
  license "MIT-0"

  depends_on "eksctl"

  on_macos do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.20.0/eksdemo_Darwin_arm64.tar.gz"
      sha256 "409de8bca7b6aebcbc260da0e1d8585561d46015d7f479cd018a99937f07abe9"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.20.0/eksdemo_Darwin_x86_64.tar.gz"
      sha256 "d1c916a0896aa06087e7ec80b7ce88df5bd3bf92edb828fb63fb08248f0b4b6c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.20.0/eksdemo_Linux_arm64.tar.gz"
      sha256 "70c94858fbc74087ab31c1d82141322a137954fee6f512a9cbb0413eb2485327"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.20.0/eksdemo_Linux_x86_64.tar.gz"
      sha256 "745fbca8b0b014db986daba2a472047771f02527631f4a8b3a2191f57cc90f5e"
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
