<?php

namespace App\Controllers;

use App\Models\UserModel;
use App\Models\UserGroupModel;
use App\Models\BlockedIpModel;

class Tools extends BaseController
{
    private UserModel $user_model;
    private UserGroupModel $group_model;
    private BlockedIpModel $blocked_model;

    function __construct()
    {
        $this->user_model = new UserModel();
        $this->group_model = new UserGroupModel();
        $this->blocked_model = new BlockedIpModel();
    }

    public function index()
    {

    }

    public function Maker()
    {
        $data['title'] = [
            'module' => lang("App.maker_page_title"),
            'page'   => lang("App.maker_page_subtitle"),
            'icon'  => 'fas fa-tools'
        ];

        $data['breadcrumb'] = [
            ['title' => lang("App.menu_dashboard"), 'route' => "/home", 'active' => false],
            ['title' => lang("App.maker_page_title"), 'route'  => "", 'active' => true]
        ];

        $data['btn_add'] = [
            'title' => lang("App.maker_page_btn_add"),
            'route'   => '/group/add',
            'class'   => 'btn btn-lg btn-primary float-md-right',
            'icon'  => 'fas fa-plus'
        ];

        $db = db_connect('default');
        $tables = $db->listTables();
        $ddl_data = [];
        foreach ($tables as $table) {
            $query = $db->query("SHOW CREATE TABLE `$table`");
            $result = $query->getRowArray();
            $ddl_data[$table] = [
                'table' => $table,
                'ddl' => $result['Create Table'] ?? ''
            ];
        }

        $data['prefix'] = strtolower(getenv('database.default.DBPrefix'));
        $data['tables'] = $ddl_data;

        echo view(getenv('theme.backend.path').'form/tools/maker',$data);
    }

    public function Menu()
    {
        $data['title'] = [
            'module' => lang("App.maker_menu_title"),
            'page'   => lang("App.maker_menu_subtitle"),
            'icon'  => 'fas fa-sitemap'
        ];

        $data['breadcrumb'] = [
            ['title' => lang("App.menu_dashboard"), 'route' => "/home", 'active' => false],
            ['title' => lang("App.maker_menu_title"), 'route'  => "", 'active' => true]
        ];

        $data['btn_add'] = [
            'title' => lang("App.maker_page_btn_add"),
            'route'   => '/group/add',
            'class'   => 'btn btn-lg btn-primary float-md-right',
            'icon'  => 'fas fa-plus'
        ];

        echo view(getenv('theme.backend.path').'form/tools/menu',$data);
    }

    public function Ip()
    {
        $data['title'] = [
            'module' => lang("App.maker_ip_title"),
            'page'   => lang("App.maker_ip_subtitle"),
            'icon'  => 'fas fa-network-wired'
        ];

        $data['breadcrumb'] = [
            ['title' => lang("App.menu_dashboard"), 'route' => "/home", 'active' => false],
            ['title' => lang("App.maker_ip_title"), 'route'  => "", 'active' => true]
        ];

        $data['btn_add'] = [
            'title' => lang("App.maker_page_btn_add"),
            'route'   => '/group/add',
            'class'   => 'btn btn-lg btn-primary float-md-right',
            'icon'  => 'fas fa-plus'
        ];

        if ($this->request->getMethod() === 'GET') {
            $db = db_connect('default');
            $data['ips'] = $db->query("
                SELECT user, ip, COUNT(*) AS count
                FROM (
                    SELECT user, ip 
                    FROM wg_activity 
                    ORDER BY id_activity DESC 
                    LIMIT 1000
                ) AS register
                GROUP BY user, ip
                ORDER BY count DESC
                LIMIT 50
            ")->getResultArray();

            $data['accessGraph']['data'] = $db->query("
                SELECT DATE(created_at) AS day, COUNT(*) AS access
                FROM wg_activity
                WHERE 
                    YEAR(created_at) = YEAR(CURRENT_DATE()) 
                    AND MONTH(created_at) = MONTH(CURRENT_DATE())
                GROUP BY day
                ORDER BY day ASC
            ")->getResultArray();

            $data['blocked'] = $this->blocked_model->orderBy('created_at','ASC')->findAll();
        }

        if ($this->request->getMethod() === 'POST') {
            if(env('demo.mode')??false){
                return $this->response->setJSON(['error' => lang("App.general_demo_mode"),'csrf_token' => csrf_hash()])->setStatusCode(200);
            }

            $requestData = $this->request->getJSON(true);

            if (!isset($requestData['ip']) || !isset($requestData['reason']) || !isset($requestData['action'])) {
                return $this->response->setJSON([
                    'error' => 'Has null or missing data',
                    'csrf_token' => csrf_hash()
                ])->setStatusCode(400);
            }

            $ret = false;

            if($requestData['action'] == 'add'){
                $ret =  $this->blocked_model->save([
                    'ip' => $requestData['ip'],
                    'reason' => $requestData['reason']
                ]);
            }

            if($requestData['action'] == 'remove'){
                $ret = $this->blocked_model->where("ip", $requestData['ip'])->delete();
            }

            if($ret){
                return $this->response->setJSON([
                    'success' => 'Saved successfully',
                    'csrf_token' => csrf_hash()
                ]);
            }else{
                return $this->response->setJSON([
                    'error' => 'Error when processing.',
                    'csrf_token' => csrf_hash()
                ])->setStatusCode(400);
            }
        }

        echo view(getenv('theme.backend.path').'form/tools/ip',$data);
    }

    public function ReadJson()
    {
        $filePath = APPPATH . 'Views/menus/Backend.json';

        if (!file_exists($filePath)) {
            return $this->response->setJSON(['error' => 'File not found'])->setStatusCode(404);
        }

        $jsonContent = file_get_contents($filePath);

        $data = json_decode($jsonContent, true);
        if (json_last_error() !== JSON_ERROR_NONE) {
            return $this->response->setJSON(['error' => 'JSON invalid'])->setStatusCode(400);
        }

        return $this->response->setJSON($data);
    }

    public function WriteJson()
    {
        if(env('demo.mode')??false){
            return $this->response->setJSON(['error' => lang("App.general_demo_mode"),'csrf_token' => csrf_hash()])->setStatusCode(200);
        }

        $filePath = APPPATH . 'Views/menus/Backend.json';

        $requestData = $this->request->getJSON(true);

        if (!isset($requestData['jsonData']) || !is_array($requestData['jsonData'])) {
            return $this->response->setJSON([
                'error' => 'Invalid format expected as array.',
                'csrf_token' => csrf_hash()
            ])->setStatusCode(400);
        }

        $jsonString = json_encode($requestData['jsonData'], JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE);

        if (file_put_contents($filePath, $jsonString) === false) {
            return $this->response->setJSON([
                'error' => 'Failed to write to file',
                'csrf_token' => csrf_hash()
            ])->setStatusCode(500);
        }

        return $this->response->setJSON([
            'success' => 'JSON updated successfully',
            'csrf_token' => csrf_hash()
        ]);
    }

    public function Generate()
    {
        helper('filesystem');

        $requestData = $this->request->getJSON(true);

        if (!isset($requestData['jsonData']) || !is_array($requestData['jsonData'])) {
            return $this->response->setJSON([
                'error' => 'Invalid format, expected an array.',
                'csrf_token' => csrf_hash()
            ])->setStatusCode(400);
        }

        $basePath = WRITEPATH . 'maker/';
        $publicPath = FCPATH . 'maker/';
        $randomFolder = bin2hex(random_bytes(4));
        $makerPath = $basePath . $randomFolder . '/';

        $className = $requestData['jsonData']['classMaker']??'';
        $routeName = strtolower($className);

        $structure = [
            "Config",
            "Controllers",
            "Models",
            "Views/{$routeName}"
        ];

        $langArr = $requestData['jsonData']['langJsonMaker'];

        foreach ($langArr as $lang => $items) {
            $languagePath = "Language/{$lang}";
            if (!in_array($languagePath, $structure)) {
                $structure[] = $languagePath;
            }
        }

        foreach ($structure as $dir) {
            mkdir($makerPath . $dir, 0777, true);
        }

        $files = [
            "app.json",
            "index.html",
            "install_db.sql",
            "uninstall_db.sql",
            "update_db.sql",
            "Config/Routes.php",
            "Controllers/{$className}.php",
            "Models/{$className}Model.php",
            "Views/{$routeName}/form.php",
            "Views/{$routeName}/index.php"
        ];

        foreach ($langArr as $lang => $items) {
            $languagePath = "Language/{$lang}/App.php";
            if (!in_array($languagePath, $files)) {
                $files[] = $languagePath;
            }
        }

        $langTemp = "<?php
        return [
            // MENUS
            \"menu_{$routeName}\" => \"{{SIDEBAR}}\",
            \"menu_{$routeName}_list\" => \"{{LIST}}\",
            \"menu_{$routeName}_add\" => \"{{ADD}}\",
            \"menu_{$routeName}_edit\" => \"Edit\",
            \"menu_{$routeName}_delete\" => \"Delete\",
            // MODULES
            \"form_{$routeName}_title\" => \"{{TITLE}}\",
            \"form_{$routeName}_subtitle\" => \"List All\",
            \"form_{$routeName}_add\" => \"Add\",
            \"form_{$routeName}_add_subtitle\" => \"Add New\",
            \"form_{$routeName}_edit\" => \"Edit\",
            \"form_{$routeName}_delete\" => \"Delete\",
            \"form_{$routeName}_btn_save\" => \"Save\",
            \"form_{$routeName}_btn_back\" => \"Back\",
            \"alert_{$routeName}_add\" => \"Added successfully!\",
            \"alert_{$routeName}_edit\" => \"Successfully edited!\",
            \"alert_{$routeName}_delete\" => \"Successfully deleted!\",
            // GRID
            \"grid_{$routeName}_options\" => \"Options\",
            {{GRID}}
        ];";

        $removeKeys = ["Sidebar", "Add", "List"];

        $requestData['jsonData']['appJsonMaker']['directory'] = $className;
        foreach ($files as $file) {
            $fileContent = "";
            if($file == "app.json"){
                $fileContent = json_encode($requestData['jsonData']['appJsonMaker']??'',JSON_PRETTY_PRINT);
            }
            if($file == "Controllers/{$className}.php"){
                $fileContent = $requestData['jsonData']['controllerMaker']??'';
            }
            if($file == "Config/Routes.php"){
                $fileContent = $requestData['jsonData']['routeMaker']??'';
            }
            if($file == "Models/{$className}Model.php"){
                $fileContent = $requestData['jsonData']['modelMaker']??'';
            }
            if($file == "Views/{$routeName}/index.php"){
                $fileContent = $requestData['jsonData']['indexMaker']??'';
            }
            if($file == "Views/{$routeName}/form.php"){
                $fileContent = $requestData['jsonData']['formMaker']??'';
            }
            if($file == "install_db.sql"){
                $fileContent = $requestData['jsonData']['sqlInstallMaker']??'';
            }
            if($file == "uninstall_db.sql"){
                $fileContent = $requestData['jsonData']['sqlUninstallMaker']??'';
            }
            if($file == "update_db.sql"){
                $fileContent = $requestData['jsonData']['sqlUpdateMaker']??'';
            }
            if (strpos($file, "Language/") === 0) {
                $parts = explode("/", $file);
                if (isset($parts[1])) {
                    $fileContent = $langTemp;
                    foreach ($langArr[$parts[1]] as $item) {
                        if (isset($item["Sidebar"])) {
                            $fileContent = str_replace("{{SIDEBAR}}", $item["Sidebar"], $fileContent);
                            $fileContent = str_replace("{{TITLE}}", $item["Sidebar"], $fileContent);
                        }
                        if (isset($item["Add"])) {
                            $fileContent = str_replace("{{ADD}}", $item["Add"], $fileContent);
                        }
                        if (isset($item["List"])) {
                            $fileContent = str_replace("{{LIST}}", $item["List"], $fileContent);
                        }
                    }
                    if (isset($langArr[$parts[1]])) {
                        $langArr[$parts[1]] = array_filter($langArr[$parts[1]], function ($item) use ($removeKeys) {
                            return !in_array(key($item), $removeKeys);
                        });
                    }
                    $gridItems = [];
                    foreach ($langArr[$parts[1]] as $entry) {
                        foreach ($entry as $key => $value) {
                            $gridItems[] = "\"grid_{$routeName}_{$key}\" => \"{$value}\"";
                        }
                    }
                    $fileContent = str_replace("{{GRID}}", implode(",\n            ", $gridItems), $fileContent);
                }
            }
            write_file($makerPath . $file, $fileContent);
        }

        $zipPath = $publicPath . "$randomFolder.zip";
        $zip = new \ZipArchive();
        if ($zip->open($zipPath, \ZipArchive::CREATE) === TRUE) {
            $this->addFolderToZip($makerPath, $zip, strlen($makerPath));
            $zip->close();
        }

        return $this->response->setJSON([
            'name' => $requestData['jsonData']['appJsonMaker']['name']??'',
            'url' => base_url("maker/{$randomFolder}.zip"),
            'csrf_token' => csrf_hash()
        ]);
    }

    private function addFolderToZip($folder, $zip, $baseLength)
    {
        $files = new \RecursiveIteratorIterator(new \RecursiveDirectoryIterator($folder));
        foreach ($files as $file) {
            if (!$file->isDir()) {
                $filePath = $file->getRealPath();
                $relativePath = substr($filePath, $baseLength);
                $zip->addFile($filePath, $relativePath);
            }
        }
    }

}
