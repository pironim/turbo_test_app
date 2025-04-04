class ProjectsController < ApplicationController
  before_action :set_project, only: %i[ destroy ]

  # GET /projects or /projects.json
  def index
    @pagy, @projects = pagy(
      Project.all,
      size: 1
    )
  end

  # DELETE /projects/1 or /projects/1.json
  def destroy
    @project.destroy!

    respond_to do |format|
      format.turbo_stream
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_project
      @project = Project.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def project_params
      params.expect(project: [ :name ])
    end
end
