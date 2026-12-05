class QuizzesController < ApplicationController
  before_action :authenticate_user!

  # 5問の正解（第1問〜第5問）
  # O = ○、X = ×
  CORRECT_ANSWERS = ["X", "X", "O", "X", "O"].freeze

  def new
    @quiz = Quiz.new
  end

  def create
    @quiz = Quiz.new(quiz_params)
    @quiz.user = current_user

    answers = [
      @quiz.answer1,
      @quiz.answer2,
      @quiz.answer3,
      @quiz.answer4,
      @quiz.answer5
    ]

    # 5問すべて回答したか確認
    unless answers.all? { |answer| ["O", "X"].include?(answer) }
      @quiz.errors.add(:base, "5問すべてに回答してください")
      return render :new, status: :unprocessable_entity
    end

    # 正解数を計算
    @quiz.score = answers.zip(CORRECT_ANSWERS).count do |answer, correct|
      answer == correct
    end

    # 得点によってタイプを判定
    @quiz.result_type =
      case @quiz.score
      when 0..1
        "hakken"
      when 2..3
        "tankyu"
      else
        "monoshiri"
      end

    if @quiz.save
      redirect_to quiz_path(@quiz)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @quiz = Quiz.find_by!(
      id: params[:id],
      user: current_user
    )
  end

  private

  def quiz_params
    params.require(:quiz).permit(
      :answer1,
      :answer2,
      :answer3,
      :answer4,
      :answer5
    )
  end
end
