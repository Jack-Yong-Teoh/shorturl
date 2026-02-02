# frozen_string_literal: true

class CreateUrlAnalytics < ActiveRecord::Migration[8.1]
  def change
    create_table :url_analytics do |t|
      t.references :short_url, null: false, foreign_key: true
      t.string :ip_address
      t.string :country
      t.string :city

      t.timestamps
    end
    add_index :url_analytics, :created_at
  end
end
