class CreateShortUrls < ActiveRecord::Migration[8.1]
  def change
    create_table :short_urls do |t|
      t.text :original_url
      t.string :short_code
      t.string :title
      t.integer :click_count

      t.timestamps
    end
    add_index :short_urls, :short_code
  end
end
