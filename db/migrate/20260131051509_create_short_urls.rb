# frozen_string_literal: true

class CreateShortUrls < ActiveRecord::Migration[8.1]
  def change
    create_table :short_urls do |t|
      t.text :original_url, null: false
      t.string :short_code, null: false
      t.string :title
      t.integer :click_count, default: 0, null: false

      t.timestamps
    end
    add_index :short_urls, :short_code, unique: true
  end
end
