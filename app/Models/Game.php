<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class Game extends Model
{
    use HasFactory;

    protected $fillable = ['title', 'category', 'image_path', 'type', 'is_free', 'price', 'popularity', 'info', 'images', 'file_size_mb', 'download_link'];

    public function gallery()
    {
        return $this->hasMany(GameImage::class);
    }

    public function comments()
    {
        return $this->hasMany(Comment::class)->latest();
    }
}
