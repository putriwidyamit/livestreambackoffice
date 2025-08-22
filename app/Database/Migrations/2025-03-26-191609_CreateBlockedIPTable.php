<?php

namespace App\Database\Migrations;

use CodeIgniter\Database\Migration;
use CodeIgniter\Database\RawSql;

class CreateBlockedIPTable extends Migration
{
    public function up()
    {
        $this->forge->addField([
            'id_blocked' => [
                'type' => 'INT',
                'constraint' => 11,
                'unsigned' => true,
                'auto_increment' => true,
            ],
            'ip' => [
                'type' => 'VARCHAR',
                'constraint' => '50',
            ],
            'reason' => [
                'type' => 'VARCHAR',
                'constraint' => '200',
            ],
            'created_at' => [
                'type'    => 'TIMESTAMP',
            ],
            'updated_at' => [
                'type'    => 'TIMESTAMP',
                'default' => new RawSql('CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP'),
            ],
        ]);
        $this->forge->addKey('id_blocked', true);
        $this->forge->createTable('blocked_ip');
    }

    public function down()
    {
        $this->forge->dropTable('blocked_ip');
    }
}
