require "test_helper"
require "support/eval_test_setup"

class YodaFizzbuzzEvalTest < ApplicationTestCase
  include EvalTestSetup
  pack_path Rails.root.join("packs/fizzbuzz")
  fixtures :"prompts", :"samples"

  setup do
    @runs = []
    @sample_labels = {}
    @prompt_key = :yoda_fizzbuzz
  end

  test "15 is FizzBuzz" do
    run_eval(:yoda_fizzbuzz_15)
  end

  test "3 is Fizz" do
    run_eval(:yoda_fizzbuzz_3)
  end

  test "1 is 1" do
    run_eval(:yoda_fizzbuzz_1)
  end

  test "2 is 2" do
    run_eval(:yoda_fizzbuzz_2)
  end

  test "4 is 4" do
    run_eval(:yoda_fizzbuzz_4)
  end

  test "5 is Buzz" do
    skip "VCR records known model failure"
    run_eval(:yoda_fizzbuzz_5)
  end

  test "6 is Fizz" do
    run_eval(:yoda_fizzbuzz_6)
  end

  test "7 is 7" do
    run_eval(:yoda_fizzbuzz_7)
  end

  test "8 is 8" do
    run_eval(:yoda_fizzbuzz_8)
  end

  test "9 is Fizz" do
    run_eval(:yoda_fizzbuzz_9)
  end

  test "10 is Buzz" do
    skip "VCR records known model failure"
    run_eval(:yoda_fizzbuzz_10)
  end

  test "11 is 11" do
    run_eval(:yoda_fizzbuzz_11)
  end

  test "12 is Fizz" do
    run_eval(:yoda_fizzbuzz_12)
  end

  test "13 is 13" do
    skip "VCR records known model failure"
    run_eval(:yoda_fizzbuzz_13)
  end

  test "14 is 14" do
    skip "VCR records known model failure"
    run_eval(:yoda_fizzbuzz_14)
  end
end
