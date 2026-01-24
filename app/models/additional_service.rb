class AdditionalService < ApplicationRecord
  has_many :package_services, dependent: :destroy
  has_many :packages, through: :package_services

  validates :name, presence: true
end