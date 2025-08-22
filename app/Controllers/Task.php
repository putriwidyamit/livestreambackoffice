<?php
namespace App\Controllers;
 
use App\Models\TaskModel;
 
class Task extends BaseController
{
    private $task_model;
 
    function __construct()
    {
        $this->task_model = new TaskModel();
    }
 
    public function index()
    {
        $data['title'] = [
            'module' => 'Task List',
            'page'   => 'All Tasks',
            'icon'  => 'fas fa-tasks'
        ];
 
        $data['breadcrumb'] = [
            ['title' => 'Dashboard', 'route' => "/home", 'active' => false],
            ['title' => 'Task List', 'route'  => "", 'active' => true]
        ];
 
        $data['btn_add'] = [
            'title' => 'Add New Task',
            'route'   => '/task/add',
            'class'   => 'btn btn-lg btn-primary float-md-right',
            'icon'  => 'fas fa-plus'
        ];
 
        $data['grid'] = $this->task_model->select('title, created_at, id_task AS options')
        ->orderBy('created_at','DESC')
            ->findAll();

        foreach ($data['grid'] as $key => $value){
            $id = $data['grid'][$key]['options'];
            $data['grid'][$key]['options'] = ''.
            '<div class="btn-group mr-1 mb-1" xmlns="http://www.w3.org/1999/html">
                <button type="button" class="btn btn-primary btn-block dropdown-toggle" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                        Options
                    </button>
                <div class="dropdown-menu">
                    <a class="dropdown-item" href="/task/edit/'.$id.'"><i class="fas fa-edit"></i> Edit</a>
                <button class="dropdown-item" onclick="delete_task(\''.$id.'\');"><i class="fas fa-trash"></i> Delete</button>
        </div>
        </div>
        ';
        }
 
        echo view(getenv('theme.backend.path').'form/task/index',$data);
    }
 
    public function add()
    {
        helper('form');
 
        $data['title'] = [
            'module' => 'Add Task',
            'page'   => 'Add Task',
            'icon'  => 'far fa-plus-square'
        ];
 
        $data['breadcrumb'] = [
            ['title' => 'Dashboard', 'route' => "/home", 'active' => false],
            ['title' => 'List Task', 'route' => "/task", 'active' => false],
            ['title' => 'Add Task', 'route'  => "", 'active' => true]
        ];
 
        $data['btn_return'] = [
            'title' => 'Come Back',
            'route'   => '/task',
            'class'   => 'btn btn-dark mr-1',
            'icon'  => 'fas fa-angle-left'
        ];
 
        $data['btn_submit'] = [
        'title' => 'Save',
        'route'   => '',
        'class'   => 'btn btn-primary mr-1',
        'icon'  => 'fas fa-save'
        ];

        echo view(getenv('theme.backend.path').'form/task/form',$data);
    }
 
    public function edit($token=null)
    {
        if(empty($token)){
            return redirect()->to('/task');
        }
 
        helper('form');
 
        $data['title'] = [
            'module' => 'Edit Task',
            'page'   => 'Edit Task',
            'icon'  => 'fas fa-edit'
        ];
 
        $data['breadcrumb'] = [
            ['title' => 'Dashboard', 'route' => "/home", 'active' => false],
            ['title' => 'List Task', 'route' => "/task", 'active' => false],
            ['title' => 'Edit Task', 'route'  => "", 'active' => true]
        ];
 
        $data['btn_return'] = [
            'title' => 'Come Back',
            'route'   => '/task',
            'class'   => 'btn btn-dark mr-1',
            'icon'  => 'fas fa-angle-left'
        ];
 
        $data['btn_submit'] = [
            'title' => 'Save',
            'route'   => '',
            'class'   => 'btn btn-primary mr-1',
            'icon'  => 'fas fa-save'
        ];
 
        $data['obj'] = $this->task_model->where('id_task', $token)->first();
        if($data['obj']==null){
        return redirect()->to('/task');
        }

        echo view(getenv('theme.backend.path').'form/task/form',$data);
    }
 
    public function store()
    {
        $session = session();
        helper('form');
 
        $rules = [
            'title'        => 'required',
            'description'  => 'required'
        ];
 
        $rules_error = [
            'title' => [
                'required' => 'Title field is required.',
            ],
            'description' => [
                'required' => 'Description field is required',
            ]
        ];
 
        if ($this->validate($rules,$rules_error)){
            if(empty($this->request->getPost('id_task'))){
                $this->task_model->save([
                    'id_task' => null,
                    'title' => $this->request->getPost('title'),
                    'description' => $this->request->getPost('description')
                ]);
                $session->setFlashdata('sweet', ['success','Added successfully!']);
                return redirect()->to('/task');
            }else{
                $this->task_model->save([
                    'id_task' => $this->request->getPost('id_task'),
                    'title' => $this->request->getPost('title'),
                    'description' => $this->request->getPost('description')
                ]);
                $session->setFlashdata('sweet', ['success','Successfully edited!']);
                return redirect()->to('/task');
            }
        }else{
            $session->setFlashdata('error','error');
            $this->add();
        }
    }
 
    public function delete($id)
    {
        $session = session();
        if(!empty($session->get('token'))){
            $this->task_model->where('id_task', $id)->delete();
            $session->setFlashdata('sweet', ['success','Successfully deleted!']);
            return redirect()->to('/task');
        }else{
            return redirect()->to('/login');
        }
    }
}
?>   