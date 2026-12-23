# frozen_string_literal: true

module Components
  class Projects < Phlex::HTML
    def view_template
      render Markdown.new(projects)
    end

    private

    def projects
      @projects ||= File.read(Website::ROOT.join("content", "projects.md"))
    end
  end
end
