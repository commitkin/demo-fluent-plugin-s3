# Register before test-unit so this runs after its at_exit suite.
at_exit do
  features = $LOADED_FEATURES.dup
  yajl_defined = Object.const_defined?(:Yajl, false)
  require "digest"
  gem = Gem.loaded_specs.fetch("fluentd")
  puts RUBY_DESCRIPTION
  puts "Bundler #{Bundler::VERSION}, #{gem.full_name}, #{Gem.loaded_specs.fetch("json").full_name}, #{Gem.loaded_specs.fetch("test-unit").full_name}"
  puts "installed #{Gem.loaded_specs.fetch("yajl-ruby").full_gem_path}, Yajl defined=#{yajl_defined}, features=#{features.grep(%r{/yajl[./]}).inspect}"
  files = features.grep(%r{/fluent/})
  %w[fluent/load.rb fluent/config/literal_parser.rb fluent/compat/exec_util.rb fluent/plugin/in_forward.rb fluent/plugin/in_unix.rb fluent/plugin/parser_json.rb fluent/version.rb fluent/test.rb plugin/in_s3.rb].each do |suffix|
    file = files.find { |path| path.end_with?("/#{suffix}") }
    unless file
      puts "Not loaded: #{suffix}"
      next
    end
    puts "#{Digest::SHA256.file(file)}  #{file}"
  end
  code = files.select { |file| file.start_with?(gem.full_gem_path + "/") }
  puts "Fluentd loaded #{code.size} files, tree SHA256=#{Digest::SHA256.hexdigest(code.sort.map { |file| file.delete_prefix(gem.full_gem_path) + " " + Digest::SHA256.file(file).hexdigest }.join("\n"))}"
  puts "test SHA256=#{Digest::SHA256.file("test/test_in_s3.rb")}"
  if File.file?("/inputs/change.gem")
    puts "gem build epoch=#{File.binread("/inputs/change.gem", 12, 136).to_i(8)}"
  end
end
