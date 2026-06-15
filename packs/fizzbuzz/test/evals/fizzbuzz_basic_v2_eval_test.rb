require "test_helper"
require "support/eval_test_setup"

class FizzbuzzBasicV2EvalTest < ApplicationTestCase
  include EvalTestSetup
  pack_path Rails.root.join("packs/fizzbuzz")
  fixtures :"prompts", :"samples"

  setup do
    @runs = []
    @sample_labels = {}
    @prompt_key = :fizzbuzz_basic_v2
  end

  test "1 is 1" do
    skip "VCR records known model failure"
    run_eval(:fizzbuzz_basic_v2_1)
  end

  test "3 is Fizz" do
    run_eval(:fizzbuzz_basic_v2_3)
  end

  test "5 is Buzz" do
    skip "VCR records known model failure"
    run_eval(:fizzbuzz_basic_v2_5)
  end

  test "15 is FizzBuzz" do
    skip "VCR records known model failure"
    run_eval(:fizzbuzz_basic_v2_15)
  end

  test "invalid input echoes back" do
    skip "VCR records known model failure"
    run_eval(:fizzbuzz_basic_v2_invalid)
  end
end
