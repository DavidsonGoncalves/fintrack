class CreateCategories < ActiveRecord::Migration[8.1]
  def change
    create_table :categories do |t|
      t.string :salary
      t.string :eventual_income
      t.string :food
      t.string :transport
      t.string :leisure
      t.references :item, null: false, foreign_key: true

      t.timestamps
    end
  end
end
