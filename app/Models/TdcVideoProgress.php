<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class TdcVideoProgress extends Model
{
    use HasFactory;

    protected $table = 'tdc_video_progress';

    protected $fillable = [
        'user_id',
        'session_name',
        'selected_video_id',
        'current_time',
        'completed_videos',
    ];

    protected $casts = [
        'completed_videos' => 'array',
    ];
}
