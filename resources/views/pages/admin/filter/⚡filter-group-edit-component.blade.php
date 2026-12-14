<?php

use Livewire\Component;
use Livewire\Attributes\Layout;
use Livewire\Attributes\Title;
use App\Models\Category;
use App\Models\FilterGroup;

new 
#[Layout('layouts::admin')] 
#[Title('Edit Filter Group')]
class extends Component
{
    public FilterGroup $filterGroup;
    public string $title;

    public function mount(FilterGroup $filter_group)
    {
        $this->filterGroup = $filter_group;
        $this->title = $filter_group->title;
    }

    public function save()
    {
         $validated = $this->validate([
            'title' => 'required|max:255',
          
        ]);

        $this->filterGroup->update($validated);
        session()->flash('success', 'Filter groups updating successfully!');
        $this->redirectRoute('admin.filter-groups.index', navigate:true);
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
        <h2>Edit Filter group</h2>

        <div class="card shadow mb-4">
            
            <div class="card-header py-3">
                <a href="{{route('admin.filter-groups.index')}}"
                 class="btn btn-info  rounded">Filter groups List</a>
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