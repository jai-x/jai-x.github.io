# frozen_string_literal: true

module Components
  class Markdown < Phlex::HTML
    REDCARPET_OPTIONS = {
      tables: true,
      fenced_code_blocks: true,
      footnotes: true,
      autolink: true,
      no_intra_emphasis: true,
    }.freeze

    def initialize(content)
      @content = content
    end

    def view_template
      raw safe(markdown.render(content))
    end

    private

    attr_reader :content

    def markdown
      Redcarpet::Markdown.new(CustomRedcarpetRenderer, REDCARPET_OPTIONS)
    end

    class CustomRedcarpetRenderer < Redcarpet::Render::HTML
      include Rouge::Plugins::Redcarpet

      def block_code(code, lang)
        lang, filename = lang&.split(":")
        parsed = super
        MarkdownCodeBlock.new(parsed, lang, filename).call
      end

      def rouge_formatter(_lexer)
        Rouge::Formatters::HTML.new
      end
    end
  end
end
