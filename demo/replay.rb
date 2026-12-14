require "minitest/autorun"
require "open3"

class Replay < Minitest::Test
  def test_s3_size_limit_cases
    output, status = Open3.capture2e(
      RbConfig.ruby, "-Ilib", "-r./demo/provenance", "test/test_in_s3.rb",
      "--name=/test_decompression_size_limit/", "--verbose", "--use-color=no"
    )
    puts output
    assert_match(/^5 tests, \d+ assertions,/, output)
    assert status.success?, output.lines.grep(/Error:|test_in_s3.rb:706/).join
  end
end
