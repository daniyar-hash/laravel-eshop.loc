<?php

use Livewire\Component;
use Livewire\Attributes\Title;
use Livewire\Attributes\Layout;
use App\Models\FilterGroup;
use App\Models\Filter;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;
use Livewire\WithPagination;


new

#[Layout('layouts::admin')] 
#[Title('Filter List')]
class extends Component
{

    use WithPagination;

    public function deleteFilter(Filter $filter)
    {
        try {

             DB::beginTransaction();
             DB::table('filter_products')
             ->where('filter_id', '=', $filter->id)
             ->delete();
         
            
            $filter->delete();
             DB::commit();
             $this->js("toastr.success('Filter removed!')");
             return;
        } catch (\Exception $e) {
            DB::rollback();
            Log::error($e->getMessage());
            $this->js("toastr.error('Error! Filter is not deleting')");
        }
    }


    public function render()
        {

            $filters = Filter::with('group')->paginate();
            return $this->view(compact('filters'));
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
                <a href="{{ route('admin.filters.create')}}"
                 class="btn btn-primary" wire:navigate>Add Filter</a>
            </div>
            <div class="card-body">
                 <div class="table-responsive">
                    <table class="table table-bordered">
                        <thead>
                            <tr>
                                <th style="width:10%">Id</th>
                                <th>Title</th>
                                <th>Filter Group</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                           @foreach($filters as $filter)
                           <tr wire:key="{{$filter->id}}">
                            <td>{{$filter->id}}</td>
                            <td>{{$filter->title}}</td>
                            <td>{{$filter->group->title}}</td>
                            <td>
                               
                                <a href="{{route('admin.filters.edit', $filter)}}" class="btn btn-warning btn-circle" wire:navigate>
                                    <i class="fa-solid fa-pen"></i>
                                </a>
                                <button class="btn btn-danger btn-circle" wire:loading.attr="disabled" x-on:click="window.scrollTo({ top: 0, behavior: 'smooth' })"
                                wire:confirm="Are you sure ?" wire:click="deleteFilter({{$filter}})">
                                    <i class="fa-solid fa-trash-can"></i>
                                </button>
                            </td>


                           </tr>
                           @endforeach
                        </tbody>
                    </table>
                   
                  </div>

                  {{$filters->links()}}
                
            </div>
        </div>

    </div>
</div>