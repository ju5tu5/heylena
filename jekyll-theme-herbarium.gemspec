# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "jekyll-theme-herbarium"
  spec.version       = "0.1.0"
  spec.authors       = ["Justus"]
  spec.summary       = "A quiet Jekyll theme for writing, with botanical plates."
  spec.homepage      = "https://github.com/YOUR-USERNAME/jekyll-theme-herbarium"
  spec.license       = "MIT"

  spec.files = Dir.glob("{_layouts,_includes,assets}/**/*", File::FNM_DOTMATCH)
                  .reject { |f| File.directory?(f) } + %w[LICENSE README.md]

  spec.add_runtime_dependency "jekyll", ">= 3.9", "< 5.0"
  spec.add_runtime_dependency "jekyll-feed", "~> 0.15"
  spec.add_runtime_dependency "jekyll-seo-tag", "~> 2.8"
  spec.add_runtime_dependency "jekyll-sitemap", "~> 1.4"
end
