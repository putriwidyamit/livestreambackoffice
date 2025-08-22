<?php
namespace App\Models;
 
class TaskModel extends BaseModel
{
    protected $table = 'task';
    protected $primaryKey = 'id_task';
    protected $allowedFields = [
        'title',
        'description'
    ];
    protected $useTimestamps = true;
    protected $createdField  = 'created_at';
    protected $updatedField  = 'updated_at';
}
?>   