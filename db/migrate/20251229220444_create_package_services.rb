class CreatePackageServices < ActiveRecord::Migration[8.1]
  def change
    create_table :package_services do |t|
      t.references :package, null: false, foreign_key: true
      t.references :additional_service, null: false, foreign_key: true

      t.timestamps
    end
  end
end
