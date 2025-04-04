class AddJoinTableForDependsOnTasks < ActiveRecord::Migration[8.0]
  def change
    create_join_table :tasks, :related_tasks, table_name: :tasks_tasks do |t|
      t.index :task_id
      t.index :related_task_id
    end
  end
end
