require 'rails_helper'

RSpec.describe UpdateTitleJob, type: :job do
  describe '#perform' do
    let(:short_url) { create(:short_url, original_url: 'https://example.com', title: nil) }

    it 'fetches the title and updates the short_url' do
      fake_body = '<html><head><title>Mocked Title</title></head><body></body></html>'
      fake_response = instance_double(HTTParty::Response, body: fake_body)
      allow(HTTParty).to receive(:get).with('https://example.com', timeout: 5).and_return(fake_response)
      UpdateTitleJob.perform_now(short_url.id)
      expect(short_url.reload.title).to eq('Mocked Title')
    end

    it 'handles errors gracefully (does not crash)' do
      allow(HTTParty).to receive(:get).and_raise(StandardError.new("Network Timeout"))
      expect {
        UpdateTitleJob.perform_now(short_url.id)
      }.not_to raise_error
      expect(short_url.reload.title).to be_nil
    end
    
    it 'does nothing if short_url is not found' do
      expect {
        UpdateTitleJob.perform_now(-1)
      }.not_to raise_error
    end
  end
end