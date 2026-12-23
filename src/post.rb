# frozen_string_literal: true

class Post
  def self.all(drafts: false)
    posts = Dir[Website::ROOT.join("content", "posts", "*.md")].map { |path| new(path) }
    posts = posts.reject(&:draft?) unless drafts
    posts.sort.reverse
  end

  attr_reader :markdown

  def initialize(md_path)
    @markdown = File.read(md_path)
  end

  def title
    @title ||= begin
      title = markdown.lines[0].gsub("#", "").strip.downcase
      draft? ? "[DRAFT] #{title}" : title
    end
  end

  def date
    @date ||= Date.parse(markdown.lines[1].gsub("*", "").strip)
  end

  def draft?
    markdown.lines[2].strip == "draft"
  end

  def slug
    @slug ||= title.parameterize
  end

  # Sort comparison by date
  def <=>(other)
    date <=> other.date
  end
end
