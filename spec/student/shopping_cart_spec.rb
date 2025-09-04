# frozen_string_literal: true
describe ShoppingCart do
  let(:empty_cart) { ShoppingCart.new }
  let(:cart) { ShoppingCart.new }

  before do
    5.times do |i|
      cart.add_item(Item.new("Item #{i + 1}", (i + 1) * 10))
    end
  end

  describe "#initialize"
    it "initializes with an empty array of items" do
      expect(empty_cart.items).to eq([])
    end

    it "initializes with checked_out as falsey" do
      expect(empty_cart.checked_out?).to be_falsey
    end

  describe "#add_item"
    it "adds items to the cart" do
      one_cart = ShoppingCart.new
      milk = Item.new("Milk", 3.50)
      one_cart.add_item(milk)
      expect(one_cart.items).to contain_exactly(milk)
    end

  describe "#checkout"
    it "raises error if cart is empty" do
      expect { empty_cart.checkout! }.to raise_error(RuntimeError, /Cart is empty/)
    end

    it "toggles checkout to true if cart not empty" do
      expect{ cart.checkout! }.to change { cart.checked_out? }.from(false).to(true)
    end
end
