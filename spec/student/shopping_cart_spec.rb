# frozen_string_literal: true

describe ShoppingCart do
  # let(:cart) { ShoppingCart.new }
  let(:milk) { {name: "Milk", price: 3} }
  let(:eggs) { {name: "Eggs", price: 500} }

  it "is a ShoppingCart instance" do 
    expect(ShoppingCart.new.class).to eq(ShoppingCart) 
  end

  it "starts with an empty cart" do 
    expect(ShoppingCart.new.empty?).to be_truthy 
  end

  it "cannot be checked out if empty" do 
    expect { ShoppingCart.new.checkout! }.to raise_error("Cart is empty")
  end

  it "can remove items from cart" do 
    expect(ShoppingCart.new.add_item(eggs).add_item(milk).remove_item(eggs)).to contain_exactly(milk) 
  end
end
