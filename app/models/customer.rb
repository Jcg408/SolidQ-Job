class Customer < ApplicationRecord
    has_many :purchases, dependent: :destroy
    
    validates :customer_token, presence: true, uniqueness: true
end
