class TagsController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin

  def index
    @tags = Tag.order(:id)
  end

  def new
    @tag = Tag.new
  end

  def create
    @tag = Tag.new(tag_params)

    if @tag.save
      redirect_to tags_path, notice: "タグを追加しました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  @tag = Tag.find(params[:id])
end

def update
  @tag = Tag.find(params[:id])

  if @tag.update(params.require(:tag).permit(:name, :question_label))
    redirect_to tags_path, notice: "タグを編集しました"
  else
    render :edit, status: :unprocessable_entity
  end
end

def destroy
  @tag = Tag.find(params[:id])

  if @tag.tweets.exists?
    redirect_to tags_path, alert: "映画に使用されているタグは削除できません"
  else
    @tag.destroy!
    redirect_to tags_path, notice: "タグを削除しました"
  end
end


  private

  def tag_params
    params.require(:tag).permit(:name, :category, :question_label)
  end

  def require_admin
    unless current_user.email == "youtiful143@gmail.com"
      redirect_to root_path, alert: "アクセス権限がありません"
    end
  end
end


