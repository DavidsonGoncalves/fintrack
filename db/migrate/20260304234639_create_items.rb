class CreateItems < ActiveRecord::Migration[8.1]
  def change
    create_table :items do |t|
      t.string :description
      t.float :amount
      t.references :account, null: false, foreign_key: true

      t.timestamps
    end
  end
end
