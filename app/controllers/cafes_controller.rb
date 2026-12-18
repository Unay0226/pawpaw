class CafesController < ApplicationController
  before_action :authenticate_user!

  def index
    @cafes = Cafe.all

    if params[:q].present?
      keyword = "%#{Cafe.sanitize_sql_like(params[:q].strip)}%"
      @cafes = @cafes.where(
        "name LIKE :keyword OR address LIKE :keyword",
        keyword: keyword
      )
    end
  end

  def new
    @cafe = Cafe.new
  end

  def create
    @cafe = Cafe.new(cafe_params)

    if @cafe.save
      redirect_to cafes_path, notice: "登録しました！"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @cafe = Cafe.find(params[:id])
  end

  private

  def cafe_params
  params.require(:cafe).permit(
    :name,
    :address,
    :opening_hours,
    :description,
    :fee,
    :access,
    :activity,
    exterior_images: [],
    uploaded_cat_images: []
  )
end
end