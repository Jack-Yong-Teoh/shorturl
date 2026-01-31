class UrlsController < ApplicationController
  def index
    @short_url = ShortUrl.new
    @urls = ShortUrl.order(created_at: :desc).limit(10)
  end

  def create
    @short_url = ShortUrl.new(url_params)

    if @short_url.save
      redirect_to root_path, notice: "Short URL Generated Successfully"
    else
      @urls = ShortUrl.order(created_at: :desc).limit(10)
      render :index, status: unprocessable_entity
    end
  end

  def show
    @short_url = ShortUrl.find_by!(short_code: params[:short_code])
    @short_url.url_analytics.create(ip_address: request.remote_ip)
    @short_url.increment!(:click_count)
    redirect_to @short_url.original_url, allow_other_host: true
  end

  private

  def url_params
    params.require(:short_url).permit(:original_url, :short_code)
  end
end
