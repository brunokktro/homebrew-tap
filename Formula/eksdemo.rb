class Eksdemo < Formula
  desc "Easy button for learning, testing and demoing Amazon EKS (maintained fork)"
  homepage "https://github.com/brunokktro/eksdemo"
  version "0.25.2"
  license "MIT-0"

  depends_on "eksctl"

  on_macos do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.25.2/eksdemo_Darwin_arm64.tar.gz"
      sha256 "ad16fce2fe0e70d8e1ec1c1612e41882ba717585f492b0dbf6bf917b5fce03b2"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.25.2/eksdemo_Darwin_x86_64.tar.gz"
      sha256 "4b288c7db645ff55b2629e3e9059dc1603c702e065ce74912fa3e20d8ce2e478"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.25.2/eksdemo_Linux_arm64.tar.gz"
      sha256 "93e808b04d9992548a4a760bcded29b0b247a3fbc277a36f7583e295436ad342"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.25.2/eksdemo_Linux_x86_64.tar.gz"
      sha256 "e9b90fc5385560d8e3c83d18f496c24152c4b75a434bbe9d4b2945ece9be2d99"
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
