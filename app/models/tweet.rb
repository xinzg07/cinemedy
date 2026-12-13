class Tweet < ApplicationRecord
  belongs_to :user   #追加
  has_many :tweet_tags, dependent: :destroy
  has_many :tags, through: :tweet_tags
  validates :name, presence: { message: "を入力してください" }
  validate :validate_tag_categories

  private

def validate_tag_categories
  categories = {
    "mood" => "今の気分",
    "experience" => "鑑賞体験", 
    "story" => "作品のジャンル",
    "atmosphere" => "作品の雰囲気",
    "feeling" => "鑑賞後の気持ち"
  }

  categories.each do |category, label|
    unless tags.any? { |tag| tag.category == category }
      errors.add(:base, "#{label}から最低1つのタグを選択してください")
    end
  end
end
end
