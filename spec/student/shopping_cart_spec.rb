# frozen_string_literal: true

describe ShoppingCart do
  let(:cart) { ShoppingCart.new }
  let(:apple) { Item.new('Apple', 1.5) }
  let(:bread) { Item.new('Bread', 3.0) }

  it "calculates the correct total using an equality matcher" do
    cart.add_item(apple)
    cart.add_item(bread)
    expect(cart.total).to eq(4.5)
  end

  it "is empty when no items have been added, using a predicate matcher" do
    expect(cart).to be_empty
  end

  it "includes an added item, using a collection matcher" do
    cart.add_item(apple)
    expect(cart.items).to include(apple)
  end

  it "raises an error when checking out an empty cart, using an error matcher" do
    expect { cart.checkout! }.to raise_error('Cart is empty')
  end

  it "changes the item count when an item is added, using a change matcher" do
    expect { cart.add_item(apple) }.to change { cart.items.count }.from(0).to(1)
  end
end
