
FactoryBot.define do
  factory :url_analytic do
    association :short_url
    ip_address { "8.8.8.8" }
    country { nil }
    city { nil }
  end
end