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

def edit
  @cafe = Cafe.find(params[:id])
end

def update
  @cafe = Cafe.find(params[:id])
  attributes = cafe_params

  [:exterior_images, :uploaded_cat_images].each do |key|
    images = Array(attributes.delete(key)).reject(&:blank?)

    if images.any?
      attributes[key] = @cafe.public_send(key).blobs.to_a + images
    end
  end

  if @cafe.update(attributes)
    redirect_to cafe_path(@cafe), notice: "更新しました！", status: :see_other
  else
    render :edit, status: :unprocessable_entity
  end
end

def destroy
  @cafe = Cafe.find(params[:id])
  @cafe.destroy!
  redirect_to cafes_path, notice: "削除しました！", status: :see_other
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