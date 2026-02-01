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

  def active_nav_class(path)
    if controller_name == "urls" && action_name == "create"
      return path == root_path ? "navbar__link--active" : ""
    end

    return "navbar__link--active" if current_page?(path)

    ""
  end

  def active_page_path
    if controller_name == "urls" && action_name == "create"
      return root_path
    end

    request.path
  end
end
