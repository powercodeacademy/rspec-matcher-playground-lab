# frozen_string_literal: true

describe ShoppingCart do
  it 'starts with a total of zero' do
    cart = ShoppingCart.new
    expect(cart.total).to eq(0)
  end

  it 'is empty when created' do
    cart = ShoppingCart.new
    expect(cart.items).to be_empty
  end

  it 'includes added items' do
    cart = ShoppingCart.new
    item = Item.new('Apple', 1)
    cart.add_item(item)
    expect(cart.items).to include(item)
  end

  it 'raises an error when checking out an empty cart' do
    cart = ShoppingCart.new
    expect { cart.checkout! }.to raise_error(RuntimeError, 'Cart is empty')
  end

  it 'changes the number of items when adding an item' do
    cart = ShoppingCart.new
    item = Item.new('Apple', 1)
    expect { cart.add_item(item) }.to change { cart.items.count }.by(1)
  end
end
