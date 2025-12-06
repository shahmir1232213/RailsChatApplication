class User < ApplicationRecord
    has_many :posts
    validates :name, presence: true
    validates :email,uniqueness: true , presence: true
    validates :role,inclusion:{in:%w[student teacher admin],message:%w[%{value} is not a valid role]}
end
