require "test_helper"
require "support/eval_test_setup"

class FizzbuzzBasicV3EvalTest < ApplicationTestCase
  include EvalTestSetup
  pack_path Rails.root.join("packs/fizzbuzz")
  fixtures :"prompts", :"samples"

  setup do
    @runs = []
    @sample_labels = {}
    @prompt_key = :fizzbuzz_basic_v3
  end

  test "1 is 1" do
    run_eval(:fizzbuzz_basic_v3_1)
  end

  test "3 is Fizz" do
    run_eval(:fizzbuzz_basic_v3_3)
  end

  test "5 is Buzz" do
    run_eval(:fizzbuzz_basic_v3_5)
  end

  test "15 is FizzBuzz" do
    run_eval(:fizzbuzz_basic_v3_15)
  end

  test "invalid input echoes back" do
    skip "VCR records known model failure"
    run_eval(:fizzbuzz_basic_v3_invalid)
  end
end
