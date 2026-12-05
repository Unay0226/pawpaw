class AnimalsController < ApplicationController
  before_action :authenticate_user!

  def show
    @animal = Animal.find(params[:id])
  end
end
