require "test_helper"

class AdverseInteractionTest < ActiveSupport::TestCase
  setup do
    @med1 = medications(:one)
    @med2 = medications(:two)
  end

  test "should be valid with all required attributes" do
    interaction = AdverseInteraction.new(
      medication1: @med1,
      medication2: @med2,
      description: "Increased risk of bleeding",
      severity: "moderate"
    )
    assert interaction.valid?
  end

  test "should require medication1" do
    interaction = AdverseInteraction.new(
      medication2: @med2,
      description: "Increased risk of bleeding",
      severity: "moderate"
    )
    assert_not interaction.valid?
  end

  test "should require medication2" do
    interaction = AdverseInteraction.new(
      medication1: @med1,
      description: "Increased risk of bleeding",
      severity: "moderate"
    )
    assert_not interaction.valid?
  end

  test "should require description" do
    interaction = AdverseInteraction.new(
      medication1: @med1,
      medication2: @med2,
      severity: "moderate"
    )
    assert_not interaction.valid?
  end

  test "should require severity" do
    interaction = AdverseInteraction.new(
      medication1: @med1,
      medication2: @med2,
      description: "Increased risk of bleeding"
    )
    assert_not interaction.valid?
  end

  test "should validate severity inclusion" do
    interaction = AdverseInteraction.new(
      medication1: @med1,
      medication2: @med2,
      description: "Increased risk of bleeding",
      severity: "unknown"
    )
    assert_not interaction.valid?
  end
end
