class AddUuidToItems < ActiveRecord::Migration[8.1]
  def change
    add_column :items, :uuid, :string
  end
end
