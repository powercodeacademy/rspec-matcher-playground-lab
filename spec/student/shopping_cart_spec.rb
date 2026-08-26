require 'item'
require 'shopping_cart'

describe ShoppingCart do
  let(:cart) { ShoppingCart.new }
  let(:milk) { Item.new('Milk', 5) }
  let(:chocolate) { Item.new('Chocolate', 10) }
 
  describe '#predicatematcher' do
  it 'is empty when created' do
        expect(cart).to be_empty
      end
    end

  describe '#equalitymatcher' do
     it 'matches the total for the items in the cart' do
       cart.add_item(milk)
       cart.add_item(chocolate)

        expect(cart.total).to eq(15)
      end
    end

  describe '#collectionmatcher' do
    it 'includes the added items' do
      cart.add_item(milk)
      cart.add_item(chocolate)
        
        expect(cart.items).to include(milk, chocolate)
    end
  end

  describe '#errormatcher' do
  it 'raises an error when an item is missing from the cart' do
        expect { ShoppingCart.create!(item: nil) }.to raise_error
      end

  it 'raises an error when adding an item after checkout' do
    cart.add_item(milk)
    cart.checkout!

    expect { cart.add_item(chocolate).to raise_error('Cannot add item, cart already checked out')}
  end
end

  describe '#changematcher' do
    it 'increases the item count by 1' do
        expect { cart.add_item(milk) }.to change { cart.items.count}.by (1) 
      end
    end
  end