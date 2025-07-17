class SalesItemsController < ApplicationController
  before_action :set_sales_item, only: %i[ show edit update destroy ]

  # GET /sales_items or /sales_items.json
  def index
    @sales_items = SalesItem.all
  end

  # GET /sales_items/1 or /sales_items/1.json
  def show
  end

  # GET /sales_items/new
  def new
    @sales_item = SalesItem.new
  end

  # GET /sales_items/1/edit
  def edit
  end

  # POST /sales_items or /sales_items.json
  def create
    @sales_item = SalesItem.new(sales_item_params)

    respond_to do |format|
      if @sales_item.save
        format.html { redirect_to @sales_item, notice: "Sales item was successfully created." }
        format.json { render :show, status: :created, location: @sales_item }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @sales_item.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /sales_items/1 or /sales_items/1.json
  def update
    respond_to do |format|
      if @sales_item.update(sales_item_params)
        format.html { redirect_to @sales_item, notice: "Sales item was successfully updated." }
        format.json { render :show, status: :ok, location: @sales_item }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @sales_item.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /sales_items/1 or /sales_items/1.json
  def destroy
    @sales_item.destroy!

    respond_to do |format|
      format.html { redirect_to sales_items_path, status: :see_other, notice: "Sales item was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_sales_item
      @sales_item = SalesItem.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def sales_item_params
      params.fetch(:sales_item, {})
    end
end
