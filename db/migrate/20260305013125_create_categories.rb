class CreateCategories < ActiveRecord::Migration[8.1]
  def change
    drop_table :categories, if_exists: true
    create_table :categories do |t|
      t.string :name

      t.timestamps
    end
  end
end
