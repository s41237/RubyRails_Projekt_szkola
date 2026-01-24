class Package < ApplicationRecord
  belongs_to :courier

  has_many :package_services, dependent: :destroy
  has_many :additional_services, through: :package_services

  validates :tracking_number, presence: true, uniqueness: true
end