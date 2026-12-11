require "cgi"
require "uri"

module HomeImages
  def first_post_image(html)
    src = html.to_s[/<img\b[^>]*?\ssrc="([^"]+)"/i, 1]
    CGI.unescapeHTML(src) if src
  end

  def post_image_url(post_url, src)
    URI.join("https://example.invalid", post_url, src).to_s.delete_prefix("https://example.invalid")
  end
end

Liquid::Template.register_filter(HomeImages)
