class HabitsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_habit, only: %i[update destroy toggle_archive complete fail]

  def index
    @user = current_user
    @habits = @user.habits.order(created_at: :desc)
  end

  def create
    @user = current_user
    @habit = @user.habits.new(habit_params)

    if @habit.save
      respond_to do |format|
        format.html { redirect_back fallback_location: dashboard_path, notice: "Mission created successfully." }
        format.turbo_stream do
          flash.now[:notice] = "Mission created successfully."
          @habit_errors = nil
          load_dashboard_data
          load_habits_data
          render "habits/update_all"
        end
        format.json do
          render_payload(
            include_habits: true,
            habit_errors: [],
            toasts: [{ title: "🚀 New Mission Created!", message: "Good luck with your new goal" }]
          )
        end
      end
    else
      respond_to do |format|
        format.html { redirect_back fallback_location: dashboard_path, alert: @habit.errors.full_messages.first }
        format.turbo_stream do
          @habit_errors = @habit.errors.full_messages
          load_dashboard_data
          load_habits_data
          render "habits/update_all"
        end
        format.json do
          render_payload(
            include_habits: true,
            habit_errors: @habit.errors.full_messages,
            status: :unprocessable_entity
          )
        end
      end
    end
  end

  def update
    if @habit.update(habit_params)
      redirect_to habits_path, notice: "Mission updated successfully."
    else
      redirect_to habits_path, alert: @habit.errors.full_messages.first
    end
  end

  def destroy
    @habit.destroy

    respond_to do |format|
      format.html { redirect_to habits_path, notice: "Mission deleted." }
      format.turbo_stream do
        flash.now[:notice] = "Mission deleted."
        load_dashboard_data
        load_habits_data
        render "habits/update_all"
      end
      format.json do
        render_payload(
          include_habits: true,
          habit_errors: [],
          toasts: [{ title: "🗑️ Deleted", message: "Habit deleted" }]
        )
      end
    end
  end

  def toggle_archive
    @habit.update!(archived: !@habit.archived)

    respond_to do |format|
      format.html { redirect_back fallback_location: habits_path, notice: "Status updated." }
      format.turbo_stream do
        flash.now[:notice] = "Status updated."
        load_dashboard_data
        load_habits_data
        render "habits/update_all"
      end
      format.json do
        title = @habit.archived? ? "📦 Archived" : "📤 Unarchived"
        message = @habit.archived? ? "Habit archived successfully" : "Habit restored successfully"
        render_payload(
          include_habits: true,
          habit_errors: [],
          toasts: [{ title: title, message: message }]
        )
      end
    end
  end

  def complete
    completed = @habit.mark_complete!

    unless completed
      respond_to do |format|
        format.html { redirect_back fallback_location: dashboard_path, alert: "Weekly mission already completed." }
        format.turbo_stream do
          flash.now[:alert] = "Weekly mission already completed."
          load_dashboard_data
          render "habits/update_dashboard"
        end
        format.json do
          render_payload(
            include_habits: false,
            habit_errors: [],
            toasts: [{ title: "⚠️ Weekly Mission", message: "This weekly mission was already validated this week!" }]
          )
        end
      end
      return
    end

    leveled_up = current_user.add_xp(@habit.xp_value)
    current_user.save!

    message = "+#{@habit.xp_value} XP earned • Streak: #{@habit.streak}d"
    toasts = [{ title: "✨ Mission Accomplished!", message: message }]
    if leveled_up
      toasts << { title: "🎉 LEVEL UP!", message: "You are now level #{current_user.level}!" }
    end

    respond_to do |format|
      format.html { redirect_back fallback_location: dashboard_path, notice: "Mission accomplished. #{message}" }
      format.turbo_stream do
        flash.now[:notice] = "Mission accomplished. #{message}"
        load_dashboard_data
        render "habits/update_dashboard"
      end
      format.json do
        render_payload(
          include_habits: false,
          habit_errors: [],
          toasts: toasts
        )
      end
    end
  end

  def fail
    @habit.mark_failed!

    respond_to do |format|
      format.html { redirect_back fallback_location: dashboard_path, alert: "Mission failed. Streak reset." }
      format.turbo_stream do
        flash.now[:alert] = "Mission failed. Streak reset."
        load_dashboard_data
        render "habits/update_dashboard"
      end
      format.json do
        render_payload(
          include_habits: false,
          habit_errors: [],
          toasts: [{ title: "⚠️ Mission Failed", message: "Streak reset. Start again tomorrow!" }]
        )
      end
    end
  end

  private

  def set_habit
    @habit = current_user.habits.find(params[:id])
  end

  def habit_params
    params.require(:habit).permit(:name, :description, :category, :difficulty, :frequency)
  end

  def load_dashboard_data
    @user = current_user
    @today = Date.current
    @habits = @user.habits.where(archived: false).order(:created_at)
    @completed_today = @habits.count { |habit| habit.completed_today?(@today) }

    range = (@today - 6)..@today
    completions = HabitCompletion
      .joins(:habit)
      .where(habits: { user_id: @user.id })
      .where(completed_on: range, successful: true)
      .group(:completed_on)
      .count

    @weekly_labels = (0..6).map { |offset| I18n.l(@today - (6 - offset), format: '%a') }
    @weekly_data = range.map { |date| completions[date] || 0 }

    counts = @user.habits.where(archived: false).group(:category).count
    @category_data = Habit.categories.keys.map { |key| counts[key] || 0 }
  end

  def load_habits_data
    @user = current_user
    @habits = @user.habits.order(created_at: :desc)
  end

  def render_payload(include_habits:, habit_errors:, toasts: nil, status: :ok)
    load_dashboard_data
    payload = {
      dashboard_header_html: render_to_string(partial: "dashboard/header", formats: [:html]),
      dashboard_main_html: render_to_string(partial: "dashboard/main", formats: [:html]),
      dashboard_sidebar_html: render_to_string(partial: "dashboard/sidebar", formats: [:html]),
      mission_errors_html: render_to_string(partial: "habits/form_errors", formats: [:html], locals: { errors: habit_errors })
    }

    if include_habits
      load_habits_data
      payload[:habits_grid_html] = render_to_string(partial: "habits/grid", formats: [:html], locals: { habits: @habits })
    end

    payload[:toasts] = toasts if toasts.present?

    render json: payload, status: status
  end
end


