class CreateFilters < ActiveRecord::Migration[7.1]
  def change
    create_table :filters do |t|

      t.timestamps
    end
  end
end
