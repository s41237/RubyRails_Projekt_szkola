class Courier < ApplicationRecord
  has_many :packages, dependent: :destroy

  validates :first_name, :last_name, :phone, presence: true
end