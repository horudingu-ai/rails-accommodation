# db/migrate/xxxx_create_users.rb
class CreateUsers < ActiveRecord::Migration[7.0]
  def change
    create_table :users do |t|
      t.string :name,    null: false
      t.string :email,   null: false, index: { unique: true }
      t.string :password_digest, null: false
      t.string :icon
      t.text   :profile

      t.timestamps
    end
  end
end

# db/migrate/xxxx_create_rooms.rb
class CreateRooms < ActiveRecord::Migration[7.0]
  def change
    create_table :rooms do |t|
      t.references :user, null: false, foreign_key: true
      t.string  :name,    null: false
      t.text    :detail,  null: false
      t.integer :price,   null: false
      t.string  :address, null: false
      t.string  :image

      t.timestamps
    end
  end
end

# db/migrate/xxxx_create_reservations.rb
class CreateReservations < ActiveRecord::Migration[7.0]
  def change
    create_table :reservations do |t|
      t.references :user, null:false, foreign_key: true
      t.references :room, null:false, foreign_key: true
      t.date :check_in,  null: false
      t.date :check_out, null: false
      t.integer :guests, null: false
      t.integer :total_price
      t.datetime :confirmed_at

      t.timestamps
    end
  end
end
