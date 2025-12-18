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