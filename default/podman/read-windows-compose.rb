# Read only the descriptor checked by migrate-windows.py. Psych's safe loader
# rejects object construction but normally keeps the last of duplicate keys.
require "json"
require "psych"

source = STDIN.read
stream = Psych.parse_stream(source)
abort unless stream.children.one?
stream.each do |node|
  next if node.stream? || node.document?
  abort if node.tag || node.anchor || node.alias?
  next unless node.mapping?

  keys = {}
  node.children.each_slice(2) do |key, _|
    abort unless key.scalar? && key.value.match?(/\A[A-Za-z_]+\z/)
    abort if keys.key?(key.value)
    keys[key.value] = true
  end
end

puts JSON.generate(Psych.safe_load(source, aliases: false))
