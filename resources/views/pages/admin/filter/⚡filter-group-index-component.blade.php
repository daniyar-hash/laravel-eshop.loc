<?php

use Livewire\Component;
use Livewire\Attributes\Title;
use Livewire\Attributes\Layout;
use App\Models\FilterGroup;
use App\Models\Filter;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;

new

#[Layout('layouts::admin')] 
#[Title('Filter Group List')]
class extends Component
{


    public function deleteFilterGroup(FilterGroup $filter_group)
    {
        try {

             DB::beginTransaction();
             DB::table('filter_products')
             ->where('filter_group_id', '=', $filter_group->id)
             ->delete();
             Filter::query()
             ->where('filter_group_id', '=', $filter_group->id)
             ->delete();
             DB::table('category_filters')
             ->where('filter_group_id', '=', $filter_group->id)
             ->delete();
            
            $filter_group->delete();
             DB::commit();
             $this->js("toastr.success('Filter group removed!')");
             return;
        } catch (\Exception $e) {
            DB::rollback();
            Log::error($e->getMessage());
            $this->js("toastr.error('Error! Product is not deleting')");
        }
    }

    public function render()
        {

            $filter_groups = FilterGroup::all();
            return $this->view(compact('filter_groups'));
        }
}
?>

<div class="row">
    <div class="col-12 mb-4 position-relative">

        


        <div class="card shadow mb-4">
            <div class="card-header py-3">
                <a href="{{ route('admin.filter-groups.create')}}" class="btn btn-primary" wire:navigate>Add Filter group</a>
            </div>
            <div class="card-body">
                 <div class="table-responsive">
                    <table class="table table-bordered">
                        <thead>
                            <tr>
                                <th style="width:10%">Id</th>
                                <th>Title</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                           @foreach($filter_groups as $filter_group)
                           <tr wire:key="{{$filter_group->id}}">
                            <td>{{$filter_group->id}}</td>
                            <td>{{$filter_group->title}}</td>
                            <td>
                               
                                <a href="{{route('admin.filter-groups.edit', $filter_group)}}" class="btn btn-warning btn-circle" wire:navigate>
                                    <i class="fa-solid fa-pen"></i>
                                </a>
                                <button class="btn btn-danger btn-circle" wire:loading.attr="disabled" x-on:click="window.scrollTo({ top: 0, behavior: 'smooth' })"
                                wire:confirm="Are you sure ?" wire:click="deleteFilterGroup({{$filter_group}})">
                                    <i class="fa-solid fa-trash-can"></i>
                                </button>
                            </td>


                           </tr>
                           @endforeach
                        </tbody>
                    </table>
                   
                  </div>
                
            </div>
        </div>

    </div>
</div>