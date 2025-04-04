class Task < ApplicationRecord
  belongs_to :project

  # maybe we need additional checks to self reference e.t.c.
  # can be nullified via another assoc like has_many children_tasks
  # 1 scenario for one parent task
  belongs_to :parent_task, class_name: "Task", optional: true

  # 2 scenario - many related tasks
  has_and_belongs_to_many :related_tasks,
    class_name: "Task",
    join_table: "tasks_tasks",
    foreign_key: "task_id",
    association_foreign_key: "related_task_id"

  validates_presence_of :title

  # 6 months ago can be moved to service object or query object as a parameter
  # scope not flexible for different scenarios
  scope :active, -> { where(start_date: 6.months.ago.to_date..) }
end
