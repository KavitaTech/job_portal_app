class AddRoleIdToUser < ActiveRecord::Migration[8.0]
  def change
    remove_column :users, :role, :string
    add_reference :users, :role, foreign_key: true
  end
end
