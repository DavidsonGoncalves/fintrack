class CreateRecurrences < ActiveRecord::Migration[8.1]
  def change
    create_table :recurrences do |t|
      t.string :frequency
      t.integer :day_of_month
      t.date :start_date
      t.date :end_date
      t.references :item, null: false, foreign_key: true

      t.timestamps
    end
  end
end
