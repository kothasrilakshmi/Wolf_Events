require "test_helper"

class AttendeeTest < ActiveSupport::TestCase
  def setup
    @attendee = Attendee.new(email: "test@example.com", password: "password", password_confirmation: "password", phone: "1234567890", credit_card_info: "1234567890123456")
  end

  test "should be valid" do
    assert @attendee.valid?
  end

  test "email should be present" do
    @attendee.email = ""
    assert_not @attendee.valid?
  end

  test "email should be unique" do
    duplicate_attendee = @attendee.dup
    @attendee.save
    assert_not duplicate_attendee.valid?
  end

  test "email validation should accept valid addresses" do
    valid_addresses = %w[user@example.com USER@foo.COM A_US-ER@foo.bar.org first.last@foo.jp alice+bob@baz.cn]
    valid_addresses.each do |valid_address|
      @attendee.email = valid_address
      assert @attendee.valid?, "#{valid_address.inspect} should be valid"
    end
  end

  test "email validation should reject invalid addresses" do
    invalid_addresses = %w[user@example,com user_at_foo.org user.name@example. foo@bar_baz.com foo@bar+baz.com]
    invalid_addresses.each do |invalid_address|
      @attendee.email = invalid_address
      assert_not @attendee.valid?, "#{invalid_address.inspect} should be invalid"
    end
  end

  test "phone should be valid" do
    @attendee.phone = "123456789"
    assert_not @attendee.valid?
    @attendee.phone = "12345678901"
    assert_not @attendee.valid?
    @attendee.phone = "1234567890"
    assert @attendee.valid?
  end

  test "credit card info should be present and valid length" do
    @attendee.credit_card_info = ""
    assert_not @attendee.valid?
    @attendee.credit_card_info = "123456789012345"
    assert_not @attendee.valid?
    @attendee.credit_card_info = "12345678901234567"
    assert_not @attendee.valid?
  end
end
