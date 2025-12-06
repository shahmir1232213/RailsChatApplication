class CreateEmployees < ActiveRecord::Migration[8.1]
  def change
    create_table :employees do |t|
      t.string :name
      t.references :manager, null: false, foreign_key: { to_table: :employees }, null: true

      t.timestamps
    end
  end
end

user = User.new(name: nil, email: "test@example.com")

user.present?      # => true, because the object exists
user.name.present? # => false, because the `name` field is nil
user.email.present? # => true
