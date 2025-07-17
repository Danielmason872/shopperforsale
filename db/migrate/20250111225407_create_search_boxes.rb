class CreateSearchBoxes < ActiveRecord::Migration[7.1]
  def change
    create_table :search_boxes do |t|

      t.timestamps
    end
  end
end
