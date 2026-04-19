require 'rails_helper'

RSpec.describe "pets/show", type: :view do
  before(:each) do
    assign(:pet, Pet.create!(
      name: "Name",
      breed: "Breed",
      age: 2,
      description: "MyText"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Name/)
    expect(rendered).to match(/Breed/)
    expect(rendered).to match(/2/)
    expect(rendered).to match(/MyText/)
  end
end
