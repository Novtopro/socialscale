class CreateContents < ActiveRecord::Migration[8.1]
  def change
    create_table :contents do |t|
      t.references :creator, null: false, foreign_key: true
      t.string :title, null: false
      t.string :social_media_url, null: false
      t.string :social_media_provider, null: false, limit: 50

      t.timestamps
    end
  end
end
