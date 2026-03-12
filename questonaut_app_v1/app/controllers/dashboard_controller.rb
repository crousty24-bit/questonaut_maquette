class DashboardController < ApplicationController
  before_action :authenticate_user!, except: :landing

  def landing
  end

  def show
    load_dashboard
  end

  def stats
    @user = current_user
    @today = Date.current
    @weekly_labels = weekly_labels(@today)
    @weekly_data = weekly_completion_data(@user, @today)
    @category_data = category_breakdown(@user)
    @stats = stats_summary(@user)
    @top_habits = @user.habits.order(streak: :desc).limit(6)
  end

  private

  def load_dashboard
    @user = current_user
    @today = Date.current
    @habits = @user.habits.where(archived: false).order(:created_at)
    @completed_today = @habits.count { |habit| habit.completed_today?(@today) }

    @weekly_labels = weekly_labels(@today)
    @weekly_data = weekly_completion_data(@user, @today)
    @category_data = category_breakdown(@user)
  end

  def weekly_labels(today)
    (0..6).map { |offset| I18n.l(today - (6 - offset), format: '%a') }
  end

  def weekly_completion_data(user, today)
    range = (today - 6)..today
    completions = HabitCompletion
      .joins(:habit)
      .where(habits: { user_id: user.id })
      .where(completed_on: range, successful: true)
      .group(:completed_on)
      .count

    range.map { |date| completions[date] || 0 }
  end

  def category_breakdown(user)
    categories = Habit.categories.keys
    counts = user.habits.where(archived: false).group(:category).count
    categories.map { |key| counts[key] || 0 }
  end

  def stats_summary(user)
    total_days = (user.created_at.to_date..Date.current).count
    active_habits = user.habits.where(archived: false).count
    total_completions = HabitCompletion
      .joins(:habit)
      .where(habits: { user_id: user.id }, successful: true)
      .count
    possible = active_habits * total_days
    rate = possible.zero? ? 0 : ((total_completions.to_f / possible) * 100).round

    {
      success_rate: rate,
      total_days: total_days,
      best_streak: user.habits.maximum(:streak) || 0,
      badges: badge_count(user)
    }
  end

  def badge_count(user)
    count = 0
    count += 1 if user.habits.exists?
    count += 1 if user.habits.maximum(:streak).to_i >= 7
    count += 1 if user.habits.maximum(:streak).to_i >= 30
    count += 1 if user.level >= 10

    fitness = HabitCompletion
      .joins(:habit)
      .where(habits: { user_id: user.id, category: Habit.categories[:fitness] }, successful: true)
      .count
    learning = HabitCompletion
      .joins(:habit)
      .where(habits: { user_id: user.id, category: Habit.categories[:learning] }, successful: true)
      .count

    count += 1 if fitness >= 100
    count += 1 if learning >= 50
    count
  end
end
