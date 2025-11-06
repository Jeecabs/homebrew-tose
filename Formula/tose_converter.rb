class ToseConverter < Formula
  desc "CSV to TOSE format converter for LLM data pipelines"
  homepage "https://github.com/Jeecabs/tose_converter"
  url "https://github.com/Jeecabs/tose_converter/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "024650799e9a144718c5d1f99bddbd731d2f810e21c50eaa30727141ebcb7bb8"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--locked", "--root", prefix, "--path", "."
  end

  test do
    # Test that the binary runs and shows usage
    output = shell_output("#{bin}/tose_converter 2>&1", 1)
    assert_match "Usage:", output
    assert_match "ENTITY_NAME", output

    # Test actual conversion
    (testpath/"test.csv").write("A1,2,9.99\nB2,1,14.50\n")
    output = shell_output("#{bin}/tose_converter orderItems sku qty price < #{testpath}/test.csv")
    assert_match "orderItems[2]{sku,qty,price}:", output
    assert_match "A1,2,9.99", output
    assert_match "B2,1,14.50", output
  end
end
