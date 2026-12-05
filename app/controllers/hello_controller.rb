class HelloController < ApplicationController
  before_action :authenticate_user!, only: [:index]

  def index
  end

  def link
  end
end
