# frozen_string_literal: true

class UrlsController < ApplicationController
  rescue_from ActiveRecord::RecordNotFound, with: :handle_not_found
  def index
    @urls = ShortUrl.order(created_at: :desc).page(params[:page]).per(10)
  end

  def show
    @short_url = ShortUrl.find(params[:id])
    @url_analytics = @short_url.url_analytics.order(created_at: :desc).page(params[:page]).per(10)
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
        created_id: @short_url.id
      ),
                  notice: 'Short URL Generated Successfully'
    else
      render :new, status: :unprocessable_content
    end
  end

  def visit
    @short_url = ShortUrl.find_by!(short_code: params[:short_code])
    @short_url.url_analytics.create(ip_address: request.remote_ip)
    ShortUrl.increment_counter(:click_count, @short_url.id) # rubocop:disable Rails/SkipsModelValidations
    redirect_to @short_url.original_url, allow_other_host: true
  end

  private

  def url_params
    # only permit original_url and short_code
    params.expect(short_url: %i[original_url short_code])
  end

  def handle_not_found
    message = if action_name == 'visit'
                'Sorry, the short URL you are trying to access does not exist.'
              else
                'Sorry, the analytics details for this record could not be found.'
              end

    redirect_to root_path, alert: message
  end
end
