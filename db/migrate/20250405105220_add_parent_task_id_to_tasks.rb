class AddParentTaskIdToTasks < ActiveRecord::Migration[8.0]
  def change
    add_reference :tasks, :parent_task
  end
end
