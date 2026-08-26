# frozen_string_literal: true

describe ShoppingCart do
  let(:apple) { Item.new('apple', 3) }
  let(:poptart) { Item.new('poptarts', 4) }
  let(:frozen_pizza) { Item.new('red barron', 7) }

  context 'cart creation' do
    it 'is created with an empty cart' do
      expect(subject.empty?).to be_truthy
    end

    it 'is created with checked_out set to false' do
      expect(subject.checked_out?).to be_falsy
    end
  end

  describe '#add_item and #remove_item' do
    it 'can add item to cart' do
      expect { subject.add_item(apple) }.to change { subject.items.count }.by(1)
    end

    it 'can remove item from cart' do
      subject.add_item(apple)
      subject.add_item(poptart)
      subject.add_item(frozen_pizza)
      subject.remove_item(apple)

      expect(subject.items).to contain_exactly(poptart, frozen_pizza)
    end

    it 'raises error if cart is checked out' do
      subject.add_item(apple)
      subject.checkout!
      
      expect { subject.add_item(poptart) }.to raise_error('Cart already checked out')
    end

    it "properly calculates cart's total" do
      subject.add_item(apple)
      subject.add_item(poptart)
      subject.add_item(frozen_pizza)

      expect(subject.total).to eq(14)
    end
  end
end
