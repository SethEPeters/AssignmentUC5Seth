class ProductsController < ApplicationController
  def index
    @products = Product.includes(:category).all
  end
  def show
    @product = Product.find(params[:id]) # Find the product with the primary key mentioned in the URL.
  end
end
