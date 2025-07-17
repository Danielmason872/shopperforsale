class CreateItemPages < ActiveRecord::Migration[7.1]
  def change
    create_table :item_pages do |t|

      t.timestamps
    end
  end
end
