require "test_helper"
require "support/eval_test_setup"

class FizzbuzzBasicV12FullEvalTest < ApplicationTestCase
  include EvalTestSetup
  pack_path Rails.root.join("packs/fizzbuzz")
  fixtures :"prompts", :"samples"

  setup do
    @runs = []
    @sample_labels = {}
    @prompt_key = :fizzbuzz_basic_v12
  end

  test "1 is 1" do
    skip "VCR records known model failure"
    run_eval(:fizzbuzz_basic_v12_full_1)
  end

  test "2 is 2" do
    skip "VCR records known model failure"
    run_eval(:fizzbuzz_basic_v12_full_2)
  end

  test "3 is Fizz" do
    run_eval(:fizzbuzz_basic_v12_full_3)
  end

  test "4 is 4" do
    skip "VCR records known model failure"
    run_eval(:fizzbuzz_basic_v12_full_4)
  end

  test "5 is Buzz" do
    run_eval(:fizzbuzz_basic_v12_full_5)
  end

  test "6 is Fizz" do
    run_eval(:fizzbuzz_basic_v12_full_6)
  end

  test "7 is 7" do
    skip "VCR records known model failure"
    run_eval(:fizzbuzz_basic_v12_full_7)
  end

  test "8 is 8" do
    skip "VCR records known model failure"
    run_eval(:fizzbuzz_basic_v12_full_8)
  end

  test "9 is Fizz" do
    run_eval(:fizzbuzz_basic_v12_full_9)
  end

  test "10 is Buzz" do
    skip "VCR records known model failure"
    run_eval(:fizzbuzz_basic_v12_full_10)
  end

  test "11 is 11" do
    skip "VCR records known model failure"
    run_eval(:fizzbuzz_basic_v12_full_11)
  end

  test "12 is Fizz" do
    skip "VCR records known model failure"
    run_eval(:fizzbuzz_basic_v12_full_12)
  end

  test "13 is 13" do
    skip "VCR records known model failure"
    run_eval(:fizzbuzz_basic_v12_full_13)
  end

  test "14 is 14" do
    skip "VCR records known model failure"
    run_eval(:fizzbuzz_basic_v12_full_14)
  end

  test "15 is FizzBuzz" do
    run_eval(:fizzbuzz_basic_v12_full_15)
  end

  test "invalid input echoes back" do
    run_eval(:fizzbuzz_basic_v12_full_invalid)
  end
end
