class PerfumesController < ApplicationController
  before_action :authenticate_user!

  def new
    @perfume = Perfume.new
  end

  def create
    @perfume = Perfume.new(perfume_params)
    @perfume.user = current_user

    answers = [
      @perfume.answer1,
      @perfume.answer2,
      @perfume.answer3
    ]

    unless answers.all? { |answer| ["A", "B"].include?(answer) }
      @perfume.errors.add(:base, "3問すべてに回答してください")
      return render :new, status: :unprocessable_entity
    end

    if answers.count("A") >= 2
      @perfume.result_type = "tobikomi"
    else
      @perfume.result_type = "himotoki"
    end

    if @perfume.save
      redirect_to perfume_path(@perfume)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @perfume = Perfume.find_by!(
      id: params[:id],
      user: current_user
    )
  end

  private

  def perfume_params
    params.require(:perfume).permit(:answer1, :answer2, :answer3)
  end
end
