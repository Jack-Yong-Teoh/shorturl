class UrlsController < ApplicationController
  def index
    @urls = ShortUrl.order(created_at: :desc).page(params[:page]).per(10)
  end

  def new
    @short_url = ShortUrl.new
  end

  def create
    @short_url = ShortUrl.new(url_params)

    if @short_url.save
      redirect_to root_path(
        created_code: @short_url.short_code,
        created_original: @short_url.original_url,
        created_id: @short_url.id,
      ),
      notice: "Short URL Generated Successfully"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @short_url = ShortUrl.find(params[:id])
    @url_analytics = @short_url.url_analytics.order(created_at: :desc).page(params[:page]).per(10)
  end

  def visit
    @short_url = ShortUrl.find_by!(short_code: params[:short_code])
    @short_url.url_analytics.create(ip_address: request.remote_ip)
    @short_url.increment!(:click_count)
    redirect_to @short_url.original_url, allow_other_host: true
  end

  private

  def url_params
    # only permit original_url and short_code
    params.require(:short_url).permit(:original_url, :short_code)
  end
end
