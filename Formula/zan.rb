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
      url "https://github.com/tamnd/zan/releases/download/v0.4.0/zan-aarch64-apple-darwin.tar.gz"
      sha256 "d236e77288cd7de5f3b7e473882179c520f9e73c36ebc95fc149a6a78109bbce"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.4.0/zan-x86_64-apple-darwin.tar.gz"
      sha256 "645296fb7a9c27fbeda1225f4b52dfc924ff72d6eb7c46fed71ec2c330319403"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tamnd/zan/releases/download/v0.4.0/zan-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ce569f7fad7ea326bc2c600e3c138c62367fb603e579b8ee98566d6cb0aef025"
    end
    on_intel do
      url "https://github.com/tamnd/zan/releases/download/v0.4.0/zan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "04e2029d13b81644a53fd3a1f0d876d3cc2eabaae869ce1b0f03a65b64747a7a"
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
