class HabitCompletion < ApplicationRecord
  belongs_to :habit

  validates :completed_on, presence: true
  validates :habit_id, uniqueness: { scope: :completed_on }
end
