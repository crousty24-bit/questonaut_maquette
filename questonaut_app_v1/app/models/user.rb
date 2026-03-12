class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :habits, dependent: :destroy

  validates :name, presence: true
  validates :level, :xp, :next_level_xp, presence: true

  def add_xp(amount)
    self.xp += amount
    leveled_up = false
    while xp >= next_level_xp
      self.xp -= next_level_xp
      self.level += 1
      self.next_level_xp = (next_level_xp * 1.5).floor
      leveled_up = true
    end
    leveled_up
  end

  def xp_progress_percent
    return 0 if next_level_xp.to_i <= 0
    ((xp.to_f / next_level_xp) * 100).round(1)
  end
end
