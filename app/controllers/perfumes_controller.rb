class PerfumesController < ApplicationController
    def index
    end

    def new
        @perfume = Perfume.new
    end

def show
  @perfume = Perfume.find(params[:id])
  answers = [
    @perfume.question1,
    @perfume.question2,
    @perfume.question3,
    @perfume.question4,
    @perfume.question5
  ]

  movies = Tweet.includes(:tags).all
  scores = movies.map do |movie|
    movie_tags = movie.tags.map(&:name)
    score = (answers & movie_tags).size
    [movie, score]
  end

  max_score = scores.map { |movie, score| score }.max
  candidates = scores.select do |movie, score|
    score == max_score && score > 0
  end

  selected = candidates.sample
  @recommended_movie = selected[0] if selected
end


def create
  @perfume = Perfume.new(perfume_params)
  if @perfume.save
    flash[:notice] = "診断が完了しました"
    redirect_to perfume_path(@perfume.id)
  else
    render :new, status: :unprocessable_entity
  end
end
  
  private
    def perfume_params
        params.require(:perfume).permit(:question1, :question2, :question3, :question4, :question5)
    end
end
