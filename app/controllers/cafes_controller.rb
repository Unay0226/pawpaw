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

  def show
    @cafe = Cafe.find(params[:id])
  end
end
