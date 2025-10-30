class UrlsController < ApplicationController
   def index
    @url = Url.new
  end

  def create
    @url = Url.new(url_params)
    if @url.save
      redirect_to root_path
    else
      render :index
    end
  end

  def show
    url = Url.find_by!(short_code: params[:short_code])
    redirect_to url.original_url, allow_other_host: true, status: :moved_permanently
  end

  private
  def url_params
    params.require(:url).permit(original_url)
  end
end
