# frozen_string_literal: true

module Components
  class Layout < Phlex::HTML
    def initialize(site, title)
      @site = site
      @title_text = title
    end

    def view_template
      doctype

      html do
        head do
          meta charset: "utf-8"
          meta name: "viewport", content: "width=device-width, initial-scale=1"
          link rel: "preload", href: "/static/roboto_slab_regular.ttf", as: "font", crossorigin: true
          link rel: "preload", href: "/static/fira_code_regular.ttf", as: "font", crossorigin: true
          link rel: "icon", href: "/static/favicon.svg", type: "image/svg+xml"
          link rel: "stylesheet", href: "/static/main.css"
          title { "#{title_text} | #{site[:info][:name]}" }
        end

        body do
          nav do
            div class: "nav-items" do
              a(href: "/") { site[:info][:name] }
              site[:info][:links].each do |link|
                a(href: link[:link]) { link[:name] }
              end
            end
            div class: "nav-line"
          end

          main { yield }
        end
      end
    end

    private

    attr_reader :site, :title_text
  end
end
