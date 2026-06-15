require "test_helper"
require "support/eval_test_setup"

class TddIter1EvalTest < ApplicationTestCase
  include EvalTestSetup
  pack_path Rails.root.join("packs/fizzbuzz_tdd")
  fixtures :"prompts", :"samples"

  # Iteration 1 returns n.to_s for all inputs — 8/15 pass (non-fizzbuzz numbers only).

  setup do
    @runs = []
    @sample_labels = {}
    @prompt_key = :tdd_iter1
  end

  test "1 is 1" do run_eval(:tdd_iter1_1) end
  test "2 is 2" do run_eval(:tdd_iter1_2) end
  test "4 is 4" do run_eval(:tdd_iter1_4) end
  test "7 is 7" do run_eval(:tdd_iter1_7) end
  test "8 is 8" do run_eval(:tdd_iter1_8) end
  test "11 is 11" do run_eval(:tdd_iter1_11) end
  test "13 is 13" do run_eval(:tdd_iter1_13) end
  test "14 is 14" do run_eval(:tdd_iter1_14) end
end
