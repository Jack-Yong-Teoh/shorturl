FactoryBot.define do
  factory :short_url do
    original_url { "https://www.google.com" }
    
    title { "Google" }
    
    click_count { 0 }
  end
end