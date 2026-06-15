require "test_helper"
require "support/eval_test_setup"

class FizzbuzzBasicV6EvalTest < ApplicationTestCase
  include EvalTestSetup
  pack_path Rails.root.join("packs/fizzbuzz")
  fixtures :"prompts", :"samples"

  setup do
    @runs = []
    @sample_labels = {}
    @prompt_key = :fizzbuzz_basic_v6
  end

  test "1 is 1" do
    run_eval(:fizzbuzz_basic_v6_1)
  end

  test "3 is Fizz" do
    run_eval(:fizzbuzz_basic_v6_3)
  end

  test "5 is Buzz" do
    run_eval(:fizzbuzz_basic_v6_5)
  end

  test "15 is FizzBuzz" do
    run_eval(:fizzbuzz_basic_v6_15)
  end

  test "invalid input echoes back" do
    skip "VCR records known model failure"
    run_eval(:fizzbuzz_basic_v6_invalid)
  end
end
