# frozen_string_literal: true

describe ShoppingCart do
  it 'starts with a total of zero' do
    cart = ShoppingCart.new
    expect(cart.total).to eq(0)
  end
end
