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
  
end
