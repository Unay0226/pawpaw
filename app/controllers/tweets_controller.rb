class TweetsController < ApplicationController
  before_action :authenticate_user!

  def index
    @category = params[:category]

    if @category == "cafe" || @category == "organization"
      @tweets = Tweet.where(category: @category).order(created_at: :desc)
    else
      @tweets = Tweet.order(created_at: :desc)
    end
  end

  def new
    @tweet = Tweet.new
  end

  def create
    @tweet = Tweet.new(tweet_params)

    if @tweet.save
      redirect_to tweets_path(category: @tweet.category), notice: "お知らせを投稿しました！"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  
def tweet_params
  params.require(:tweet).permit(:body, :category, :cafe_id)
end

end
