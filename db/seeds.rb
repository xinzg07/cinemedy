# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
tag_groups = {

  "mood" => [

    "癒やし",

    "ぬくもり",

    "リフレッシュ",

    "没入",

    "エンターテインメント"

  ],

 

  "experience" => [

    "コメディ",

    "感動",

    "スリル",

    "心温まる",

    "思索"

  ],

 

  "story" => [

    "人間ドラマ",

    "恋愛・友情",

    "ミステリー",

    "歴史・社会",

    "ファンタジー・SF"

  ],

 

  "atmosphere" => [

    "明るい",

    "穏やか",

    "切ない",

    "シリアス",

    "メルヘン"

  ],

 

  "feeling" => [

    "前向き",

    "満足感",

    "余韻",

    "発見",

    "高揚感"

  ]

}

 

tag_groups.each do |category, names|

  names.each do |name|

    tag = Tag.find_or_initialize_by(name: name)

    tag.category = category

    tag.save!

  end

end




