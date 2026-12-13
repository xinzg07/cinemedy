class TweetsController < ApplicationController
before_action :authenticate_user!, only: [:new, :create]


    def index

        @tweets = Tweet.all

    end

    def new
    @tweet = Tweet.new
  end

 

 def create
  @tweet = Tweet.new(tweet_params)
  @tweet.user_id = current_user.id
  if @tweet.save
    redirect_to action: "show", id: @tweet.id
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
    redirect_to :action => "show", :id => @tweet.id
  else
    render :edit, status: :unprocessable_entity
  end
end

  def destroy
    tweet = Tweet.find(params[:id])
    tweet.destroy
    redirect_to action: :index
  end

  private

  def tweet_params

    params.require(:tweet).permit(:name, :title, :about, tag_ids: [])

  end


end
