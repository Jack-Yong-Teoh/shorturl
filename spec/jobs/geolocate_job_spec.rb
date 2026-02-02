require 'rails_helper'

RSpec.describe GeolocateJob, type: :job do
  describe '#perform' do
    let(:analytic) { create(:url_analytic, ip_address: '8.8.8.8') }

    it 'calls Geocoder and updates the location' do
      fake_result = double(country: 'United States', city: 'Mountain View')
      allow(Geocoder).to receive(:search).with('8.8.8.8').and_return([fake_result])

      GeolocateJob.perform_now(analytic.id)

      analytic.reload
      expect(analytic.country).to eq('United States')
      expect(analytic.city).to eq('Mountain View')
    end

    it 'does nothing if Geocoder returns no results' do
      allow(Geocoder).to receive(:search).and_return([])

      GeolocateJob.perform_now(analytic.id)

      analytic.reload
      expect(analytic.country).to be_nil
    end
  end
end