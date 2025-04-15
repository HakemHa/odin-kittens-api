class KittensController < ApplicationController
  def index
    @kittens = Kitten.all
    respond_to do |format|
      format.html
      format.json { render json: @kittens }
    end
  end
  def new
    @kitten = Kitten.new
  end
  def create
    @kitten = Kitten.new(kitten_params)
    if @kitten.save
      flash[:notice] = "Kitten successfully created"
      redirect_to kittens_path
    else
      flash[:notice] = "Failed to create kitten"
      redirect_to new_kitten_path, status: :unprocessable_entity
    end
  end
  def show
    @kitten = Kitten.find(params[:id])
    respond_to do |format|
      format.html
      format.json { render json: @kitten }
    end
  end
  def edit
    @kitten = Kitten.find(params[:id])
  end
  def update
    @kitten = Kitten.find(params[:id])
    if @kitten.update(kitten_params)
      flash[:notice] = "Kitten successfully edited"
      redirect_to kittens_path(params[:id])
    else
      flash[:notice] = "Failed to update kitten"
      rediect_to edit_kitten_path(params[:id]), status: :unprocessable_entity
    end
  end
  def destroy
    @kitten = Kitten.find(params[:id])
    if @kitten.destroy
      flash[:notice] = "Kitten successfully destroyed"
      redirect_to kittens_path
    else
      flash[:notice] = "Failed to destroy kitten"
      redirect_to kittens_path, status: :method_not_allowed
    end
  end

  private

  def kitten_params
    params.expect(kitten: [ :name, :age, :cuteness, :softness ])
  end
end
