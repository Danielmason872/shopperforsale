class CreateSalesItems < ActiveRecord::Migration[7.1]
  def change
    create_table :sales_items do |t|

      t.timestamps
    end
  end
end
