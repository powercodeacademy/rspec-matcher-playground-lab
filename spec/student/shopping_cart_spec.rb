# frozen_string_literal: true

describe ShoppingCart do
  let(:cart) { ShoppingCart.new }
  let(:milk) { {name: "Milk", price: 3} }
  let(:eggs) { {name: "Eggs", price: 500} }

  it "is a ShoppingCart instance" do 
    expect(cart.class).to eq(ShoppingCart) 
  end

  it "starts with an empty cart" do 
    expect(cart.empty?).to be_truthy 
  end

  it "cannot be checked out if empty" do 
    expect { cart.checkout! }.to raise_error("Cart is empty")
  end
  
  context "cart is not empty and not checked out" do 
    before(:each) do 
      cart.add_item(eggs) 
    end
    
    it "can add items to cart" do 
      expect(cart.items).to include(eggs)
    end

    it "can remove items from cart" do 
      cart.add_item(milk) 
      expect { cart.remove_item(milk) }.to change { cart.items.count }.from(2).to(1) 
    end
  end
end
