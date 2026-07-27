module ApplicationHelper
  def meta_title
    content_for?(:meta_title) ? content_for(:meta_title) : "Tiago Antunes - AI Engineer (Rails, LLM Systems, RAG & Agents)"
  end

  def meta_description
    content_for?(:meta_description) ? content_for(:meta_description) : "AI engineer building production LLM systems on Ruby on Rails and Python - RAG, function-calling agents, MCP servers, and multi-model pipelines. Co-founder of three live AI SaaS products."
  end

  def meta_image
    content_for?(:meta_image) ? content_for(:meta_image) : nil
  end

  def meta_url
    content_for?(:meta_url) ? content_for(:meta_url) : request.original_url
  end

  # Screenshots are shipped as "{slug}-{n}-{what-it-shows}.png", so the filename
  # already describes the view. Turn it into real alt text instead of repeating
  # "<project> screenshot" on every image in the gallery.
  def project_image_alt(project, image)
    detail = project_image_caption(project, image)

    detail.present? ? "#{project.title} — #{detail}" : "#{project.title} screenshot"
  end

  # Just the descriptive part of the filename, for the caption printed under each
  # gallery image ("live floor", "ai access mcp"). Blank when the filename carries
  # no description, so the caller can skip the caption entirely.
  def project_image_caption(project, image)
    File.basename(image.filename.to_s, ".*")
        .delete_prefix(project.slug)
        .sub(/\A-\d+-?/, "")
        .tr("-_", "  ")
        .strip
  end

  # The full technologies string runs to a dozen entries, which crowds out the
  # project name in a listing. Show the leading few and count the rest.
  def project_tech_preview(project, limit: 5)
    techs = project.technologies.to_s.split(",").map(&:strip).reject(&:blank?)
    return [ [], 0 ] if techs.empty?

    [ techs.first(limit), [ techs.size - limit, 0 ].max ]
  end
end
