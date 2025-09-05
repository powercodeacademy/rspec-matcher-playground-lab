# frozen_string_literal: true

describe ShoppingCart do
  let(:cart) {ShoppingCart.new}
  let(:item) { Item.new("Skittles", 2) }

context "initialized cart" do
  it "is cart empty" do
  expect(cart).to be_empty
  end
end

  it "add item to cart" do
   expect{cart.add_item(item)}.to change {cart.items.count }.by(1)
  end

  it "include item in shopping cart" do 
    cart.add_item(item)
    expect(cart.items).to include(item)
  end

  it "if the price is correct" do
    item = Item.new("Skittles", 2)
    expect(item.price).to eq(2)
  end

  it "raises error for price if it is not correct" do
    expect{ShoppingCart.new(nil)}.to raise_error(ArgumentError)
  end
end
