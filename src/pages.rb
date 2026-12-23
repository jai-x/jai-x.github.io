# frozen_string_literal: true

module Pages
  def self.all(site, drafts:)
    posts = Post.all(drafts: drafts)

    [
      NotFoundPage.new(site),
      HomePage.new(site, posts),
      *posts.map { |post| PostPage.new(site, post) },
    ]
  end
end
