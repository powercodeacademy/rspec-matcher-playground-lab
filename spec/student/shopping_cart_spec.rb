# frozen_string_literal: true

describe ShoppingCart do
  let(:cart) { ShoppingCart.new }
  it 'checks exact ShoppingCart values with equality matchers' do
    expect(ShoppingCart.new.items).to eq([])
  end

  it 'checks exact ShoppingCart values with predicate matchers' do
    expect(ShoppingCart.new).to be_empty
  end

  it 'checks exact ShoppingCart values with collection matchers' do
    expect([ShoppingCart.new, cart]).to include(cart)
  end

  it 'checks exact ShoppingCart values with error messages' do
    expect { ShoppingCart.new.items.AYOO }.to raise_error
  end

  it 'checks exact ShoppingCart values with change matcher' do
    cart1 = ShoppingCart.new
    expect { cart1.items << "x"; ShoppingCart }.to change { cart1.items.count }.by(1)
  end
end
