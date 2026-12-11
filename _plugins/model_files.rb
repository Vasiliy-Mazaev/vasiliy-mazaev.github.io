# A model's folder holds its diary and its attachments. Publish them together.
Jekyll::Hooks.register :site, :pre_render do |site|
  models = site.collections.fetch("models")
  published_folders = models.docs.select(&:write?).map { |doc| File.dirname(doc.relative_path) + "/" }.uniq
  models.files.select! do |file|
    published_folders.any? { |folder| file.relative_path.delete_prefix("/").start_with?(folder.delete_prefix("/")) }
  end
end
