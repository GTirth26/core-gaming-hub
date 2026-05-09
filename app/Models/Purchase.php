<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Purchase extends Model
{
    protected $fillable = [
        'game_title',
        'customer_name',
        'email',
        'contact',
        'price',
        'official_link',
        'redirect_choice'
    ];
}
