cafes = [
  {
    name: "保護猫カフェ 香",
    address: "神奈川県川崎市",
    opening_hours: "10:00〜18:00",
    description: "保護猫たちと触れ合えるカフェです。",
    fee: "入場料 1,000円",
    access: "最寄り駅から徒歩10分",
    activity: "保護猫の保護・譲渡活動",
    cat_images: [
      "cats/cat_01.png",
      "cats/cat_02.png",
      "cats/cat_03.png",
      "cats/cat_04.png",
      "cats/cat_05.png",
      "cats/cat_06.png",
      "cats/cat_07.png",
      "cats/cat_08.png"
    ]
  }
]

cafes.each do |cafe_data|
  cafe = Cafe.find_or_initialize_by(name: cafe_data[:name])

  attributes = cafe_data.except(:cat_images)
  attributes[:cat_images] = JSON.generate(cafe_data[:cat_images])

  cafe.update!(attributes)
end