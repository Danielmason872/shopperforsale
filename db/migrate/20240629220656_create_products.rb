class CreateProducts < ActiveRecord::Migration[7.1]
  def change
    create_table :products do |t|
      t.string :title
      t.text :description
      t.string :image_urll
      t.decimal :price

      t.timestamps
    end
  end
end
