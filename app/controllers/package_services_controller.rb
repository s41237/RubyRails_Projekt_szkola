class PackageServicesController < ApplicationController
  before_action :set_package_service, only: %i[ show edit update destroy ]

  # GET /package_services or /package_services.json
  def index
    @package_services = PackageService.all
  end

  # GET /package_services/1 or /package_services/1.json
  def show
  end

  # GET /package_services/new
  def new
    @package_service = PackageService.new
  end

  # GET /package_services/1/edit
  def edit
  end

  # POST /package_services or /package_services.json
  def create
    @package_service = PackageService.new(package_service_params)

    respond_to do |format|
      if @package_service.save
        format.html { redirect_to @package_service, notice: "Package service was successfully created." }
        format.json { render :show, status: :created, location: @package_service }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @package_service.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /package_services/1 or /package_services/1.json
  def update
    respond_to do |format|
      if @package_service.update(package_service_params)
        format.html { redirect_to @package_service, notice: "Package service was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @package_service }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @package_service.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /package_services/1 or /package_services/1.json
  def destroy
    @package_service.destroy!

    respond_to do |format|
      format.html { redirect_to package_services_path, notice: "Package service was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_package_service
      @package_service = PackageService.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def package_service_params
      params.expect(package_service: [ :package_id, :additional_service_id ])
    end
end
