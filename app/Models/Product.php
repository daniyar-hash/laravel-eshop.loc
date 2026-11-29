<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Casts\Attribute;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Cviebrock\EloquentSluggable\Sluggable;


class Product extends Model
{
     use Sluggable;

    protected $fillable = ['title', 'category_id', 'excerpt', 'content', 'price', 
    'old_price', 'is_hit', 'is_new' ,'image', 'gallery'];

    

    public function category():BelongsTo
    {
        return $this->belongsTo(Category::class);
    }

     public function sluggable(): array
    {
        return [
            'slug' => [
                'source' => 'title'
            ]
        ];
    }



    protected function gallery(): Attribute
    {
         return Attribute::make(
            get: fn ($value) => $value ? json_decode($value, true):[],
            set: fn($value) => $value ? json_encode($value): null 
                
        );


         
    }

    public function getImage()
    {
        return $this->image ?: 'assets/img/no-image.png';
    }

}
