class CreateMakeups < ActiveRecord::Migration[8.1]
  def change
    create_table :makeups do |t|
      t.string "name"
      t.string "product"
      t.string "price"
      t.timestamps
    end
  end
end
