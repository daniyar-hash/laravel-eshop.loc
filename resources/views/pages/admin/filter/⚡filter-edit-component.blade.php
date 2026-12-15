<?php

use Livewire\Component;
use App\Models\FilterGroup;
use App\Models\Filter;
use Livewire\Attributes\Layout;
use Livewire\Attributes\Title;

new

#[Layout('layouts::admin')] 
#[Title('Edit Filter')]
class extends Component
{
    public string $title;
    public $filter_group_id;
    public Filter $filter;


    public function mount(Filter $filter)
    {
        $this->filter = $filter;
        $this->title = $filter->title;
        $this->filter_group_id = $filter->filter_group_id;
    }


       public function save()
    {

        $validated = $this->validate([
            'title' => 'required|max:255',
            'filter_group_id' => 'required|exists:filter_groups,id'
            ]);
       
        $this->filter->update($validated);
        session()->flash('success', 'Filter updated successfully!');
        $this->redirectRoute('admin.filters.index', navigate:true);



    }

    public function render()
    {
        $filter_groups = FilterGroup::all();
        return $this->view(compact('filter_groups'));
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
        <h2>Edit Filter</h2>

        <div class="card shadow mb-4">
            
            <div class="card-header py-3">
                <a href="{{route('admin.filters.index')}}"
                 class="btn btn-info  rounded">Filters List</a>
            </div>
            <div class="card-body">
                    <form wire:submit="save">

                        <div class="mb-3">
                            <label for="title" class="form-label required">Title</label>
                            <input type="text" class="form-control @error('title') is-invalid @enderror" id="title" placeholder="Filter Groups title"
                                    wire:model="title">
                            @error('title')
                            <div class="invalid-feedback">
                                {{ $message }}
                            </div>
                            @enderror
                        </div>

                        
                        <div class="mb-3">
                            <label for="filter_group_id" class="form-label required">Title</label>
                            <select wire:model="filter_group_id" id="filter_group_id"
                              class="custom-select @error('filter_group_id') is-invalid @enderror">
                              <option value="">Select Filter...</option>
                              @foreach ($filter_groups as $filter_group)
                                  <option value="{{$filter_group->id}}"
                                     wire:key="{{$filter_group->id}}">{{$filter_group->title}}</option>
                              @endforeach
                              
                            </select>

                            @error('filter_group_id')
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