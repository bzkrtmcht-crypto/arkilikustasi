class PagesController < ApplicationController
  def home; end
  def services; end
  def gallery; end
  def about; end

  def sitemap
    @pages = [
      { loc: "https://arkilikustasi.com/",          priority: "1.0", changefreq: "monthly" },
      { loc: "https://arkilikustasi.com/hizmetler", priority: "0.9", changefreq: "monthly" },
      { loc: "https://arkilikustasi.com/galeri",    priority: "0.8", changefreq: "weekly"  },
      { loc: "https://arkilikustasi.com/hakkimda",  priority: "0.7", changefreq: "monthly" }
    ]
    respond_to { |f| f.xml { render layout: false } }
  end
end
