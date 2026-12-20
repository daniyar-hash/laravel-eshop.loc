<?php

use Livewire\Component;
use Livewire\Attributes\Title;
use Livewire\Attributes\Layout;
use App\Models\User;
use Livewire\WithPagination;
new 
#[Layout('layouts::admin')] 
#[Title('Users List')]
class extends Component
{
    use WithPagination;

    public function deleteUser(User $user)
    {
        // $orderId = $user->orders()->pluck('id');
        // DB::table('order_products')->whereIn('order_id', $orderId)->delete();
        // $user->orders()->delete();
        // $user->delete();
       
        // $user->orders()->delete();
        // $user->delete();
        try {
             DB::beginTransaction();
             $user->orders()->update(['user_id' => null]);
             $user->delete();

             DB::commit();
             $this->js("toastr.success('User deleting succefully!')");
             return;
        } catch (\Exception $e) {
            DB::rollback();
            Log::error($e->getMessage());
            $this->js("toastr.error('Error! User is not deleting')");
        }
                

      

    }


    public function render()
    {

        $users = User::query()->orderBy('id','desc')->paginate(5);
        return $this->view(compact('users'));
    }

}
?>

<div class="row">
    <div class="col-12 mb-4 position-relative">
        <div class="update-loading" wire:loading>
            <div class="spinner-border" role="status">
                <span class="sr-only">Loading...</span>
            </div>
        </div>

        <div class="card shadow mb-4">
            <div class="card-header py-3">
                <a href="{{ route('admin.users.create')}}"
                 class="btn btn-primary" wire:navigate>Add User</a>
            </div>

            <div class="card-body">
                 <div class="table-responsive">
                    <table class="table table-bordered">
                        <thead>
                            <tr>
                                <th style="width:10%">Id</th>
                                <th>Name</th>
                                <th>Email</th>
                                <th>Is Admin</th>
                                <th>Created</th>
                                <th>Updated</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                           @foreach($users as $user)
                           <tr wire:key="{{$user->id}}">
                            <td>{{$user->id}}</td>
                            <td>{{$user->name}}</td>
                            <td>{{$user->email}}</td>
                            <td>{{$user->is_admin ? 'Yes': 'No'}}</td>
                            <td>{{$user->created_at}}</td>
                            <td>{{$user->updated_at}}</td>
                            <td>
                               
                                <a href="{{route('admin.users.edit', $user->id)}}" class="btn btn-warning btn-circle" wire:navigate>
                                    <i class="fa-solid fa-pen"></i>
                                </a>
                                @if(auth()->user()->id != $user->id)
                                <button class="btn btn-danger btn-circle" wire:loading.attr="disabled" x-on:click="window.scrollTo({ top: 0, behavior: 'smooth' })"
                                wire:confirm="Are you sure ?" wire:click="deleteUser({{$user}})">
                                    <i class="fa-solid fa-trash-can"></i>
                                </button>
                                @endif
                            </td>


                           </tr>
                           @endforeach
                        </tbody>
                    </table>
                   
                  </div>

                  {{$users->links()}}
                
            </div>
        </div>

    </div>
</div>