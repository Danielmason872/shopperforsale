class UserSignupLoginsController < ApplicationController
  before_action :set_user_signup_login, only: %i[ show edit update destroy ]

  # GET /user_signup_logins or /user_signup_logins.json
  def index
    @user_signup_logins = UserSignupLogin.all
  end

  # GET /user_signup_logins/1 or /user_signup_logins/1.json
  def show
  end

  # GET /user_signup_logins/new
  def new
    @user_signup_login = UserSignupLogin.new
  end

  # GET /user_signup_logins/1/edit
  def edit
  end

  # POST /user_signup_logins or /user_signup_logins.json
  def create
    @user_signup_login = UserSignupLogin.new(user_signup_login_params)

    respond_to do |format|
      if @user_signup_login.save
        format.html { redirect_to @user_signup_login, notice: "User signup login was successfully created." }
        format.json { render :show, status: :created, location: @user_signup_login }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @user_signup_login.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /user_signup_logins/1 or /user_signup_logins/1.json
  def update
    respond_to do |format|
      if @user_signup_login.update(user_signup_login_params)
        format.html { redirect_to @user_signup_login, notice: "User signup login was successfully updated." }
        format.json { render :show, status: :ok, location: @user_signup_login }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @user_signup_login.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /user_signup_logins/1 or /user_signup_logins/1.json
  def destroy
    @user_signup_login.destroy!

    respond_to do |format|
      format.html { redirect_to user_signup_logins_path, status: :see_other, notice: "User signup login was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_user_signup_login
      @user_signup_login = UserSignupLogin.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def user_signup_login_params
      params.fetch(:user_signup_login, {})
    end
end
