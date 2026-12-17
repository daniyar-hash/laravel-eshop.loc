<?php

use Illuminate\Support\Facades\Route;
use PHPUnit\Metadata\Group;
use App\Http\Middleware\AdminMiddleware;


// Route::get('/', function () {
//     return view('welcome');
// });


Route::livewire('/', 'pages::main.home')->name('home');
Route::livewire('/category/{slug}', 'pages::product.category')->name('category');
Route::livewire('/product/{slug}', 'pages::product.product')->name('product');
Route::livewire('/cart', 'pages::user.cart')->name('cart');
Route::livewire('/checkout', 'pages::user.checkout')->name('checkout');
Route::livewire('/search', 'pages::search.search-component')->name('search');

Route::middleware('guest')->group(function(){
    Route::livewire('/login', 'pages::user.login')->name('login');
    Route::livewire('/register', 'pages::user.register')->name('register');

});

Route::middleware('auth')->group(function(){
    Route::get('/logout', function(){
        auth()->logout();
        return redirect()->route('login');
    })->name('logout');

    Route::livewire('/account', 'pages::user.account-component')->name('account');
    Route::livewire('/change-account', 'pages::user.change-account-component')->name('change-account');
    Route::livewire('/orders', 'pages::user.orders-component')->name('orders');
    Route::livewire('/order-show/{id}', 'pages::user.order-show-component')->name('order-show');
});


Route::prefix('admin')
->middleware('admin')
->name('admin.')
->group(function(){

    Route::livewire('/', 'pages::admin.home-component')->name('home');

    Route::livewire('/categories', 'pages::admin.category.category-index-component')
    ->name('categories.index');
     Route::livewire('/categories/create', 'pages::admin.category.category-create-component')
     ->name('categories.create');
     Route::livewire('/categories/{category}/edit', 'pages::admin.category.category-edit-component')
    ->name('categories.edit');


    Route::livewire('/products', 'pages::admin.product.product-index-component')
    ->name('products.index');
     Route::livewire('/products/create', 'pages::admin.product.product-create-component')
     ->name('products.create');
     Route::livewire('/products/{product}/edit', 'pages::admin.product.product-edit-component')
    ->name('products.edit');


    Route::livewire('/filter-groups', 'pages::admin.filter.filter-group-index-component')
    ->name('filter-groups.index');
     Route::livewire('/filter-groups/create', 'pages::admin.filter.filter-group-create-component')
    ->name('filter-groups.create');
     Route::livewire('/filter-groups/{filter_group}/edit', 'pages::admin.filter.filter-group-edit-component')
    ->name('filter-groups.edit');

    Route::livewire('/filters', 'pages::admin.filter.filter-index-component')
    ->name('filters.index');
     Route::livewire('/filters/create', 'pages::admin.filter.filter-create-component')
    ->name('filters.create');
     Route::livewire('/filters/{filter}/edit', 'pages::admin.filter.filter-edit-component')
    ->name('filters.edit');

    Route::livewire('/orders', 'pages::admin.order.order-index-component')
    ->name('orders.index');
    Route::livewire('/orders/{order}/edit', 'pages::admin.order.order-edit-component')
    ->name('orders.edit');

    Route::livewire('/users', 'pages::admin.user.user-index-component')
    ->name('users.index');
    Route::livewire('/users/create', 'pages::admin.user.user-create-component')
    ->name('users.create');
    Route::livewire('/users/{user}/edit', 'pages::admin.user.user-edit-component')
    ->name('users.edit');
    

});
