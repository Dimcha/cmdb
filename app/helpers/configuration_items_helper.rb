require "set"

module ConfigurationItemsHelper
  def dependency_tree(ci, visited = Set.new)
    visited ||= Set.new
    return if visited.include?(ci.id)

    visited << ci.id

    content_tag(:ul) do
      ci.targets.map do |child|
        content_tag(:li) do
          link_to(child.name, configuration_item_path(child)) +
            dependency_tree(child, visited).to_s
        end
      end.join.html_safe
    end
  end

  def reverse_dependency_tree(ci, visited = Set.new)
    visited ||= Set.new
    return if visited.include?(ci.id)

    visited << ci.id

    content_tag(:ul) do
      ci.sources.map do |parent|
        content_tag(:li) do
          link_to(parent.name, configuration_item_path(parent)) +
            reverse_dependency_tree(parent, visited).to_s
        end
      end.join.html_safe
    end
  end

end
