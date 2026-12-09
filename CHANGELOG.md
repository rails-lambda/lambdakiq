# Keep A Changelog!

See this http://keepachangelog.com link for information on how we want this formatted.

## Unreleased

### Fixed

- FIFO queues no longer drop ActiveJob `retry_on` retries. A job re-enqueued after it has run reused its job id as the `message_deduplication_id`, so SQS discarded it as a duplicate within the 5 minute deduplication window and the retry never ran. Retries now run, and like any re-enqueued message they join the back of their FIFO message group, so a retry can run after newer jobs in the same group.

## v2.4.0

### Added

- `message_group_id` option for `lambdakiq_options` to customize the FIFO message group id per job.

### Fixed

- Preserve FIFO order within a batch: jobs behind a failed or delayed job of the same message group are skipped and returned to the queue.

### Changed

- Update to Ruby 3.4.4 and Bundler 4.
- Update all gems, including Rails 6.1 → 8.1 and aws-sdk-sqs 1.35 → 1.116.
- Fix duplicate `JobName` key in CloudWatch metrics output (would raise an error in json 3.0).
- Modernize CI to use `ruby/setup-ruby` directly on `ubuntu-24.04`.
- Add `release.yml` workflow for trusted publishing to RubyGems.org.
- Fix error logging for failed `async: true` enqueues, which raised a `NameError` and was silently lost.

## v2.3.0

### Added

Support `enqueue_after_transaction_commit?` for rails 7.2.

## v2.2.0

### Added

- Simple `Lambdakiq.cmd` to be used with `ImageConfig.Command`. 

## v2.1.0

#### Fixed

- Ensure failed messages go to DLQ. Fixes #30. Fixes #31. Thanks @thenano

## v2.0.2

#### Fixed

- Rails 5.1 oddities for class attribute default not set.

## v2.0.1

#### Fixed

- Rails 5.1 oddities for class attribute default not set.

## v2.0.0

#### Changed

- Leverage new `ReportBatchItemFailures` feature of SQS.

## v1.0.2, v1.0.3, v1.0.4

#### Fixed

- Rails v5.2 compatibility. Metrics logging is are safe for non-Lambdakiq jobs

## v1.0.0

#### Added

- Initial release.
