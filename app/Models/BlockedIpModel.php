<?php
namespace App\Models;

class BlockedIpModel extends BaseModel
{
    protected $table = 'blocked_ip';
    protected $primaryKey = 'id_blocked';
    protected $allowedFields = [
        'ip',
        'reason'
    ];
    protected $useTimestamps = true;
    protected $createdField  = 'created_at';
    protected $updatedField  = 'updated_at';
}