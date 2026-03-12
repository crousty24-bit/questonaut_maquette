require "rails_helper"

RSpec.describe Habit, type: :model do
  let(:user) do
    User.create!(
      name: "Test User",
      email: "tester@example.com",
      password: "password123",
      level: 1,
      xp: 0,
      next_level_xp: 1000
    )
  end

  def create_habit(overrides = {})
    user.habits.create!({
      name: "Morning Run",
      description: "Run before 8am",
      category: :fitness,
      difficulty: :hard,
      frequency: :daily
    }.merge(overrides))
  end

  it "creates a new mission" do
    habit = create_habit
    expect(habit).to be_persisted
  end

  it "limits frequency to daily or weekly" do
    expect(Habit.frequencies.keys).to match_array(%w[daily weekly])
  end

  it "allows only one category and one difficulty" do
    expect(Habit.categories.keys).to match_array(%w[health productivity learning fitness])
    expect(Habit.difficulties.keys).to match_array(%w[easy medium hard])
  end

  it "prevents a daily mission from being validated more than once per day" do
    habit = create_habit(frequency: :daily)
    today = Date.current

    expect(habit.mark_complete!(today)).to be(true)
    expect(habit.mark_complete!(today)).to be(false)
    expect(habit.habit_completions.where(completed_on: today).count).to eq(1)
  end

  it "prevents a weekly mission from being validated more than once per week" do
    habit = create_habit(frequency: :weekly)
    today = Date.current

    expect(habit.mark_complete!(today)).to be(true)
    expect(habit.mark_complete!(today)).to be(false)
  end

  it "grants xp based on the assigned difficulty" do
    habit = create_habit(difficulty: :medium)

    expect(habit.xp_value).to eq(100)
    expect { user.add_xp(habit.xp_value) }.to change { user.xp }.by(100)
  end

  it "does not penalize xp on failure but resets the streak" do
    habit = create_habit(frequency: :daily)
    today = Date.current

    habit.mark_complete!(today)
    user.add_xp(habit.xp_value)
    starting_xp = user.xp

    habit.mark_failed!(today)

    expect(habit.streak).to eq(0)
    expect(user.xp).to eq(starting_xp)
  end
end
