# frozen_string_literal: true

require "pathname"
require "yaml"

Dir.chdir(File.expand_path("..", __dir__))
paths = IO.popen(%w[git ls-files -z --cached --others --exclude-standard], &:read).split("\0")
abort "Cannot list repository files" unless $?.success?
files = paths.select { |path| File.file?(path) && !File.symlink?(path) }
skills = files.grep(%r{\A[^/]+/SKILL\.md\z}).map { |path| File.dirname(path) }.sort
abort "No top-level skills found" if skills.empty?

errors = []
read = lambda do |path|
  if files.include?(path)
    File.read(path, encoding: "UTF-8")
  else
    errors << "#{path}: missing, ignored or symlinked"
    ""
  end
end

license = read.call("LICENSE")
skills.each do |name|
  manifest = "#{name}/SKILL.md"
  header, body = read.call(manifest).scan(/\A---\r?\n(.*?)^---\r?\n(.*)\z/m).first
  errors << "#{manifest}: expected front matter and instructions" if body.to_s.strip.empty?
  begin
    metadata = YAML.safe_load(header.to_s)
    unless metadata.is_a?(Hash) && metadata["name"] == name && metadata["license"] == "MIT" &&
           metadata["description"].is_a?(String) && !metadata["description"].strip.empty?
      errors << "#{manifest}: check name, description and MIT license"
    end
  rescue Psych::Exception
    errors << "#{manifest}: invalid YAML front matter"
  end

  unless read.call("#{name}/LICENSE") == license
    errors << "#{name}/LICENSE: differs from root LICENSE"
  end
  guide = read.call("#{name}/README.md")
  install = "npx skills add ggx071629-sys/skill-bazaar --skill #{name}"
  errors << "#{name}/README.md: missing install command" unless guide.lines.any? { |line| line.strip == install }
end

%w[README.md README.en.md].each do |path|
  index = read.call(path)
  listed = index.scan(/^\| .*?\]\(\.\/([^\/]+)\/README\.md\)/).flatten.sort
  errors << "#{path}: list each skill once in the table" unless listed == skills
  count = skills.size
  unless index.include?("[#{count} skills](https://img.shields.io/badge/skills-#{count}-")
    errors << "#{path}: expected a badge for #{count} skills"
  end
end

# Check the inline links and images used here. Skip external URLs and anchors.
files.grep(/\.md$/).each do |path|
  doc = read.call(path)
  doc.scan(/\]\(([^\s)]+)\)/).flatten.each do |url|
    next if url.match?(%r{\A(?:[a-z]+:|//|[?#])}i)

    target = Pathname(path).dirname.join(url.split(/[?#]/).first).cleanpath.to_s
    errors << "#{path}: missing link target #{target}" unless files.include?(target)
    if path.end_with?("/SKILL.md") && !target.start_with?(File.dirname(path) + "/")
      errors << "#{path}: reference outside skill directory"
    end
  end
end

abort errors.join("\n") unless errors.empty?
puts "OK: #{skills.size} skills, both indexes and local Markdown links"
