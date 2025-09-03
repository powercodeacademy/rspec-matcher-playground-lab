# frozen_string_literal: true

describe ShoppingCart do
  # let(:cart) { ShoppingCart.new }
  # let(:milk) { {name: "Milk", price: 3} }
  # let(:eggs) { {name: "Eggs", price: 500} }

  it "is a ShoppingCart instance" do 
    expect(ShoppingCart.new.class).to eq(ShoppingCart) 
  end
end
