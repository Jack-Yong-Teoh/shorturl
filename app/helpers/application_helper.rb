module ApplicationHelper
  def embedded_svg(filename, options = {})
    file_path = Rails.root.join("app/assets/images", filename)
    if File.exist?(file_path)
      file = File.read(file_path)
      file.html_safe
    else
      "(SVG #{filename} not found)"
    end
  end
end
