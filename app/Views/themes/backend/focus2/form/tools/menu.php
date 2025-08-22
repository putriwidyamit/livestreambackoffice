<?= $this->extend('themes/backend/focus2/layout/main');?>
<?= $this->section('content') ?>
<link href="<?=site_url("assets/vendor/codemirror/codemirror.min.css")?>" rel="stylesheet" type="text/css" />
<link href="<?=site_url("assets/vendor/codemirror/dracula.min.css")?>" rel="stylesheet" type="text/css" />
<link href="<?=site_url("assets/vendor/bootstrap-iconpicker/bootstrap-iconpicker.min.css")?>" rel="stylesheet" type="text/css" />
<style>
    .menu-item {
        cursor: move;
        padding: 10px;
        border: 1px solid #ccc;
        margin-bottom: 5px;
        background-color: #f9f9f9;
    }
    .menu-item:hover {
        background-color: #e9ecef;
    }
    .divider {
        font-weight: bold;
        color: #6c757d;
        margin-top: 10px;
    }
    .cm-s-dracula .CodeMirror-gutters, .cm-s-dracula.CodeMirror {
        height: 850px;
    }
    .CodeMirror-gutter-filler, .CodeMirror-hscrollbar, .CodeMirror-scrollbar-filler, .CodeMirror-vscrollbar{
        z-index: 2;
    }
</style>
<div class="content-body">
    <div class="container-fluid">
        <div class="row page-titles mx-0">
            <div class="col-sm-6 p-md-0">
                <div class="welcome-text">
                    <h4><i class="<?= $title['icon']??'' ?>"></i> <?= $title['module']??'' ?></h4>
                    <span class="ml-1"><?= $title['page']??'' ?></span>
                </div>
            </div>
            <div class="col-sm-6 p-md-0 justify-content-sm-end mt-2 mt-sm-0 d-flex">
                <ol class="breadcrumb">
                    <?php foreach ($breadcrumb??[] as $item) : ?>
                        <?php if (!$item['active']) : ?>
                            <li class="breadcrumb-item"><a href="<?= site_url($item['route']) ?>"><?= $item['title'] ?></a></li>
                        <?php else : ?>
                            <li class="breadcrumb-item active"><?= $item['title'] ?></li>
                        <?php endif; ?>
                    <?php endforeach; ?>
                </ol>
            </div>
        </div>

        <div class="row">
            <div class="col-12">
                <div class="card">
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-4">
                                <div class="card">
                                    <div class="card-header"><h4><?=lang("App.maker_menu_form")?></h4></div>
                                    <div class="card-body">
                                        <form id="add-menu-form">
                                            <input type="hidden" id="csrf_token" name="<?= csrf_token() ?>" value="<?= csrf_hash() ?>">
                                            <input type="hidden" id="edit-index" value="-1">
                                            <div class="form-group">
                                                <label for="type"><?=lang("App.maker_menu_form_1")?></label>
                                                <select class="form-control" id="type">
                                                    <option value="button"><?=lang("App.maker_menu_form_2")?></option>
                                                    <option value="divider"><?=lang("App.maker_menu_form_3")?></option>
                                                </select>
                                            </div>
                                            <div class="form-group">
                                                <label for="title"><?=lang("App.maker_menu_form_4")?></label>
                                                <div class="input-group">
                                                    <input type="text" class="form-control" id="title" placeholder="<?=lang("App.maker_menu_form_5")?>">
                                                    <span class="input-group-append">
                                                        <button class="btn btn-primary" id="icon" data-icon="" role="iconpicker"></button>
                                                    </span>
                                                </div>
                                            </div>
                                            <div class="form-group">
                                                <label for="url"><?=lang("App.maker_menu_form_6")?></label>
                                                <input type="text" class="form-control" id="url" placeholder="<?=lang("App.maker_menu_form_7")?>">
                                            </div>
                                            <div class="form-group">
                                                <label for="external"><?=lang("App.maker_menu_form_8")?></label>
                                                <select class="form-control" id="external">
                                                    <option value="false"><?=lang("App.maker_step_3_ddl_no")?></option>
                                                    <option value="true"><?=lang("App.maker_step_3_ddl_yes")?></option>
                                                </select>
                                            </div>
                                            <div class="form-group">
                                                <label for="permission_controller"><?=lang("App.maker_menu_form_9")?></label>
                                                <input type="text" class="form-control" id="permission_controller" placeholder="<?=lang("App.maker_menu_form_10")?>">
                                            </div>
                                            <hr>
                                            <h5><?=lang("App.maker_menu_form_11")?></h5>
                                            <div id="children-container"></div>
                                            <button type="button" class="btn btn-secondary btn-block" id="add-child"><?=lang("App.maker_menu_form_12")?></button>
                                            <hr>
                                            <button type="submit" class="btn btn-primary btn-block"><?=lang("App.maker_menu_form_13")?></button>
                                        </form>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div id="menu-container" class="mb-4"></div>
                                <hr>
                                <button id="save-menu" class="btn btn-success btn-block"><?=lang("App.maker_menu_form_14")?></button>
                            </div>
                            <div class="col-md-4">
                                <textarea id="json-preview" class="form-control" rows="10" readonly></textarea>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<?= $this->endSection(); ?>

<?= $this->section('scripts');?>
<script src="<?=site_url("assets/vendor/jqueryui/jquery-ui.min.js")?>"></script>
<script src="<?=site_url("assets/vendor/codemirror/codemirror.min.js")?>"></script>
<script src="<?=site_url("assets/vendor/codemirror/javascript.min.js")?>"></script>
<script src="<?=site_url("assets/vendor/bootstrap-iconpicker/bootstrap-iconpicker.bundle.min.js")?>"></script>
<!-- Custom -->
<script src="<?=site_url("assets/js/main.js")?>"></script>
<script>
    let menuIcon = "";
    let editor = null;
    let menuData = [];

    $(document).ready(function() {
        loadMenu();
        $('#icon').iconpicker({
            icons: ['bi-alarm', 'bi-archive', 'bi-basket', 'bi-bell', 'bi-calendar', 'bi-camera', 'bi-emoji-smile'],
            selectedClass: "btn-success",
            placement: 'bottom'
        }).on('iconpickerSelected', function(event) {
            $('#selectedIcon').attr('class', 'bi ' + event.iconpickerValue);
            $('#inputIcon').val(event.iconpickerValue);
        }).on('change', function(e) {
            menuIcon = e.icon;
        });

        let textarea = document.getElementById("json-preview");
        if (!editor && textarea) {
            editor = CodeMirror.fromTextArea(textarea, {
                mode: "application/json",
                lineNumbers: true,
                matchBrackets: true,
                theme: "dracula",
                readOnly: true
            });
        }
        if (editor) {
            editor.setValue(JSON.stringify(menuData, null, 2));
        }
    });

    // Load menu from JSON file
    function loadMenu() {
        $.ajax({
            url: "<?=site_url("/tools/readjson")?>",
            method: "GET",
            dataType: "json",
            success: function (data) {
                menuData = data;
                renderMenu(menuData);
                jsonPreview(menuData);
            },
            error: function () {
                alert("Failed to load menu.json");
            }
        });
    }

    // Save menu from JSON file
    function saveMenu() {
        let csrfName = $("#csrf_token").attr("name");
        let csrfHash = $("#csrf_token").val();
        let dataToSend = {
            [csrfName]: csrfHash,
            jsonData: menuData
        };
        $.ajax({
            url: "<?=site_url("/tools/writejson")?>",
            type: "POST",
            contentType: "application/json",
            data: JSON.stringify(dataToSend, null, 2),
            dataType: "json",
            success: function(response) {
                if(response.success){
                    msgAlert('success','Saved successfully','Page will reload in 3 seconds.')
                    setTimeout(() => {
                        location.reload();
                    }, 3000);
                }else{
                    msgAlert('error','An error occurred',response.error);
                    $("#csrf_token").val(response.csrf_token);
                }
            },
            error: function(xhr, status, error) {
                console.error("Erro:", error);
                msgAlert('error','An error occurred',`Return: ${xhr.responseText}`);
            }
        });
    }

    // Render menu items
    function renderMenu(data) {
        const container = $('#menu-container');
        container.empty();

        data.forEach((item, index) => {
            if (item !== undefined && item.divider) {
                container.append(`
              <div class="menu-item divider" data-index="${index}">
                ${item.divider}
                <button class="btn btn-sm float-right remove-item" style="margin-top: -5px;"><i class="far fa-trash-alt"></i></button>
                <button class="btn btn-sm float-right edit-item" style="margin-top: -5px;"><i class="fas fa-edit"></i></button>
              </div>
          `);
            } else {
                if(item !== undefined && item.title !== undefined){
                    const menuItem = `
              <div class="menu-item" data-index="${index}">
                <i class="${item.icon}"></i> ${item.title}
                <button class="btn btn-sm float-right remove-item" style="margin-top: -5px;"><i class="far fa-trash-alt"></i></button>
                <button class="btn btn-sm float-right edit-item" style="margin-top: -5px;"><i class="fas fa-edit"></i></button>
              </div>
            `;
                    container.append(menuItem);
                }
            }
        });

        // Make menu items sortable
        container.sortable({
            update: function (event, ui) {
                let newOrder = [];

                // Iterate through each menu item and keep their order
                $(this).children('.menu-item').each(function () {
                    let index = $(this).data('index');
                    if (index !== undefined) {
                        newOrder.push(menuData[index]); // Keep the correct item
                    }
                });

                menuData = newOrder;

                renderMenu(menuData);
                jsonPreview(menuData);
            }
        });
    }

    // Initialize menu
    renderMenu(menuData);
    jsonPreview();

    // Reset form
    function resetForm() {
        $('#edit-index').val('-1');
        $('#title').val('');
        $('#icon').val('');
        $('#url').val('');
        $('#external').val('false');
        $('#permission_controller').val('');
        $('#children-container').empty();
    }

    // Edit menu item
    $(document).on('click', '.edit-item', function () {
        resetForm();
        const index = $(this).closest('.menu-item').data('index');
        const item = menuData[index];

        $('#edit-index').val(index);
        $('#title').val(item.title);
        item.icon !== undefined ? $('#type').val('button') : $('#type').val('divider');
        item.icon !== undefined ? $('#icon').iconpicker('setIcon', item.icon) : $('#icon').iconpicker('setIcon', '');
        $('#url').val(item.url);
        $('#external').val(item.external ? "true" : "false");
        $('#permission_controller').val(item.permission_controller);
        $('#type').val();

        // Populate children
        $('#children-container').empty();
        if (item.children && item.children.length > 0) {
            item.children.forEach((child, childIndex) => {
                addChildInput(child.title, child.url, child.external);
            });
        }

        // Scroll to the form
        $('html, body').animate({ scrollTop: $('.card-header').offset().top }, 500);
    });


    // Add menu item
    $('#add-menu-form').on('submit', function (e) {
        e.preventDefault();
        let icon = menuIcon;
        let type = $('#type').val();
        let title = $('#title').val();
        let url = $('#url').val();
        let external = $('#external').val() === 'true';
        let children = [];
        let permission_controller = $('#permission_controller').val();

        const index = parseInt($('#edit-index').val());
        $('.child-item').each(function () {
            let childTitle = $(this).find('.child-title').val();
            let childUrl = $(this).find('.child-url').val();
            let childExternal = $(this).find('.child-external').val() === 'true';
            if (childTitle && childUrl) {
                children.push({ title: childTitle, url: childUrl, external: childExternal });
            }
        });

        if (index === -1) {
            if (type === 'divider') {
                menuData.push({ divider: title });
            } else {
                menuData.push({ icon, title, url, external, children, permission_controller });
            }
        }else{
            if (type === 'divider') {
                menuData[index] = { divider: title };
            } else {
                menuData[index] = { icon, title, url, external, children, permission_controller };
            }
        }

        renderMenu(menuData);
        jsonPreview(menuData);
        resetForm();
    });

    // Remove Menu
    $(document).on('click', '.remove-item', function () {
        const index = $(this).closest('.menu-item').data('index');
        const item = menuData[index];

        if (item) {
            menuData.splice(index, 1);
            renderMenu(menuData);
            jsonPreview(menuData);
        }
    });

    // Save menu to JSON
    $('#save-menu').on('click', function () {
        saveMenu();
    });

    function jsonPreview(data) {
        if (editor) {
            editor.setValue(JSON.stringify(data, null, 2));
        }
    }

    $('#type').on('change', function () {
        let isDivider = $(this).val() === 'divider';
        $('#icon, #url, #external, #permission_controller').prop('disabled', isDivider);
    });

    $('#add-child').on('click', function () {
        $('#children-container').append(`
        <div class="form-group child-item">
          <label>Title</label>
          <input type="text" class="form-control child-title" placeholder="Child Title">
          <label>URL</label>
          <input type="text" class="form-control child-url" placeholder="Child URL">
          <label>External</label>
          <select class="form-control child-external">
            <option value="false">No</option>
            <option value="true">Yes</option>
          </select>
          <button type="button" class="btn btn-danger btn-sm remove-child mt-2">Remove</button>
        </div>
      `);
    });

    function addChildInput(title = '', url = '', external = false) {
        const childInput = `
        <div class="form-group child-item">
          <label>Title</label>
          <input type="text" class="form-control child-title" placeholder="Child Title" value="${title}">
          <label>URL</label>
          <input type="text" class="form-control child-url" placeholder="Child URL" value="${url}">
          <label>External</label>
          <select class="form-control child-external">
            <option value="false" ${external === false ? 'selected' : ''}>No</option>
            <option value="true" ${external === true ? 'selected' : ''}>Yes</option>
          </select>
          <button type="button" class="btn btn-danger btn-sm remove-child mt-2">Remove</button>
        </div>
      `;
        $('#children-container').append(childInput);
    }

    $(document).on('click', '.remove-child', function () {
        $(this).closest('.child-item').remove();
    });

    function msgAlert(type,title,msg){
        let config = {
            positionClass: 'toast-top-center',
            timeOut: 5e3,
            closeButton: !0,
            debug: !1,
            newestOnTop: !0,
            progressBar: !0,
            preventDuplicates: !0,
            onclick: null,
            showDuration: '300',
            hideDuration: '1000',
            extendedTimeOut: '1000',
            showEasing: 'swing',
            hideEasing: 'linear',
            showMethod: 'fadeIn',
            hideMethod: 'fadeOut',
            tapToDismiss: !1
        };

        if(type === 'success')
            toastr.success(msg,title,config);

        if(type === 'error')
            toastr.error(msg,title,config);
    }
</script>
<?= sweetAlert() ?>
<?= toastAlert() ?>
<?= $this->endSection(); ?>
