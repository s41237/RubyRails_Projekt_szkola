class CreateCouriers < ActiveRecord::Migration[8.1]
  def change
    create_table :couriers do |t|
      t.string :first_name
      t.string :last_name
      t.string :phone
      t.string :vehicle

      t.timestamps
    end
  end
end
