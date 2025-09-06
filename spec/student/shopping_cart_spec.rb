describe ShoppingCart do
  let(:bread) { Item.new("Bread", 5) }
  let(:milk) { Item.new("Milk", 6) }
  subject { ShoppingCart.new }

  it 'sum of item prices in cart match total price' do
    subject.add_item(bread)
    subject.add_item(milk)
    expect(subject.total).to eq(11)
  end

  it 'confirms if cart is empty' do
    subject.add_item(bread)
    subject.remove_item(bread)
    expect(subject.items.empty?).to be_truthy
  end

  it 'confirms specific items are in cart' do
    subject.add_item(bread)
    subject.add_item(milk)
    expect(subject.items).to include(bread, milk)
  end

  it 'raises error if you try to add an item after checkout' do
    subject.add_item(bread)
    subject.checkout!   
    expect { subject.add_item(milk) }.to raise_error('Cart already checked out')
  end

  it 'cart total to change when new item is added' do
    expect{ subject.add_item(bread)}.to change{ subject.total }.by(5)
  end
end
