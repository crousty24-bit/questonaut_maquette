class CreateHabits < ActiveRecord::Migration[8.0]
  def change
    create_table :habits do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name, null: false
      t.text :description
      t.integer :category, null: false, default: 0
      t.integer :difficulty, null: false, default: 0
      t.integer :streak, null: false, default: 0
      t.boolean :archived, null: false, default: false
      t.datetime :last_completed_at

      t.timestamps
    end
  end
end
