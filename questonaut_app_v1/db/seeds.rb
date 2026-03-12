# encoding: UTF-8
# frozen_string_literal: true

HabitCompletion.destroy_all
Habit.destroy_all
User.destroy_all

user = User.create!(
  name: "Commander",
  email: "commander@questonaut.local",
  password: "password123",
  password_confirmation: "password123",
  level: 5,
  xp: 2450,
  next_level_xp: 3000
)

habits = [
  {
    name: "Morning Run 5km",
    description: "Run before 8am",
    category: :fitness,
    difficulty: :hard,
    frequency: :daily,
    streak: 12,
    last_completed_at: Date.current - 1
  },
  {
    name: "Meditation 15min",
    description: "Morning mindfulness",
    category: :health,
    difficulty: :easy,
    frequency: :daily,
    streak: 45,
    last_completed_at: Date.current - 1
  },
  {
    name: "Reading 30min",
    description: "Professional book",
    category: :learning,
    difficulty: :medium,
    frequency: :daily,
    streak: 8,
    last_completed_at: Date.current - 1
  },
  {
    name: "Drink 2L of water",
    description: "Optimal hydration",
    category: :health,
    difficulty: :easy,
    frequency: :daily,
    streak: 3,
    last_completed_at: Date.current - 2
  },
  {
    name: "Deep Work 2h",
    description: "No interruptions",
    category: :productivity,
    difficulty: :hard,
    frequency: :daily,
    streak: 15,
    last_completed_at: Date.current - 1
  },
  {
    name: "Weekly Review",
    description: "Review goals and progress",
    category: :productivity,
    difficulty: :medium,
    frequency: :weekly,
    streak: 4,
    last_completed_at: Date.current - 7
  }
]

habits.each do |attrs|
  habit = user.habits.create!(attrs)
  if habit.last_completed_at.present?
    HabitCompletion.create!(
      habit: habit,
      completed_on: habit.last_completed_at.to_date,
      successful: true
    )
  end
end
