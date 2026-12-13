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
    @tweet = Tweet.new(
      cafe_id: params[:cafe_id],
      category: params[:category].presence || "cafe"
    )
  end

  def create
    @tweet = Tweet.new(tweet_params)

    if @tweet.save
      if @tweet.cafe.present?
        redirect_to cafe_path(@tweet.cafe), notice: "お知らせを投稿しました！"
      else
        redirect_to tweets_path(category: @tweet.category), notice: "お知らせを投稿しました！"
      end
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @tweet = Tweet.find(params[:id])
  end

  def edit
    @tweet = Tweet.find(params[:id])
  end

  def update
    @tweet = Tweet.find(params[:id])

    if @tweet.update(tweet_params)
      redirect_to @tweet
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @tweet = Tweet.find(params[:id])
    @tweet.destroy
    redirect_to tweets_path
  end

  private

  def tweet_params
    params.require(:tweet).permit(:body, :category, :cafe_id)
  end
end