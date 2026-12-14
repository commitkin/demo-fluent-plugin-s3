# Fluentd and fluent-plugin-s3

[Commitkin](https://www.commitkin.com) historical replay for maintainers. The [producer](https://github.com/commitkin/demo-fluentd) packages fluent/fluentd at 99c7074fcdcc05b89328516881564ef8d0a3dba0 and its child e4b162d6b984024e2966558e7db95733949bcc96 (July 7, PR 5383). Both declare 1.19.0. Only .github was left out of each source tree.

This repository carries lib, test, VERSION, AUTHORS, README and the gemspec from fluent/fluent-plugin-s3 at 87f9eab02258826fedf7037c3245c6505d57e881. The original project README describes the upstream plugin. These demos are independent of both projects.

The app had no committed lockfile. The replay Gemfile spells out its gemspec requirements for an archive without Git, pins json 3.1.0 and test-unit 3.7.8 as in the October CI job, and adds Minitest for reporting. Bundler 2.6.9 on Ruby 3.4.8 x86_64 Linux locked the published 1.20.0 for preparation. Commitkin replaces it with each actual packaged build in isolation. Both include yajl-ruby 1.4.4 in the bundle. Neither test command preloads it.

Run `bundle exec rake test` inside the prepared runner. One Minitest check runs test-unit in a separate Ruby process, prints its output and checks the five-case count and exit status. Only test_decompression_size_limit in test/test_in_s3.rb runs. It creates local data and stubs S3 and SQS. Test containers have no network. An exit hook reports the loaded files and Yajl state after test-unit finishes.

For the separate control, apply demo/fix.patch with patch -p1 to a fresh consumer snapshot and repeat with the same candidate gem. This is the complete one-line test change from 4fee58b6d488e6296da4b3f8ff9e97ab5f86c0b5 in fluent-plugin-s3 PR 491. It only changes how a stub message is encoded.
