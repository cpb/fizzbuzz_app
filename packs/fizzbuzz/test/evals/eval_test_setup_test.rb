require "test_helper"
require "support/eval_test_setup"

class EvalTestSetupTest < ApplicationTestCase
  include EvalTestSetup
  pack_path Rails.root.join("packs/fizzbuzz")
  fixtures :"prompts", :"samples"

  setup do
    @runs = []
    @sample_labels = {}
    @prompt_key = :fizzbuzz_basic
  end

  test "with_eval_cassette does not write fixture YAML during cassette playback" do
    tmpdir = Dir.mktmpdir
    FileUtils.mkdir_p(File.join(tmpdir, "evals"))
    original = self.class.method(:eval_fixtures_path)
    self.class.define_singleton_method(:eval_fixtures_path) { Pathname.new(tmpdir).join("evals") }

    with_eval_cassette("fizzbuzz_basic_15") { }

    assert Dir.glob(File.join(self.class.eval_fixtures_path, "*.yml")).empty?,
      "No YAML files should be written during cassette playback"
  ensure
    self.class.define_singleton_method(:eval_fixtures_path, original)
    FileUtils.rm_rf(tmpdir)
  end

  test "with_eval_cassette writes fixture YAML when cassette records new interactions" do
    tmpdir = Dir.mktmpdir
    FileUtils.mkdir_p(File.join(tmpdir, "evals"))
    original = self.class.method(:eval_fixtures_path)
    self.class.define_singleton_method(:eval_fixtures_path) { Pathname.new(tmpdir).join("evals") }
    cassette_path = Rails.root.join(self.class.cassette_prefix, "eval_setup_recording.yml")
    FileUtils.rm_f(cassette_path)

    prompt = RubyLLM::Evals::Prompt.create!(
      name: "EvalSetup Test", slug: "eval-setup-test",
      provider: "ollama", model: "llama3.2", message: "{{n}}"
    )
    sample = RubyLLM::Evals::Sample.create!(
      prompt: prompt, eval_type: "contains",
      expected_output: "Fizz", variables: { "n" => "3" }
    )
    run = RubyLLM::Evals::Run.create!(
      prompt: prompt, active_job_id: "eval-setup-run", started_at: Time.current
    )
    RubyLLM::Evals::PromptExecution.create!(
      run: run, sample: sample, active_job_id: "eval-setup-exec",
      eval_type: "contains", expected_output: "Fizz", message: "Fizz", passed: true
    )

    @runs = [ run ]
    @sample_labels = { sample.id => "eval_setup_sample" }
    @prompt_key = :eval_setup_prompt

    with_eval_cassette("eval_setup_recording") do
      Net::HTTP.get(URI("http://cpb.ca/"))
    end

    refute Dir.glob(File.join(self.class.eval_fixtures_path, "*.yml")).empty?,
      "YAML files should be written when cassette records new interactions"
  ensure
    self.class.define_singleton_method(:eval_fixtures_path, original)
    FileUtils.rm_rf(tmpdir)
    FileUtils.rm_f(cassette_path)
  end
end
