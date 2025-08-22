<?php
namespace App\Models;

class NewuserModel extends BaseModel
{
    protected $table = 'newusers';
    protected $primaryKey = 'id';
    protected $allowedFields = [
        'firstname',
        // 'lastname',
        // 'username',
        // 'email',
        // 'dial_code',
        // 'country_code',
        // 'mobile',
        // 'image',
        // 'ref_by',
        // 'balance',
        // 'demo_balance',
        // 'password',
        // 'country_name',
        // 'city',
        // 'state',
        // 'zip',
        // 'address',
        // 'status'        
    ];
    protected $useTimestamps = true;
    protected $createdField  = 'created_at';
    protected $updatedField  = 'updated_at';
}