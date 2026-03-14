class Company < ApplicationRecord
  has_many :users,     dependent: :destroy
  has_many :employees, dependent: :destroy

  validates :name, presence: true
  validates :cnpj, presence: true, uniqueness: true
end
