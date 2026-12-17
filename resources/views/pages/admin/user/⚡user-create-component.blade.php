<?php

use Livewire\Component;
use App\Models\User;
use Livewire\Attributes\Layout;
use Livewire\Attributes\Title;

new
#[Layout('layouts::admin')] 
#[Title('Create User')]
class extends Component
{
    public $name;
    public $email;
    public $password;
    public bool $is_admin = false;

    public function save()
    {
        $validated = $this->validate([
            'name' => 'required|max:255',
            'email' => 'required|email|max:255|unique:users,email',
            'password' => 'required|min:6',
            'is_admin' => 'boolean',
        ]);

        $user = new User();
        $user->name = $validated['name'];
        $user->email = $validated['email'];
        $user->password = $validated['password'];
        $user->is_admin = $validated['is_admin'];
        $user->save();

        session()->flash('success', 'User created successfully!');
        $this->redirectRoute('admin.users.index', navigate:true);
    }



};
?>
<div class="row">
    <div class="col-12">
        
          <div class="update-loading" wire:loading wire:target="save">
                <div class="spinner-border" role="status">
                    <span class="sr-only">Loading...</span>
                </div>
          </div>
        <h2>Create User</h2>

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

                        <div class="mb-3">
                            Is Admin? 
                             <label class="switch">
                                    <input type="checkbox" wire:model="is_admin" >
                                    <span class="slider round"></span>
                              </label>
                            @error('is_admin')
                            <div class="invalid-feedback">
                                {{ $message }}
                            </div>
                            @enderror
                        </div>

                 

  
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
    </div>

</div>