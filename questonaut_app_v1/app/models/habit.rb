class Habit < ApplicationRecord
  belongs_to :user
  has_many :habit_completions, dependent: :destroy

  enum :category, { health: 0, productivity: 1, learning: 2, fitness: 3 }
  enum :difficulty, { easy: 0, medium: 1, hard: 2 }
  enum :frequency, { daily: 0, weekly: 1 }

  validates :name, presence: true
  validates :category, :difficulty, :frequency, presence: true

  def xp_value
    return 50 if easy?
    return 100 if medium?
    200
  end

  def completed_today?(today = Date.current)
    habit_completions.exists?(completed_on: today, successful: true)
  end

  def failed_today?(today = Date.current)
    habit_completions.exists?(completed_on: today, successful: false)
  end

  def completed_in_week?(today = Date.current)
    week_range = today.beginning_of_week..today.end_of_week
    habit_completions.exists?(completed_on: week_range, successful: true)
  end

  def mark_complete!(today = Date.current)
    return false if daily? && completed_today?(today)
    return false if weekly? && completed_in_week?(today)

    transaction do
      completion = habit_completions.find_or_initialize_by(completed_on: today)
      completion.successful = true
      completion.save!

      if daily?
        if last_completed_at.present? && last_completed_at.to_date == today - 1
          self.streak += 1
        else
          self.streak = 1
        end
      else
        if last_completed_at.present? && last_completed_at.to_date >= today - 7
          self.streak += 1
        else
          self.streak = 1
        end
      end

      self.last_completed_at = today
      save!
    end

    true
  end

  def mark_failed!(today = Date.current)
    transaction do
      completion = habit_completions.find_or_initialize_by(completed_on: today)
      completion.successful = false
      completion.save!

      self.streak = 0
      save!
    end
  end

  def category_label
    ApplicationController.helpers.category_label(category)
  end

  def category_icon
    ApplicationController.helpers.category_icon(category)
  end

  def difficulty_label
    ApplicationController.helpers.difficulty_label(difficulty)
  end

  def frequency_label
    ApplicationController.helpers.frequency_label(frequency)
  end
end


