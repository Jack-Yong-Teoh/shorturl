class UrlsController < ApplicationController
  def index
    @urls = ShortUrl.order(created_at: :desc).limit(20)
  end

  def new
    @short_url = ShortUrl.new
  end

  def create
    @short_url = ShortUrl.new(url_params)

    if @short_url.save
      # [修改] 成功后跳回首页 (new)，并通过 params 传递新链接的数据
      # 这样前端 JS 就能拿到数据并存入 localStorage
      redirect_to root_path(
        created_code: @short_url.short_code,
        created_original: @short_url.original_url,
        notice: "Short URL Generated Successfully"
      )
    else
      render :new, status: :unprocessable_entity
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
