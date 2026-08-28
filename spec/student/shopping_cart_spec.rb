# frozen_string_literal: true

describe ShoppingCart do
  it "starts with no items" do
    cart = ShoppingCart.new

    expect(cart.items).to eq([])
  end

  it "starts empty" do
    cart = ShoppingCart.new

    expect(cart.items).to be_empty
  end

  it "includes an added item" do
    cart = ShoppingCart.new
    item = Item.new("Book", 10)

    cart.add_item(item)

    expect(cart.items).to include(item)
  end

  it "raises an error when checking out an empty cart" do
    cart = ShoppingCart.new

    expect { cart.checkout! }.to raise_error("Cart is empty")
  end

  it "changes the number of items when an item is added" do
    cart = ShoppingCart.new
    item = Item.new("Book", 10)

    expect { cart.add_item(item) }.to change { cart.items.count }.by(1)
  end
end