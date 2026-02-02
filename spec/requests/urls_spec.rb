require 'rails_helper'

RSpec.describe "Urls", type: :request do
  describe "POST /urls" do
    context "with valid parameters" do
      let(:valid_params) { { short_url: { original_url: "https://www.google.com" } } }

      it "creates a new ShortUrl" do
        expect {
          post urls_path, params: valid_params
        }.to change(ShortUrl, :count).by(1)
      end

      it "redirects to the root path with success details" do
        post urls_path, params: valid_params
        
        expect(response).to have_http_status(:found) # 302 Redirect
        expect(response).to redirect_to(root_path(
          created_code: ShortUrl.last.short_code,
          created_original: ShortUrl.last.original_url,
          created_id: ShortUrl.last.id
        ))
        
        expect(flash[:notice]).to eq('Short URL Generated Successfully')
      end
    end

    context "with invalid parameters" do
      let(:invalid_params) { { short_url: { original_url: "" } } }

      it "does not create a new ShortUrl" do
        expect {
          post urls_path, params: invalid_params
        }.not_to change(ShortUrl, :count)
      end

      it "returns unprocessable_content (422) status" do
        post urls_path, params: invalid_params
        expect(response).to have_http_status(:unprocessable_content) # 422
      end
    end
  end

  describe "GET /:short_code" do
    let!(:short_url) { create(:short_url, original_url: "https://www.example.com", click_count: 0) }

    context "when the short code exists" do
      it "redirects to the original URL" do
        get short_path(short_url.short_code)
        
        expect(response).to redirect_to(short_url.original_url)
      end

      it "increments the click count" do
        expect {
          get short_path(short_url.short_code)
        }.to change { short_url.reload.click_count }.from(0).to(1)
      end

      it "creates an analytics record" do
        expect {
          get short_path(short_url.short_code)
        }.to change(UrlAnalytic, :count).by(1)
      end
    end

    context "when the short code does not exist" do
      it "redirects to root with an alert" do
        get short_path("non-existent-code")
        
        expect(response).to redirect_to(root_path)
        expect(flash[:alert]).to eq('Sorry, the short URL you are trying to access does not exist.')
      end
    end
  end
end