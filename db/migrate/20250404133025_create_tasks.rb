class CreateTasks < ActiveRecord::Migration[8.0]
  def change
    create_table :tasks do |t|
      t.text :title
      t.references :project, null: false, foreign_key: true
      t.date :start_date

      t.timestamps
    end
  end
end
