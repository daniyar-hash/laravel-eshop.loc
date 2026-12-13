<?php

use Livewire\Component;
use Livewire\WithFileUploads;
use Livewire\WithPagination;
use Livewire\WithoutUrlPagination;

use App\Models\Media;



new class extends Component
{

    use WithFileUploads, WithPagination, WithoutUrlPagination;
    
    #[Validate]
    public $path;


    public function savePath()
    {
      
        $validated = $this->validate();

        $folders = date('Y') . '/' . date('m') . '/' . date('d');
        $validated['path'] = 'uploads/' . $validated['path']->store($folders);

        Media::query()->create($validated);

        $this->js("toastr.success('File uploads successfully!')");
        $this->path = null;


    }



    
    
    
    protected function rules()
    {
        return [
           
            'path' => 'required|image|mimes:jpg,jpeg,png|max:2048',
           
        ];
    }

    public function render()
    {
        $pathImages = Media::query()->orderBy('id', 'desc')->paginate(5);
        return $this->view(compact('pathImages'));
    }

    
}
?>

<div>
<!-- Button trigger modal -->
<button type="button" class="btn btn-primary" data-toggle="modal" data-target="#fileManager">
  FileManager
</button>

<!-- Modal -->
<div wire:ignore.self class="modal fade" id="fileManager" tabindex="-1" aria-labelledby="fileManager" aria-hidden="true">
  <div class="modal-dialog modal-xl">
    <div class="modal-content">
        
          <div class="update-loading" wire:loading>
                <div class="spinner-border" role="status">
                    <span class="sr-only">Loading...</span>
                </div>
          </div>


      <div class="modal-header">
        <h5 class="modal-title" id="exampleModalLabel">FileManager</h5>
         <button type="button" class="close" data-dismiss="modal" aria-label="Close">
          <span aria-hidden="true">&times;</span>
        </button>
      </div>
      <div class="modal-body">

        <div class="mb-3">
            <label for="path" class="form-label">Image</label>
            <div class="input-group mb-3">
                 <input type="file" class="form-control" wire:model="path" id="path">
                <div class="input-group-append">
                    <a class="btn btn-primary" href="#" input-group-text wire:click="savePath()">Save</a>
                </div>
            </div>
            @error('path')
            <div class="text-danger">
                {{ $message }}
            </div>
            @enderror
             <div wire:loading wire:target="path">
                    <span class="text-success">Uploading...</span>
             </div>
            @if(!$errors->has('path') && $path && $path->isPreviewable())
            <p class="text-danger">Click me for delete</p>
            <img src="{{ $path->temporaryUrl()}}" alt="" width="100"
            wire:click="removeUpload('path', '{{$path->getFilename()}}')"
            >
            @endif

        </div>   
        <div class="table-responsive">
            <table class="table table-striped table-hover table-bordered" >
                
                <tbody>
                    @if($pathImages)
                    @foreach($pathImages as $item)
                      <tr wire:key="{{$item->id}}">
                        <td>#{{$item->id}}</td>
                        <td><img src="{{asset($item->path) }}" alt="" height="50" width="50"></td>
                        <td>{{asset($item->path)}}</td>
                        <td>
                           <div x-data="{ input:'{{asset($item->path) }}', showMess:false}">

                            <div class="overflow-hidden">

                                <a @click="navigator.clipboard.writeText(input), showMess=true,
                                setTimeout(()=>showMess=false, 1000)" class="btn btn-warning"
                                title="Copy Url">
                                <i class="fa-solid fa-copy"></i>
                                </a>
                                <p x-show="showMess" @click.away="showMess = false"
                                 class="media-copied" style="display:none"> 
                                    Copied to Clipboard
                                </p>

                            </div>

                           </div>
                        </td>
                      </tr>
                      @endforeach
                    @endif
                    
                </tbody>
            
            </table>
            {{ $pathImages->links(data: ['scrollTo' =>false])}}
        </div>
      </div>
    
    </div>
  </div>
</div>


</div>