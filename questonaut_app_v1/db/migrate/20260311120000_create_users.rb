class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :name, null: false
      t.integer :level, null: false, default: 1
      t.integer :xp, null: false, default: 0
      t.integer :next_level_xp, null: false, default: 1000

      t.timestamps
    end
  end
end
