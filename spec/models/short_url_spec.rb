require 'rails_helper'

RSpec.describe ShortUrl, type: :model do

  describe 'validations' do
    it 'has a valid factory' do
      expect(build(:short_url)).to be_valid
    end

    context 'original_url' do
      it 'is valid with a proper HTTP URL' do
        expect(build(:short_url, original_url: 'http://google.com')).to be_valid
      end

      it 'is valid with a proper HTTPS URL' do
        expect(build(:short_url, original_url: 'https://secure-site.org')).to be_valid
      end

      it 'is invalid without a protocol (e.g. google.com)' do
        short_url = build(:short_url, original_url: 'google.com')
        expect(short_url).to be_invalid
        expect(short_url.errors[:original_url]).to include('must be a valid URL starting with http:// or https://')
      end

      it 'is invalid with javascript: protocol (XSS attempt)' do
        short_url = build(:short_url, original_url: "javascript:alert('hacked')")
        expect(short_url).to be_invalid
      end

      it 'is invalid when blank' do
        expect(build(:short_url, original_url: nil)).to be_invalid
      end
    end

    context 'short_code' do
      it 'is valid with alphanumeric characters, dashes, and underscores' do
        expect(build(:short_url, short_code: 'my-cool_url')).to be_valid
      end

      it 'is invalid with special characters (@, space, etc)' do
        expect(build(:short_url, short_code: 'bad code!')).to be_invalid
        expect(build(:short_url, short_code: 'email@test')).to be_invalid
      end

      it 'enforces length constraints (3-15 chars)' do
        expect(build(:short_url, short_code: 'ab')).to be_invalid # Too short
        expect(build(:short_url, short_code: 'a' * 16)).to be_invalid # Too long
      end

      it 'enforces uniqueness (case insensitive)' do
        create(:short_url, short_code: 'apple')
        duplicate = build(:short_url, short_code: 'APPLE')
        expect(duplicate).to be_invalid
        expect(duplicate.errors[:short_code]).to include('has already been taken')
      end
    end
  end

  describe '#generate_short_code' do
    it 'automatically generates a short_code on creation' do
      short_url = create(:short_url, short_code: nil)
      expect(short_url.short_code).to be_present
      expect(short_url.short_code.length).to eq(8)
    end

    it 'does not overwrite an existing short_code if provided' do
      short_url = create(:short_url, short_code: 'custom123')
      expect(short_url.short_code).to eq('custom123')
    end
  end

  describe 'callbacks' do
    it 'enqueues UpdateTitleJob after creation' do
      expect {
        create(:short_url)
      }.to have_enqueued_job(UpdateTitleJob)
    end
  end

end