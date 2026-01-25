class CreateUserSessions < ActiveRecord::Migration[8.1]
  def change
    create_table :user_sessions do |t|
      t.references :user, null: false, foreign_key: true
      t.string :refresh_token_digest
      t.datetime :expires_at
      t.datetime :revoked_at
      t.inet :ip_address
      t.text :user_agent

      t.timestamps
    end
  end
end
