<?php

use Livewire\Component;
use App\Models\User;
use Livewire\Attributes\Layout;
use Livewire\Attributes\Title;
use Livewire\WithPagination;

new 
#[Layout('layouts::admin')] 
#[Title('Edit User')]
class extends Component
{
     use WithPagination;

     public User $user;
     public $name;
     public $email;
     public $password;
     public $is_admin;

     public function mount(User $user)
     {
        $this->user = $user;
        $this->name = $user->name;
        $this->email = $user->email;
        $this->is_admin = $user->is_admin;
     }

     public function save()
     {
        $validated = $this->validate([
            'name' => 'required|max:255',
            'email' => 'required|email|max:255|unique:users,email,' . $this->user->id,
            'password' => 'nullable|min:6',
            'is_admin' => 'boolean',
        ]);

        $this->user->name = $validated['name'];
        $this->user->email = $validated['email'];
        if($validated['password']){
            $this->user->password = $validated['password'];
        }
       
        $this->user->is_admin = $validated['is_admin'];
        $this->user->save();

        session()->flash('success', 'User updated successfully!');
        $this->redirectRoute('admin.users.index', navigate:true);
     }

     

     public function render()
     {

        $user_orders = $this->user->orders()->paginate(1);

        return $this->view(compact('user_orders'));
     }







}
?>

<div class="row">
    <div class="col-12">
        
          <div class="update-loading" wire:loading wire:target="save">
                <div class="spinner-border" role="status">
                    <span class="sr-only">Loading...</span>
                </div>
          </div>
        <h2>Edit User</h2>

        <div class="card shadow mb-4">
            
            <div class="card-header py-3">
                <a href="{{route('admin.users.index')}}"
                 class="btn btn-info  rounded">Users List</a>
            </div>
            <div class="card-body">
                    <form wire:submit="save">

                        <div class="mb-3">
                            <label for="name" class="form-label required">Name</label>
                            <input type="text" class="form-control @error('name') 
                            is-invalid @enderror" id="name" placeholder="User Name"
                                    wire:model="name">
                            @error('name')
                            <div class="invalid-feedback">
                                {{ $message }}
                            </div>
                            @enderror
                        </div>

                        <div class="mb-3">
                            <label for="email" class="form-label required">Email</label>
                            <input type="text" class="form-control @error('email') 
                            is-invalid @enderror" id="email" placeholder="User Email"
                                    wire:model="email">
                            @error('email')
                            <div class="invalid-feedback">
                                {{ $message }}
                            </div>
                            @enderror
                        </div>

                        <div class="mb-3">
                            <label for="password" class="form-label required">Password</label>
                            <input type="text" class="form-control @error('password') 
                            is-invalid @enderror" id="password" placeholder="User password"
                                    wire:model="password">
                            @error('password')
                            <div class="invalid-feedback">
                                {{ $message }}
                            </div>
                            @enderror
                        </div>

                        @if(auth()->id() != $this->user->id)
                         <div class="mb-3">
                            Is Admin? 
                             <label class="switch">
                                    <input type="checkbox" wire:model="is_admin" >
                                    <span class="slider round"></span>
                              </label>
                        </div>
                        @endif

                        <div class="mb-3">
                            <button type="submit" class="btn btn-warning">
                                Save
                                    <div class="spinner-grow spinner-grow-sm" role="status" 
                                    wire:loading wire:target="save">
                                        <span class="visually-hidden">Loading...</span>
                                    </div>
                                
                            </button>
                        </div>

                    </form>
                  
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
                           @foreach($user_orders as $order)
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
                            
                            </td>
                           </tr>
                           @endforeach
                        </tbody>
                    </table>
                   
                  </div>
                   {{$user_orders->links(data: ['scrollTo'=>false]) }}



            </div>
        </div>

    </div>

</div>