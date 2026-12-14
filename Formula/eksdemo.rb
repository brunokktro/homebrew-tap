class Eksdemo < Formula
  desc "Easy button for learning, testing and demoing Amazon EKS (maintained fork)"
  homepage "https://github.com/brunokktro/eksdemo"
  version "0.23.0"
  license "MIT-0"

  depends_on "eksctl"

  on_macos do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.23.0/eksdemo_Darwin_arm64.tar.gz"
      sha256 "7e50ef6e838d0b2caf1952745cb899391d55731b1b3b88061307d188ee8c365a"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.23.0/eksdemo_Darwin_x86_64.tar.gz"
      sha256 "4871fffb5dffcab49d3cb921f841739dc658eb16ac4bf82661bcbb92bbcc33fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.23.0/eksdemo_Linux_arm64.tar.gz"
      sha256 "fd6448c126f544f208853b3084166ae887e37872e8cdd15aa294a53b208cb613"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.23.0/eksdemo_Linux_x86_64.tar.gz"
      sha256 "1bb8c849b7b0f3ba729983cc202a1a295e6e39968bc3985ed4e964923563044a"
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
