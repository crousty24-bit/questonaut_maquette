# encoding: UTF-8
# frozen_string_literal: true

module ApplicationHelper
  def category_label(category)
    {
      "health" => "Health",
      "productivity" => "Productivity",
      "learning" => "Learning",
      "fitness" => "Fitness"
    }[category.to_s] || category.to_s.capitalize
  end

  def category_icon(category)
    {
      "health" => "❤️",
      "productivity" => "⚡",
      "learning" => "📚",
      "fitness" => "💪"
    }[category.to_s] || "🎯"
  end

  def difficulty_label(difficulty)
    {
      "easy" => "Easy",
      "medium" => "Medium",
      "hard" => "Hard"
    }[difficulty.to_s] || difficulty.to_s.capitalize
  end

  def frequency_label(frequency)
    {
      "daily" => "Daily",
      "weekly" => "Weekly"
    }[frequency.to_s] || frequency.to_s.capitalize
  end
end
