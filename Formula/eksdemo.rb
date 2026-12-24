class Eksdemo < Formula
  desc "Easy button for learning, testing and demoing Amazon EKS (maintained fork)"
  homepage "https://github.com/brunokktro/eksdemo"
  version "0.26.0"
  license "MIT-0"

  depends_on "eksctl"

  on_macos do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.26.0/eksdemo_Darwin_arm64.tar.gz"
      sha256 "38746d85c4b346b63750094d28e07199cec9253a21568c9adb15feb105f8caae"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.26.0/eksdemo_Darwin_x86_64.tar.gz"
      sha256 "df89d5b124d728ee5851e0f84d83080e79dbbda411fdc3d8582dd665ac6094b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.26.0/eksdemo_Linux_arm64.tar.gz"
      sha256 "aecf7cc7676ea7e111dc937f55d1b2c9519e134c8c42f213f1c1dbd1afef7b14"
    end
    on_intel do
      url "https://github.com/brunokktro/eksdemo/releases/download/v0.26.0/eksdemo_Linux_x86_64.tar.gz"
      sha256 "c0aabe85b9fb3dc9c744972cd6dd0cc64f77a7bd3086cd63a74c1da4cd8b95c0"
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
