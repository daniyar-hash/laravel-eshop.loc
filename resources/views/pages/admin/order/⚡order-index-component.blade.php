<?php

use Livewire\Component;
use Livewire\Attributes\Title;
use Livewire\Attributes\Layout;
use App\Models\Order;
use Livewire\WithPagination;

new 
#[Layout('layouts::admin')] 
#[Title('Orders')]
class extends Component
{
   use WithPagination;

    public function deleteOrder(Order $order)
        {
            try {

                DB::beginTransaction();
                $order->orderProducts()->delete();
                $order->delete();
                DB::commit();
                $this->js("toastr.success('Order removed!')");
                return;
            } catch (\Exception $e) {
                DB::rollback();
                Log::error($e->getMessage());
                $this->js("toastr.error('Error! Order is not deleting')");
            }
        }

   public function render()
   {

     $orders = Order::query()->orderBy('id', 'desc')->paginate();
     return $this->view(compact('orders'));
   }

}
?>

<div class="row">
    <div class="col-12 mb-4 position-relative">
         <div class="update-loading" wire:loading wire:target.except="deleteProduct">
                <div class="spinner-border" role="status">
                    <span class="sr-only">Loading...</span>
                </div>
          </div>
        <div class="card shadow mb-4">
            <div class="card-header py-3">
                <h2>Orders List</h2>
            </div>
            <div class="card-body">
                 <div class="table-responsive">
                    <table class="table table-bordered">
                        <thead>
                            <tr>
                                <th>Id</th>
                                <th>Email</th>
                                <th>Total</th>
                                <th>Status</th>
                                <th>Created At</th>
                                <th>Updated At</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                           @foreach($orders as $order)
                           <tr wire:key="{{$order->id}}">
                            <td>{{$order->id}}</td>
                            <td>{{$order->email}}</td>
                            <td>{{$order->total}}</td>
                            <td>{{$order->status ? 'Completed' : 'New'}}</td>
                            <td>{{$order->created_at}}</td>
                            <td>{{$order->updated_at}}</td>
                            <td>
                                <a href="{{route('admin.orders.edit', $order->id)}}" class="btn btn-info btn-circle" wire:navigate>
                                    <i class="fa-regular fa-eye"></i>
                                </a>
                              
                                <button class="btn btn-danger btn-circle" wire:loading.attr="disabled" x-on:click="window.scrollTo({ top: 0, behavior: 'smooth' })"
                                wire:confirm="Are you sure ?" wire:click="deleteOrder({{$order->id}})">
                                    <i class="fa-solid fa-trash-can"></i>
                                </button>
                            </td>
                           </tr>
                           @endforeach
                        </tbody>
                    </table>
                   
                  </div>
                   {{$orders->links()}}
            </div>
        </div>

    </div>
</div>