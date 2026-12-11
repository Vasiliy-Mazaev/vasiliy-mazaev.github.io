require "cgi"
require "pathname"
require "uri"

# Keep Obsidian's relative image URLs valid beside each rendered post.
Jekyll::Hooks.register :site, :post_write do |site|
  site.posts.docs.select(&:write?).each do |post|
    source_dir = Pathname.new(post.path).dirname.realpath
    output_dir = Pathname.new(post.destination(site.dest)).dirname
    sources = post.output.to_s.scan(/<img\b[^>]*?\ssrc="([^"]+)"/i).flatten

    sources.uniq.each do |src|
      path = URI::DEFAULT_PARSER.unescape(CGI.unescapeHTML(src).split(/[?#]/, 2).first.to_s)
      next unless path.start_with?("images/") && !path.split("/").include?("..")

      source = source_dir.join(path)
      next unless source.file? && source.realpath.to_s.start_with?(source_dir.to_s + "/")

      target = output_dir.join(path)
      FileUtils.mkdir_p(target.dirname)
      FileUtils.copy_file(source, target)
    end
  end
end
