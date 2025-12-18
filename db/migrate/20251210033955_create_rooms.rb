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
