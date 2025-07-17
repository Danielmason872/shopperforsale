class CreateUserSignupLogins < ActiveRecord::Migration[7.1]
  def change
    create_table :user_signup_logins do |t|

      t.timestamps
    end
  end
end
