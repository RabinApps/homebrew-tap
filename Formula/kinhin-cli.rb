# Rendered by packaging/homebrew/render.sh from RabinApps/kinhin; edit the template there, not the tap.
class KinhinCli < Formula
  desc "Self-hosted CI runners in disposable VMs and containers (command-line)"
  homepage "https://kinhin.dev/"
  version "0.0.1-beta-10"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/RabinApps/kinhin/releases/download/v0.0.1-beta-10/kinhin-cli-0.0.1-beta-10-arm64.zip"
      sha256 "1766dbd743ef09842f8014839ddb4a8fe8c8f4810fbb2125519f384e70874ef1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/RabinApps/kinhin/releases/download/v0.0.1-beta-10/kinhin-cli-0.0.1-beta-10-linux-arm64.tar.gz"
      sha256 "cba9fdc8998536cad5f4e772268d811cff329f6867e0b9ff8acfa80f21fe38fa"
    end
    on_intel do
      url "https://github.com/RabinApps/kinhin/releases/download/v0.0.1-beta-10/kinhin-cli-0.0.1-beta-10-linux-x86_64.tar.gz"
      sha256 "d9147ab87752db68c9c6edab40f73657c97585c21ef196bc715857000c6cb2df"
    end
  end

  def install
    bin.install "kinhin"
  end

  test do
    assert_equal "kinhin #{version}", shell_output("#{bin}/kinhin version").strip
  end
end
