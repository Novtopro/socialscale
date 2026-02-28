class CreateCreators < ActiveRecord::Migration[8.1]
  def change
    create_table :creators do |t|
      t.string :name, null: false
      t.string :email, null: false, index: { unique: true }
      t.integer :contents_count, null: false, default: 0

      t.timestamps
    end
  end
end
