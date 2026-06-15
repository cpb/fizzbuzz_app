require "support/eval_fixture_writer"

module EvalTestSetup
  extend ActiveSupport::Concern

  included do
    self.fixture_table_names = []

    fixtures :"runs", :"executions"

    parallelize(workers: 1)
  end

  class_methods do
    def pack_path(path)
      super
      self.fixture_paths = [ _pack_path.join("evals") ]
    end

    def eval_fixtures_path
      _pack_path&.join("evals")
    end

    def eval_fixtures(path)
      self.fixture_paths = [ path ]
    end
  end

  def load_fixtures(config)
    # Both eval and standard fixture classes populate @@all_cached_fixtures
    # with entries for the same physical tables but under DIFFERENT set names
    # ("prompts" vs "ruby_llm/evals/prompts"). Neither side clears the
    # other's cache entries on a class transition, so the opposing set can
    # remain cached pointing at the wrong DB state. Clearing the whole cache
    # here (only called on a real class transition, not on same-class cache
    # hits in @@already_loaded_fixtures) gives create_fixtures a clean slate so
    # it reloads from disk and issues the correct DELETEs before inserting eval
    # data.
    ActiveRecord::FixtureSet.reset_cache
    super
  end

  def run_eval(sample_key, prompt_key: @prompt_key)
    prompt = prompts(prompt_key)
    sample = samples(sample_key)
    @sample_labels[sample.id] = sample_key
    run = RubyLLM::Evals::Run.create!(
      prompt: prompt,
      active_job_id: "test-#{SecureRandom.hex(4)}",
      started_at: Time.current
    )
    @runs << run

    if prompt.provider == "ruby"
      with_eval_recording(only_if: -> { ENV["RECORD_EVALS"] }, prompt_label: prompt_key.to_s) do
        RubyLLM::Evals::ExecuteSampleJob.perform_now(run_id: run.id, sample_id: sample.id)
      end
    else
      with_eval_cassette(sample_key.to_s, prompt_label: prompt_key.to_s) do
        RubyLLM::Evals::ExecuteSampleJob.perform_now(run_id: run.id, sample_id: sample.id)
      end
    end

    execution = run.prompt_executions.find_by!(sample: sample)
    assert execution.passed, "Sample #{sample_key} should pass (got: #{execution.message.inspect})"
  end

  def with_eval_cassette(name, prompt_label: @prompt_label)
    use_cassette(name, record: ENV["RECORD_EVALS"] ? :all : :new_episodes) do |cassette|
      with_eval_recording(only_if: cassette.new_recorded_interactions.method(:any?), prompt_label:) { yield }
    end
  end

  def with_eval_recording(only_if: -> { true }, prompt_label: nil)
    yield
    if only_if.call && @runs&.any? { |r| r.prompt_executions.any? }
      EvalFixtureWriter.append(self.class.eval_fixtures_path, @runs,
        sample_labels: @sample_labels, prompt_label:)
    end
  end
end
