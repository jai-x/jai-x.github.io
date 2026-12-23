# frozen_string_literal: true

module Pages
  class PostPage < ApplicationPage
    def initialize(site, post)
      super(site)
      @post = post
    end

    def path
      "posts/#{post.slug}.html"
    end

    def view_template
      render Layout.new(site, post.title) do
        render Markdown.new(post.markdown)
      end
    end

    private

    attr_reader :post
  end
end
