class Spot < ApplicationRecord
  has_many :photo_posts, dependent: :destroy

  REGIONS = {
    "北海道" => { color: "#0284c7", prefectures: ["北海道"] },
    "東北" => { color: "#2563eb", prefectures: ["青森県", "岩手県", "宮城県", "秋田県", "山形県", "福島県"] },
    "関東" => { color: "#4f46e5", prefectures: ["茨城県", "栃木県", "群馬県", "埼玉県", "千葉県", "東京都", "神奈川県"] },
    "中部・北陸" => { color: "#0d9488", prefectures: ["新潟県", "富山県", "石川県", "福井県", "山梨県", "長野県", "岐阜県", "静岡県", "愛知県"] },
    "近畿" => { color: "#16a34a", prefectures: ["三重県", "滋賀県", "京都府", "大阪府", "兵庫県", "奈良県", "和歌山県"] },
    "中国" => { color: "#ca8a04", prefectures: ["鳥取県", "島根県", "岡山県", "広島県", "山口県"] },
    "四国" => { color: "#ea580c", prefectures: ["徳島県", "香川県", "愛媛県", "高知県"] },
    "九州・沖縄" => { color: "#dc2626", prefectures: ["福岡県", "佐賀県", "長崎県", "熊本県", "大分県", "宮崎県", "鹿児島県", "沖縄県"] }
  }.freeze

  validates :name, presence: true
  validates :description, presence: true
  validates :region, presence: true
  validates :prefecture, presence: true
end