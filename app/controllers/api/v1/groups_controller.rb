class Api::V1::GroupsController < ApplicationController
  before_action :set_group, only: %i[show update destroy]
  before_action :set_school, only: %i[create]

  # GET /groups
  def index
    @groups = Group.all

    render json: @groups
  end

  # GET /groups/1
  def show
    render json: @group
  end

  # POST /groups
  def create
    @group = Group.new(group_params)
    @group.school = @school

    if @group.save
      render json: @group, status: :created, location: api_v1_group_url(@group)
    else
      render json: @group.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /groups/1
  def update
    if @group.update(group_params)
      render json: @group
    else
      render json: @group.errors, status: :unprocessable_content
    end
  end

  # DELETE /groups/1
  def destroy
    @group.destroy!
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_group
    @group = Group.find(params.expect(:id))
  end
  
  def set_school
    @school = School.find(params.expect(:school_id))
  end

  # Only allow a list of trusted parameters through.
  def group_params
    params.expect(group: [:name])
  end
end
