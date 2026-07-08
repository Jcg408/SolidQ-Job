class Purchase < ApplicationRecord
  belongs_to :customer
  validates :transactional_id, presence: true, uniqueness: true
end
