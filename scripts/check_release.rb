# frozen_string_literal: true

require "cgi"
require "fileutils"
require "json"
require "open3"

REPO = "ggx071629-sys/skill-bazaar"
PROFILE = "https://github.com/ggx071629-sys"

def git(*args)
  output, status = Open3.capture2("git", *args)
  abort "Git failed: #{args.first}" unless status.success?
  output
end

def skills_at(sha)
  git("ls-tree", "-rz", "--name-only", sha).split("\0")
    .grep(%r{\A[^/]+/SKILL\.md\z}).map { |path| File.dirname(path) }
end

def changed_skills(base, head)
  paths = git("diff", "--name-only", "--no-renames", "-z", base, head).split("\0")
  names = paths.map { |path| path.split("/").first }.uniq
  current = skills_at(head)
  names & current
end

def install(names, base, head)
  project = File.expand_path("tmp/release-#{base[0, 12]}-#{head[0, 12]}")
  abort "Unsafe temporary path" if File.symlink?("tmp") || File.symlink?(project)
  if Dir.exist?(project) && !Dir.empty?(project)
    puts "Rechecking existing install in #{project}"
  else
    FileUtils.mkdir_p(project)
    env = { "GIT_CEILING_DIRECTORIES" => File.dirname(project), "CODEX_HOME" => "#{project}/.codex" }
    selection = names.flat_map { |name| ["--skill", name] }
    ok = system(env, "npx", "--yes", "skills@1.11.0", "add", REPO, *selection,
                "-a", "codex", "-y", chdir: project)
    abort "Install failed in #{project}" unless ok
  end
  verify_install(project, names, head)
end

def verify_install(project, names, head)
  lock = JSON.parse(File.read("#{project}/skills-lock.json")).fetch("skills")
  root = "#{project}/.agents/skills"
  abort "Unexpected skill selection" unless lock.keys.sort == names.sort && Dir.children(root).sort == names.sort
  names.each do |name|
    entry = lock.fetch(name)
    unless entry.values_at("sourceType", "source", "commit", "skillPath") ==
           ["github", REPO, head, "#{name}/SKILL.md"]
      abort "Wrong source or commit for #{name}"
    end

    expected = git("ls-tree", "-rz", "--name-only", head, "--", name).split("\0")
    actual = Dir.glob("#{name}/**/*", File::FNM_DOTMATCH, base: root)
    actual.reject! { |path| File.directory?("#{root}/#{path}") }
    abort "File list differs for #{name}" unless actual.sort == expected.sort
    expected.each do |path|
      file = "#{root}/#{path}"
      abort "Unexpected link: #{path}" unless File.realpath(file) == file
      abort "Content differs: #{path}" unless File.binread(file) == git("show", "#{head}:#{path}").b
    end
    puts "INSTALL OK #{name} (#{expected.size} files)"
  end
end

def fetch(url)
  body, status = Open3.capture2("curl", "-q", "-sSL", "--proto", "=https", "--max-time", "15",
                               "-w", "%{http_code}", url)
  raise "request failed" unless status.success?
  code = body.slice!(-3, 3)
  raise "HTTP #{code}" unless code == "200"
  body
end

def market(name, head)
  url = "https://skills.sh/#{REPO}/#{name}"
  page = fetch(url).gsub(%r{<(script|style|template|noscript)\b[^>]*>.*?</\1>}im, "")
  text = CGI.unescapeHTML(page.gsub(/<[^>]+>/, " ")).split.join(" ")
  unless text.include?("SKILL.md") && text.include?(name)
    raise "missing listing or unrecognized page"
  end
  code = page[%r{<code\b[^>]*>(.*?)</code>}im, 1]
  command = code.to_s.gsub(/<[^>]+>/, "").sub(/\A\s*\$?\s*/, "").split.join(" ")
  unless [REPO, "https://github.com/#{REPO}"].any? { |source| command == "npx skills add #{source} --skill #{name}" }
    raise "check installation command"
  end

  credit = page.match?(%r{Created by\s*<a\b[^>]*\shref="#{Regexp.escape(PROFILE)}/?"[^>]*>逆熵</a>}i)
  # The public download exposes the full manifest even when the page folds its tail.
  files = JSON.parse(fetch("https://skills.sh/api/download/#{REPO}/#{name}")).fetch("files")
  raise "unexpected snapshot" unless files.is_a?(Array)
  manifest = files.find { |file| file["path"] == "SKILL.md" }
  raise "missing manifest" unless manifest && manifest["contents"].is_a?(String)

  byline = credit ? "linked" : "not confirmed"
  if manifest["contents"] != git("show", "#{head}:#{name}/SKILL.md")
    puts "PENDING #{url} listing and command OK, snapshot differs, byline #{byline}"
    return false
  end
  raise "snapshot current, check byline and link (expand Show more if present)" unless credit
  puts "MARKET OK #{url} listing, command, snapshot and byline"
  true
rescue JSON::ParserError, KeyError, TypeError
  warn "UNVERIFIED #{url} unreadable download response"
  false
rescue StandardError => e
  warn "UNVERIFIED #{url} #{e.message}"
  false
end

def check_listings(names, head, pending, now = Time.now.to_i)
  status = 0
  names.each do |name|
    previous = pending.delete(name)
    next if market(name, head)

    # A new manifest starts a new wait. Unrelated pushes must not reset the clock.
    blob = git("rev-parse", "#{head}:#{name}/SKILL.md").strip
    since = previous && previous["blob"] == blob ? previous.fetch("since") : now
    if now - since >= 72 * 3600
      warn "::error::Skills.sh still unconfirmed after 72 hours for #{name}. Review the listing manually."
      status = 1
    else
      pending[name] = { "blob" => blob, "since" => since }
      status = 2 if status.zero?
    end
  end
  status
end

def verify_main(head)
  remote = git("ls-remote", "--symref", "https://github.com/#{REPO}.git", "HEAD", "refs/heads/main")
  refs = remote.lines.map(&:chomp)
  unless refs.include?("ref: refs/heads/main\tHEAD") && refs.include?("#{head}\trefs/heads/main")
    abort "Remote main or default branch differs, expected #{head}"
  end
  puts "GITHUB OK #{REPO} main #{head}"
end

def run(args)
  market_only = args.delete("--market-only")
  dir = ENV["MARKET_DIR"]
  retry_pending = market_only && args.empty? && !dir.nil?
  abort "Usage: ruby scripts/check_release.rb BASE_SHA [--market-only]" unless
    retry_pending || (args.size == 1 && args.first.match?(/\A[0-9a-f]{7,40}\z/i))

  previous = File.join(dir, "previous.json") if dir
  saved = previous && File.file?(previous) ? JSON.parse(File.read(previous)) : {}
  head = git("rev-parse", "HEAD").strip
  current = skills_at(head)
  pending = saved.select { |name, _| current.include?(name) }
  removed = []
  if retry_pending
    names = pending.keys
  else
    base = git("rev-parse", "--verify", "#{args.first}^{commit}").strip
    abort "Expected the pre-push main SHA" unless base != head && git("merge-base", base, head).strip == base
    removed = skills_at(base) - current
    names = changed_skills(base, head)
  end
  verify_main(head) unless retry_pending && names.empty?
  removed.each { |name| puts "REVIEW removed listing: https://skills.sh/#{REPO}/#{name}" }
  abort "Invalid skill name" unless names.all? { |name| name.match?(/\A[a-z0-9][a-z0-9-]*\z/) }
  if names.empty?
    puts retry_pending ? "SKIP no pending Skills.sh listings" : "SKIP no changed skills to install or inspect"
  elsif market_only
    puts "SKIP install (--market-only)"
  else
    install(names, base, head)
  end
  status = check_listings(names, head, pending)
  if dir && pending != saved
    File.write(File.join(dir, "pending.json"), JSON.generate(pending))
  end
  status.zero? && !removed.empty? ? 2 : status
end

if $PROGRAM_NAME == __FILE__
  Dir.chdir(File.expand_path("..", __dir__))
  begin
    exit run(ARGV)
  rescue SystemCallError, JSON::ParserError, KeyError => e
    abort "Verification failed: #{e.message}"
  end
end
