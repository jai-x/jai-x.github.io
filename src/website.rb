# frozen_string_literal: true

class Website
  ROOT = Pathname.new(__dir__).parent
  WEB_ROOT = ROOT.join("www")
  WATCHED_FILES = ["src/**/*.rb", "posts/*.md", "projects.md", "ideas.md"]
                  .map { |glob| ROOT.join(glob).to_s }
                  .freeze
  PORT = 8001

  def initialize(drafts: false)
    @drafts = drafts
  end

  def generate
    pages.each { |page| writer.write page }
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
    Dir[ROOT.join("posts", "*.md")]
      .map { |src| Post.new(src) }
      .sort
      .reverse
  end

  def writer
    @writer ||= PageWriter.new(prefix: WEB_ROOT.to_s)
  end
end
