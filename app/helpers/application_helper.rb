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
end
