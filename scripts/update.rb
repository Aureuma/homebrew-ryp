# typed: strict
# frozen_string_literal: true

# Points Formula/ryp.rb at a published release: brew ruby -- scripts/update.rb X.Y.Z
require "open-uri"

version = ARGV.fetch(0)
abort "expected a bare version such as 0.9.0" unless version.match?(/\A\d+\.\d+\.\d+\z/)

url = "https://github.com/Aureuma/ryp/releases/download/v#{version}/checksums.txt"
sums = URI.parse(url).open.read.lines.to_h { |line| line.split.reverse }

path = File.expand_path("../Formula/ryp.rb", __dir__)
formula = File.read(path)
formula.gsub!(%r{/v\d+\.\d+\.\d+/ryp_\d+\.\d+\.\d+_}, "/v#{version}/ryp_#{version}_")
%w[darwin_arm64 darwin_amd64 linux_arm64 linux_amd64].each do |platform|
  sum = sums.fetch("ryp_#{version}_#{platform}.tar.gz")
  abort "bad checksum for #{platform}" unless sum.match?(/\A\h{64}\z/)
  formula.sub!(/(_#{platform}\.tar\.gz"\n\s+sha256 ")\h{64}/, "\\1#{sum}") || abort("no stanza for #{platform}")
end
if formula == File.read(path)
  puts "Formula/ryp.rb already installs #{version}"
  exit
end
File.write(path, formula)

tap_version = File.expand_path("../VERSION", __dir__)
File.write(tap_version, File.read(tap_version).sub(/\d+$/) { |patch| (patch.to_i + 1).to_s })
puts "Formula/ryp.rb now installs #{version}"
