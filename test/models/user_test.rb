require "test_helper"

class UserTest < ActiveSupport::TestCase
  # Runs before each test
  def setup
    @user = User.new(
      name: "Test User",
      email: "test@example.com",
      password: "password123",
      role: "admin"
    )
  end

  # Test that a valid user is valid
  test "should be valid with valid attributes" do
    assert @user.valid?
  end

  # Test presence validations
  test "name should be present" do
    @user.name = ""
    assert_not @user.valid?
  end

  test "email should be present" do
    @user.email = ""
    assert_not @user.valid?
  end

  test "password should be present" do
    @user.password = ""
    assert_not @user.valid?
  end

  # Test uniqueness of email
  test "email should be unique" do
    duplicate_user = @user.dup
    @user.save
    assert_not duplicate_user.valid?
  end

  # Test role inclusion (optional)
  test "role should be valid" do
    invalid_user = @user.dup
    invalid_user.role = "invalid_role"
    assert_not invalid_user.valid?
  end
end
