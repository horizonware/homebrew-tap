class Irkless < Formula
  desc "Desktop-class GTD task manager for the terminal: a fullscreen TUI todo list, action list and project manager"
  homepage "https://www.irkless.com/family/cli/"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/horizonware/irkless-cli/releases/download/0.2.0/irkless-aarch64-apple-darwin.tar.xz"
      sha256 "f3271cd3ee24064e460d6a440ddfe36ae05869a074b47948b7d26a0b6f7e46f5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/horizonware/irkless-cli/releases/download/0.2.0/irkless-x86_64-apple-darwin.tar.xz"
      sha256 "c809b97dce4bdd1806172db573f9b71b73187697c38f5fabb699b9b96a5e2dbf"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/horizonware/irkless-cli/releases/download/0.2.0/irkless-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b43b563ef24944999d082e22eb4234e4a5811e427c8249faca881e72a2b38085"
    end
    if Hardware::CPU.intel?
      url "https://github.com/horizonware/irkless-cli/releases/download/0.2.0/irkless-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d142e5afc36d5b0e374ab286e04ee472b190d364813afc1fe6887b8f8b03f1d9"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "irkless"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "irkless"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "irkless"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "irkless"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
