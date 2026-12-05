class LikesController < ApplicationController
  before_action :authenticate_user!

  def create
    @tweet = Tweet.find(params[:tweet_id])

    current_user.likes.find_or_create_by!(tweet: @tweet)

    redirect_back fallback_location: tweets_path(category: @tweet.category)
  end

  def destroy
    @tweet = Tweet.find(params[:tweet_id])

    like = current_user.likes.find_by(tweet: @tweet)
    like&.destroy

    redirect_back fallback_location: tweets_path(category: @tweet.category)
  end
end
