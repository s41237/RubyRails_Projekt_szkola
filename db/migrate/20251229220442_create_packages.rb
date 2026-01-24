class CreatePackages < ActiveRecord::Migration[8.1]
  def change
    create_table :packages do |t|
      t.string :tracking_number
      t.string :sender_address
      t.string :receiver_address
      t.string :status
      t.decimal :weight
      t.references :courier, null: false, foreign_key: true

      t.timestamps
    end
  end
end
