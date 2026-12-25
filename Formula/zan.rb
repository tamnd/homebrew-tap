class Zan < Formula
  desc "Install Lean 4, manage its versions and get Mathlib ready to use"
  homepage "https://zan.tamnd.com"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/tamnd/zan/releases/download/v0.0.12/zan-aarch64-apple-darwin.tar.gz"
      sha256 "9e1d651170c9bbcb946ebb22099ac7d6f509bb25bfa2644bd465e0b45b240b6d"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.0.12/zan-x86_64-apple-darwin.tar.gz"
      sha256 "ab87e7a0e14074473c4e4379be7f3b5c79b8a230903507ed426acfef4b6d72e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tamnd/zan/releases/download/v0.0.12/zan-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8c6db3b1b859952bdc50c335f9e08edb6c09bc179ae6c67ecd4278d226d6e7c2"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.0.12/zan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8bc971d7e32ed75eb7c208200f842f4c14e1394057ba48a7482010cc3a554330"
    end
  end

  conflicts_with "elan-init", because: "both install `lean` and `lake` executables"

  # zan picks its role from the name it runs under.
  PROXIES = %w[zanx lean lake leanc leanmake leanchecker lean-beam lean-beam-mcp].freeze

  def install
    bin.install "zan"
    PROXIES.each { |name| (bin/name).make_link(bin/"zan") }
    generate_completions_from_executable(bin/"zan", "generate-shell-completion")
  end

  def caveats
    <<~EOS
      To start: zan new hello
      To update zan: brew upgrade zan
    EOS
  end

  test do
    assert_match "zan #{version}", shell_output("#{bin}/zan --version")
  end
end
