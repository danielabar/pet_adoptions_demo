require 'rails_helper'

RSpec.describe "pets/edit", type: :view do
  let(:pet) {
    Pet.create!(
      name: "MyString",
      breed: "MyString",
      age: 1,
      description: "MyText"
    )
  }

  before(:each) do
    assign(:pet, pet)
  end

  it "renders the edit pet form" do
    render

    assert_select "form[action=?][method=?]", pet_path(pet), "post" do

      assert_select "input[name=?]", "pet[name]"

      assert_select "input[name=?]", "pet[breed]"

      assert_select "input[name=?]", "pet[age]"

      assert_select "textarea[name=?]", "pet[description]"
    end
  end
end
