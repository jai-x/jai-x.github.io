# frozen_string_literal: true

require "fileutils"

class Website
  ROOT = Pathname.new(__dir__).parent
  PUBLIC_DIR = ROOT.join("public")
  WEB_ROOT = ROOT.join("www")
  WATCHED_FILES = ["src/**/*.rb", "public/**/*", "content/**/*"]
                  .map { |glob| ROOT.join(glob).to_s }
                  .freeze
  PORT = 8001

  def initialize(drafts: false)
    @drafts = drafts
  end

  def generate
    FileUtils.rm_rf(WEB_ROOT)
    FileUtils.cp_r(PUBLIC_DIR, WEB_ROOT)
    puts "✅ Copied public/ to www/"

    pages.each { |page| write(page) }
  end

  def serve
    server = WEBrick::HTTPServer.new(Port: PORT, DocumentRoot: WEB_ROOT.to_s)
    trap("INT") { server.shutdown }
    puts "🚀 Serving on http://localhost:#{PORT}"
    server.start
  end

  private

  def pages
    posts = @drafts ? all_posts : all_posts.reject(&:draft?)

    [
      Pages::NotFoundPage.new,
      Pages::HomePage.new(posts),
      *posts.map { |post| Pages::PostPage.new(post) },
    ]
  end

  def all_posts
    Dir[ROOT.join("content", "posts", "*.md")]
      .map { |src| Post.new(src) }
      .sort
      .reverse
  end

  def write(page)
    path = WEB_ROOT.join(page.path)
    FileUtils.mkdir_p(path.dirname)
    File.write(path, page.call)
    puts "✅ Generated #{path.relative_path_from(ROOT)}"
  end
end
