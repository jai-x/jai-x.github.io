# frozen_string_literal: true

module Components
  class HomeSection < Phlex::HTML
    def initialize(title)
      @title = title
    end

    def view_template
      section class: "home-section" do
        h2 { @title }
        yield
        hr
      end
    end
  end
end
