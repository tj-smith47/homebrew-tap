class ShellyCli < Formula
  desc "Command-line interface for Shelly smart home devices with full BLE support"
  homepage "https://github.com/tj-smith47/shelly-cli"
  license "Apache-2.0"
  version "0.14.11"

  if OS.mac?
    if Hardware::CPU.intel?
      url "https://github.com/tj-smith47/shelly-cli/releases/download/v0.14.11/shelly_darwin_amd64.tar.gz"
      sha256 "45d6c4f2c6353c57b069f911f65c3e72b5823dd35da6843e46233a1f30a9bd98"
    elsif Hardware::CPU.arm?
      url "https://github.com/tj-smith47/shelly-cli/releases/download/v0.14.11/shelly_darwin_arm64.tar.gz"
      sha256 "19db3ca38843b015f2c9d9baa640557d8b619c91ed4fdb65d0c4a03c91d1873f"
    end
  elsif OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/tj-smith47/shelly-cli/releases/download/v0.14.11/shelly_linux_amd64.tar.gz"
      sha256 "49e58ff7b0f7be0dfbcd3e9146b8d5317ef9761cebe74e666fae02de2d64f67d"
    elsif Hardware::CPU.arm?
      url "https://github.com/tj-smith47/shelly-cli/releases/download/v0.14.11/shelly_linux_arm64.tar.gz"
      sha256 "6abc929e6ef5630624276b8060f08f3919f2f59422b37115a228dce28b32537e"
    end
  end

  def install
    bin.install "shelly"

    # Install completions if present
    if File.exist?("completions/shelly.bash")
      bash_completion.install "completions/shelly.bash" => "shelly"
    end
    if File.exist?("completions/shelly.zsh")
      zsh_completion.install "completions/shelly.zsh" => "_shelly"
    end
    if File.exist?("completions/shelly.fish")
      fish_completion.install "completions/shelly.fish"
    end
  end

  test do
    system "#{bin}/shelly", "--version"
  end
end
