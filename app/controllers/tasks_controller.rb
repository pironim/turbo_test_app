class TasksController < ApplicationController
  before_action :set_task, only: %i[ edit update destroy ]

  # GET /tasks or /tasks.json
  def index
    project_id = params.expect(:project_id)

    @project = Project.find(project_id)
    @pagy, @tasks = pagy(
      Task.active.where(project_id: @project),
      limit: 4
    )
  end

  # GET /tasks/1/edit
  def edit
  end

  # PATCH/PUT /tasks/1 or /tasks/1.json
  def update
    respond_to do |format|
      if @task.update(task_params)
        format.turbo_stream do
          render(turbo_stream: turbo_stream.replace(@task))
        end
      else
        format.turbo_stream do
          render(
            turbo_stream: turbo_stream.replace(
              @task,
              template: "tasks/edit", locals: { task: @task }
            )
          )
        end
      end
    end
  end

  # DELETE /tasks/1 or /tasks/1.json
  def destroy
    @task.destroy!

    respond_to do |format|
      # custom flash can be added to show messages for turbo streams
      format.turbo_stream
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_task
      @task = Task.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def task_params
      params.expect(task: [ :title, :start_date, :project_id ])
    end
end
