class ItemPagesController < ApplicationController
  before_action :set_item_page, only: %i[ show edit update destroy ]

  # GET /item_pages or /item_pages.json
  def index
    @item_pages = ItemPage.all
  end

  # GET /item_pages/1 or /item_pages/1.json
  def show
  end

  # GET /item_pages/new
  def new
    @item_page = ItemPage.new
  end

  # GET /item_pages/1/edit
  def edit
  end

  # POST /item_pages or /item_pages.json
  def create
    @item_page = ItemPage.new(item_page_params)

    respond_to do |format|
      if @item_page.save
        format.html { redirect_to @item_page, notice: "Item page was successfully created." }
        format.json { render :show, status: :created, location: @item_page }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @item_page.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /item_pages/1 or /item_pages/1.json
  def update
    respond_to do |format|
      if @item_page.update(item_page_params)
        format.html { redirect_to @item_page, notice: "Item page was successfully updated." }
        format.json { render :show, status: :ok, location: @item_page }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @item_page.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /item_pages/1 or /item_pages/1.json
  def destroy
    @item_page.destroy!

    respond_to do |format|
      format.html { redirect_to item_pages_path, status: :see_other, notice: "Item page was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_item_page
      @item_page = ItemPage.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def item_page_params
      params.fetch(:item_page, {})
    end
end
