# db/seeds.rb

Project.destroy_all

sample_project_names = [
  "Build Feature",
  "Bug Fix",
  "Test Coverage",
  "Write Documentation",
  "Deploy",
  "Performance Issue",
  "A/B Testing",
  "Dependencies Update",
  "IE11 Issue"
]

task_dates = (10.months.ago.to_date..Date.today).to_a

(1..120).each do |project_number|
  project = Project.build(name: "#{sample_project_names.sample} #{project_number}")

  35.times do |i|
    # simulate expired, non-eppired via task_dates array
    project.tasks.build(title: "Task #{project_number}-#{i + 1}", start_date: task_dates.sample)
  end

  project.save!
end


puts "Seeded #{Project.count} projects!"
