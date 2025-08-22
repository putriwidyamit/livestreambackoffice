<?= $this->extend('themes/backend/focus2/layout/main');?>
<?= $this->section('content') ?>
<link href="<?=site_url("assets/vendor/jquery-smartwizard/dist/css/smart_wizard_all.min.css")?>" rel="stylesheet" type="text/css" />
<link href="<?=site_url("assets/vendor/codemirror/codemirror.min.css")?>" rel="stylesheet" type="text/css" />
<link href="<?=site_url("assets/vendor/codemirror/dracula.min.css")?>" rel="stylesheet" type="text/css" />
<link href="<?=site_url("assets/vendor/bootstrap-iconpicker/bootstrap-iconpicker.min.css")?>" rel="stylesheet" type="text/css" />
<style>
    :root {
        --primary-color-sw: #593bdb;
        --secondary-color-sw: #9680f7;
    }

    .sw-theme-dots>.nav .nav-link.active::after {
        background-color: var(--primary-color-sw) !important;
    }

    .sw-theme-dots>.nav .nav-link.active {
        color: var(--primary-color-sw) !important;
    }

    .sw-theme-dots>.nav .nav-link.done {
        color: var(--secondary-color-sw) !important;
    }

    .sw-theme-dots>.nav .nav-link.done::after {
        background-color: var(--secondary-color-sw) !important;
    }

    .sw .toolbar>.sw-btn {
        background-color: var(--primary-color-sw) !important;
        border: 1px solid var(--primary-color-sw) !important;
    }

    .sw>.progress>.progress-bar {
        background-color: var(--primary-color-sw) !important;
    }

    .sw.sw-justified>.nav .nav-link,
    .sw.sw-justified>.nav>li {
        z-index: 2 !important;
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
                        <!-- SmartWizard html -->
                        <div id="smartwizard">
                            <ul class="nav">
                                <li class="nav-item">
                                    <a class="nav-link" href="#step-1">
                                        <div class="num">1</div>
                                        <?=lang("App.maker_step_1")?>
                                    </a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link" href="#step-2">
                                        <div class="num">2</div>
                                        <?=lang("App.maker_step_2")?>
                                    </a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link" href="#step-3">
                                        <span class="num">3</span>
                                        <?=lang("App.maker_step_3")?>
                                    </a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link" href="#step-4">
                                        <span class="num">4</span>
                                        <?=lang("App.maker_step_4")?>
                                    </a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link " href="#step-5">
                                        <span class="num">5</span>
                                        <?=lang("App.maker_step_5")?>
                                    </a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link " href="#step-6">
                                        <span class="num">6</span>
                                        <?=lang("App.maker_step_6")?>
                                    </a>
                                </li>
                            </ul>

                            <div class="tab-content">
                                <div id="step-1" class="tab-pane" role="tabpanel" aria-labelledby="step-1">
                                    <div class="form-group">
                                        <label for="name"><?=lang("App.maker_step_1_name")?></label>
                                        <input type="text" class="form-control" id="name" name="name" required>
                                    </div>

                                    <div class="form-group">
                                        <label for="description"><?=lang("App.maker_step_1_description")?></label>
                                        <input type="text" class="form-control" id="description" name="description" required>
                                    </div>

                                    <div class="form-group">
                                        <label for="type"><?=lang("App.maker_step_1_type")?></label>
                                        <select class="form-control" id="type" name="type" required>
                                            <option value="module" selected>Addon</option>
                                        </select>
                                    </div>

                                    <div class="form-group">
                                        <label for="author"><?=lang("App.maker_step_1_author")?></label>
                                        <input type="text" class="form-control" id="author" name="author" required>
                                    </div>

                                    <div class="form-group">
                                        <label for="homepage"><?=lang("App.maker_step_1_homepage")?></label>
                                        <input type="text" class="form-control" id="homepage" name="homepage" required>
                                    </div>

                                    <div class="form-group">
                                        <label for="license"><?=lang("App.maker_step_1_license")?></label>
                                        <input type="text" class="form-control" id="license" name="license" value="MIT" required>
                                    </div>

                                    <div class="form-group">
                                        <label for="version"><?=lang("App.maker_step_1_version")?></label>
                                        <input type="text" class="form-control" id="version" name="version" value="1.0.0" required>
                                    </div>
                                </div>
                                <div id="step-2" class="tab-pane" role="tabpanel" aria-labelledby="step-2">
                                    <h5><?=lang("App.maker_step_2_title")?></h5>
                                    <button class="btn btn-secondary btn-block mt-2" id="btnCreateTable"><?=lang("App.maker_step_2_btn_create")?></button>
                                    <h5 class="mt-2"><?=lang("App.maker_step_2_select")?></h5>
                                    <select class="form-control" id="tableSelect">
                                        <option value=""><?=lang("App.maker_step_2_select_op")?></option>
                                        <?php foreach ($tables??[] as $item) : ?>
                                            <option value="<?=$item['table']?>"><?=$item['table']?></option>
                                        <?php endforeach; ?>
                                    </select>
                                </div>
                                <div id="step-3" class="tab-pane" role="tabpanel" aria-labelledby="step-3">
                                    <h5><?=lang("App.maker_step_3_title")?></h5>
                                    <input type="text" id="tableName" class="form-control" placeholder="<?=lang("App.maker_step_3_table")?>">
                                    <table class="table mt-3">
                                        <thead>
                                        <tr>
                                            <th><?=lang("App.maker_step_3_field_name")?></th>
                                            <th><?=lang("App.maker_step_3_field_type")?></th>
                                            <th><?=lang("App.maker_step_3_field_size")?></th>
                                            <th><?=lang("App.maker_step_3_field_decimal")?></th>
                                            <th><?=lang("App.maker_step_3_field_required")?></th>
                                            <th><?=lang("App.maker_step_3_field_primary")?></th>
                                            <th><?=lang("App.maker_step_3_field_action")?></th>
                                        </tr>
                                        </thead>
                                        <tbody id="fields"></tbody>
                                    </table>
                                    <button class="btn btn-primary mt-3" id="addField"><?=lang("App.maker_step_3_btn_field")?></button>
                                    <h5 class="mt-4"><?=lang("App.maker_step_3_ddl_title")?></h5>
                                    <textarea id="ddlPreview" class="form-control" rows="6" readonly></textarea>
                                </div>
                                <div id="step-4" class="tab-pane" role="tabpanel" aria-labelledby="step-4">
                                    <h5><?=lang("App.maker_step_4_title")?></h5>
                                    <table class="table" id="fieldTable">
                                        <thead>
                                        <tr>
                                            <th><?=lang("App.maker_step_4_name")?></th>
                                            <th><?=lang("App.maker_step_4_type")?></th>
                                            <th><?=lang("App.maker_step_4_status")?></th>
                                        </tr>
                                        </thead>
                                        <tbody></tbody>
                                    </table>
                                </div>
                                <div id="step-5" class="tab-pane" role="tabpanel" aria-labelledby="step-5">
                                    <h5><?=lang("App.maker_step_5_title")?></h5>
                                    <select class="form-control mb-3" id="languages">
                                        <option value=""><?=lang("App.maker_step_5_select")?></option>
                                        <option value="en"><?=lang("App.lang_en")?></option>
                                        <option value="pt"><?=lang("App.lang_pt")?></option>
                                        <option value="es"><?=lang("App.lang_es")?></option>
                                        <option value="ar"><?=lang("App.lang_ar")?></option>
                                    </select>

                                    <h5><?=lang("App.maker_step_5_title_2")?></h5>
                                    <table class="table" id="fieldTableLang">
                                        <thead>
                                        <tr>
                                            <th><?=lang("App.maker_step_5_grid")?></th>
                                        </tr>
                                        </thead>
                                        <tbody></tbody>
                                    </table>
                                    <h5><?=lang("App.maker_step_5_title_3")?></h5>
                                    <table class="table" id="menuTableLang">
                                        <thead>
                                        <tr>
                                            <th><?=lang("App.maker_step_5_grid_1")?></th>
                                            <th><?=lang("App.maker_step_5_grid_2")?></th>
                                        </tr>
                                        </thead>
                                        <tbody>
                                        <tr>
                                            <td><?=lang("App.maker_step_5_grid_3")?></td>
                                            <td>
                                                <button class="btn btn-primary btn-block" id="icon" data-icon="" role="iconpicker"></button>
                                            </td>
                                        </tr>
                                        <tr>
                                            <td><?=lang("App.maker_step_5_grid_4")?></td>
                                            <td>-</td>
                                        </tr>
                                        <tr>
                                            <td><?=lang("App.maker_step_5_grid_5")?></td>
                                            <td>-</td>
                                        </tr>
                                        </tbody>
                                    </table>
                                </div>
                                <div id="step-6" class="tab-pane" role="tabpanel" aria-labelledby="step-6">
                                    <h5><?=lang("App.maker_step_6_title")?></h5>
                                    <ul class="nav nav-tabs" id="codeTabs" role="tablist">
                                        <li class="nav-item">
                                            <a class="nav-link active" id="appjson-tab" data-toggle="tab" href="#appjson" role="tab">App</a>
                                        </li>
                                        <li class="nav-item">
                                            <a class="nav-link" id="controller-tab" data-toggle="tab" href="#controller" role="tab">Controller</a>
                                        </li>
                                        <li class="nav-item">
                                            <a class="nav-link" id="model-tab" data-toggle="tab" href="#model" role="tab">Model</a>
                                        </li>
                                        <li class="nav-item">
                                            <a class="nav-link" id="viewIndex-tab" data-toggle="tab" href="#viewIndex" role="tab">View Index</a>
                                        </li>
                                        <li class="nav-item">
                                            <a class="nav-link" id="viewForm-tab" data-toggle="tab" href="#viewForm" role="tab">View Form</a>
                                        </li>
                                        <li class="nav-item">
                                            <a class="nav-link" id="routes-tab" data-toggle="tab" href="#routes" role="tab">Routes</a>
                                        </li>
                                    </ul>

                                    <div class="tab-content mt-3" id="codeTabsContent">
                                        <div class="tab-pane fade show active" id="appjson" role="tabpanel">
                                            <div class="form-group">
                                                <label for="generatedAppJsonCode">App</label>
                                                <textarea id="generatedAppJsonCode" class="form-control" rows="10" readonly></textarea>
                                            </div>
                                        </div>

                                        <div class="tab-pane fade" id="controller" role="tabpanel">
                                            <div class="form-group">
                                                <label for="generatedControllerCode">Controller</label>
                                                <textarea id="generatedControllerCode" class="form-control" rows="10" readonly></textarea>
                                            </div>
                                        </div>

                                        <div class="tab-pane fade" id="model" role="tabpanel">
                                            <div class="form-group">
                                                <label for="generatedModelCode">Model</label>
                                                <textarea id="generatedModelCode" class="form-control" rows="10" readonly></textarea>
                                            </div>
                                        </div>

                                        <div class="tab-pane fade" id="viewIndex" role="tabpanel">
                                            <div class="form-group">
                                                <label for="generatedViewIndexCode">View Index</label>
                                                <textarea id="generatedViewIndexCode" class="form-control" rows="10" readonly></textarea>
                                            </div>
                                        </div>

                                        <div class="tab-pane fade" id="viewForm" role="tabpanel">
                                            <div class="form-group">
                                                <label for="generatedViewFormCode">View Form</label>
                                                <textarea id="generatedViewFormCode" class="form-control" rows="10" readonly></textarea>
                                            </div>
                                        </div>

                                        <div class="tab-pane fade" id="routes" role="tabpanel">
                                            <div class="form-group">
                                                <label for="generatedRouterCode">Routes</label>
                                                <textarea id="generatedRouterCode" class="form-control" rows="10" readonly></textarea>
                                            </div>
                                        </div>
                                    </div>
                                    <input type="hidden" id="csrf_token" name="<?= csrf_token() ?>" value="<?= csrf_hash() ?>">
                                    <button type="button" id="btnGenerate" class="btn btn-primary btn-block"><i class="fas fa-bolt"></i> <?=lang("App.maker_step_6_btn")?></button>
                                </div>
                            </div>
                            <div class="progress">
                                <div class="progress-bar" role="progressbar" style="width: 0%" aria-valuenow="0" aria-valuemin="0" aria-valuemax="100"></div>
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
<!-- Datatable -->
<script src="<?=site_url("themes/focus2/vendor/datatables/js/jquery.dataTables.min.js")?>"></script>
<script src="<?=site_url("assets/vendor/jquery-smartwizard/dist/js/jquery.smartWizard.min.js")?>"></script>
<script src="<?=site_url("assets/vendor/codemirror/codemirror.min.js")?>"></script>
<script src="<?=site_url("assets/vendor/codemirror/javascript.min.js")?>"></script>
<script src="<?=site_url("assets/vendor/bootstrap-iconpicker/bootstrap-iconpicker.bundle.min.js")?>"></script>
<!-- Custom -->
<script src="<?=site_url("assets/js/main.js")?>"></script>
<script>
    let editors = {};
    let menuIcon = "";
    let appJson = {};
    let tableJson = {};
    let tableDDL = "";
    let relationshipJson = {};
    let langJson = {};
    let createTable = false;
    let sqlInstallMaker = "";
    let sqlUninstallMaker = "";
    let sqlUpdateMaker = "";
    let controllerMaker = "";
    let modelMaker = "";
    let routeMaker = "";
    let indexMaker = "";
    let formMaker = "";
    let classMaker = "";

    $(document).ready(function() {
        // Instantiating Icon Picker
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

        // Instantiating Smart Wizard
        $('#smartwizard').smartWizard({
            selected: 0,
            enableUrlHash: false,
            theme: 'dots',
            transitionEffect: 'fade',
            toolbar: {
                showPreviousButton: false,
            },
            keyboard: {
                keyNavigation: false,
            },
            anchor: {
                enableNavigation: false,
                markPreviousStepsAsDone: false,
            },
            lang: {
                next: '<?=lang("App.maker_btn_next")?>',
            }
        });

        $("#btnCreateTable").click(function() {
            $("#smartwizard").smartWizard("goToStep", 2);
        });

        // Validate the rules for each step before moving on to the next.
        $("#smartwizard").on("leaveStep", function(e, anchorObject, stepIndex, nextStepIndex) {
            if(stepIndex === 0){
                const isValid = validateStep(stepIndex);
                if(isValid){
                    generateAppJson();
                }
                return isValid;
            }
            if (stepIndex === 1 && nextStepIndex === 2) {
                let selectedTable = $("#tableSelect").val();
                if (!selectedTable) {
                    return true;
                }
                $("#smartwizard").smartWizard("goToStep", 3);
                return false;
            }
            if(stepIndex === 3){
                relationshipJson = getTableData();
            }
            if(stepIndex === 4){
                generateLang();
                if (langJson === null || (typeof langJson === "object" && Object.keys(langJson).length === 0)) {
                    msgAlert('error','Attention!','You must select at least one language.')
                    return false;
                }
            }
        });

        // Validate the rules for each step when showing.
        $("#smartwizard").on("showStep", function(e, anchorObject, stepIndex) {
            switch(stepIndex + 1) {
                case 1:
                    // code block
                    break;
                case 2:
                    // code block
                    break;
                case 3:
                    codeMirror("ddlPreview", "");
                    break;
                case 4:
                    let selectedTable = $("#tableSelect").val();
                    if (!selectedTable) {
                        tableDDL = editors["ddlPreview"].getValue().trim();
                        createTable = true;
                    }else{
                        tableDDL = getDDL(selectedTable);
                    }
                    tableJson = ddlToJson(tableDDL);
                    getFieldDDL(tableJson);
                    break;
                case 5:
                    getFieldLang(tableJson);
                    break;
                case 6:
                    generateCode();
                    if(createTable){
                        let tableName = $("#tableName").val().trim();
                        let drop = `DROP TABLE \`[DB_PREFIX]${tableName}\`;`;
                        sqlInstallMaker = tableDDL;
                        sqlUninstallMaker = drop;
                    }

                    $(".sw-btn-next").hide();
                    break;
            }
            smartWizardResize();
        });

        $("#fieldTable").on("change", "tbody tr td:nth-child(2) select", function () {
            let $row = $(this).closest("tr");
            let selectedValue = $(this).val();
            let $extraFieldCell = $row.find(".extra-field");
            let $thead = $("#fieldTable thead tr");
            let hasAdditional = $("#fieldTable tbody .extra-field").length > 0;

            if (["radio", "checkbox", "selectList", "selectTable"].includes(selectedValue)) {
                if ($extraFieldCell.length === 0) {
                    $extraFieldCell = $("<td class='extra-field'></td>");
                    $row.append($extraFieldCell);
                }

                $extraFieldCell.empty();

                if (selectedValue === "radio" || selectedValue === "checkbox") {
                    $extraFieldCell.append(`
                    <input type="text" class="form-control options-input"
                        placeholder="Enter the values, separated by commas" />
                `);
                } else if (selectedValue === "selectList") {
                    $extraFieldCell.append(`
                    <input type="text" class="form-control options-input"
                        placeholder='Enter a JSON [{"key": "1", "value": "Option 1"}]' />
                `);
                } else if (selectedValue === "selectTable") {
                    $extraFieldCell.append(`
                    <div style="display: flex; gap: 10px;">
                        <select class="form-control table-select">
                            <option value="">Selecione a Tabela</option>
                            <option value="users">Users</option>
                            <option value="products">Products</option>
                        </select>
                        <select class="form-control field-select">
                            <option value="">Selecione o Campo</option>
                            <option value="id">ID</option>
                            <option value="name">Name</option>
                        </select>
                    </div>
                `);
                }
            } else {
                $extraFieldCell.remove();
            }

            if ($("#fieldTable tbody .extra-field").length > 0) {
                if ($thead.find(".additional-header").length === 0) {
                    $thead.append('<th class="additional-header">Additional</th>');
                }
            } else {
                $thead.find(".additional-header").remove();
            }
        });
    });


    ////////////////////////////////////////////////////////////////////////
    //// STEP 1 FUNCTIONS - ADDON INFORMATION //////////////////////////////
    ////////////////////////////////////////////////////////////////////////

    function validateStep(stepIndex) {
        let isValid = true;
        let $currentStep = $("#step-" + (stepIndex + 1));

        $currentStep.find("input, textarea, select").each(function() {
            if ($(this).val().trim() === "") {
                $(this).addClass("is-invalid");
                isValid = false;
            } else {
                $(this).removeClass("is-invalid");
            }
        });

        return isValid;
    }

    function smartWizardResize(){
        setTimeout(function() {
            $('#smartwizard').smartWizard("fixHeight");
        }, 100);
    }


    function generateAppJson() {
        const json = {
            "name": document.getElementById("name").value,
            "description": document.getElementById("description").value,
            "type": document.getElementById("type").value,
            "author": document.getElementById("author").value,
            "homepage": document.getElementById("homepage").value,
            "license": document.getElementById("license").value,
            "version": document.getElementById("version").value,
            "directory": "",
            "menu": []
        };
        appJson = json;
    }
    ////////////////////////////////////////////////////////////////////////
    //// STEP 2 FUNCTIONS - DATA SOURCE ////////////////////////////////////
    ////////////////////////////////////////////////////////////////////////

    function getDDL(tableName) {
        const tablesData = <?= json_encode($tables ?? []); ?>;
        if (tablesData.hasOwnProperty(tableName) && tablesData[tableName].hasOwnProperty("ddl")) {
            return tablesData[tableName].ddl;
        }
        return "";
    }

    function ddlToJson(ddl) {
        const lines = ddl.replace('IF NOT EXISTS ','').replace('[DB_PREFIX]','').split('\n').map(line => line.trim()).filter(line => line);

        const tableJson = {
            table_name: '',
            columns: [],
            primary_key: '',
            engine: '',
            auto_increment: null,
            charset: '',
            collate: ''
        };

        const tableNameMatch = lines[0].match(/CREATE TABLE `(\w+)`/);
        if (tableNameMatch) {
            tableJson.table_name = tableNameMatch[1];
        }

        lines.forEach(line => {
            const columnMatch = line.match(/^\s*`(\w+)`\s+(\w+)(?:\((\d+)\))?(.*)$/);
            if (columnMatch) {
                const columnName = columnMatch[1];
                const type = columnMatch[2];
                const length = columnMatch[3] ? parseInt(columnMatch[3], 10) : null;
                const attributes = columnMatch[4].split(/\s+/).filter(attr => attr);

                const column = {
                    name: columnName,
                    type: type,
                    length: length,
                    attributes: attributes
                };
                tableJson.columns.push(column);
            }

            const primaryKeyMatch = line.match(/PRIMARY KEY\s+\(`(\w+)`\)/);
            if (primaryKeyMatch) {
                tableJson.primary_key = primaryKeyMatch[1];
            }

            const engineMatch = line.match(/ENGINE=(\w+)/);
            if (engineMatch) {
                tableJson.engine = engineMatch[1];
            }

            const autoIncrementMatch = line.match(/AUTO_INCREMENT=(\d+)/);
            if (autoIncrementMatch) {
                tableJson.auto_increment = parseInt(autoIncrementMatch[1], 10);
            }

            const charsetMatch = line.match(/CHARSET=(\w+)/);
            if (charsetMatch) {
                tableJson.charset = charsetMatch[1];
            }

            const collateMatch = line.match(/COLLATE=(\w+)/);
            if (collateMatch) {
                tableJson.collate = collateMatch[1];
            }
        });

        return tableJson;
    }

    function jsonToDDL(json) {
        let ddl = `CREATE TABLE \`${json.table_name}\` (\n`;
        json.columns.forEach((column, index) => {
            ddl += `  \`${column.name}\` ${column.type}`;
            if (column.length) {
                ddl += `(${column.length})`;
            }
            if (column.attributes && column.attributes.length > 0) {
                ddl += ` ${column.attributes.join(' ')}`;
            }
            ddl += index < json.columns.length - 1 ? ',\n' : '\n';
        });

        if (json.primary_key) {
            ddl += `  PRIMARY KEY (\`${json.primary_key}\`)\n`;
        }

        ddl += ')';

        if (json.engine) {
            ddl += ` ENGINE=${json.engine}`;
        }

        if (json.auto_increment) {
            ddl += ` AUTO_INCREMENT=${json.auto_increment}`;
        }

        if (json.charset) {
            ddl += ` DEFAULT CHARSET=${json.charset}`;
        }
        if (json.collate) {
            ddl += ` COLLATE=${json.collate}`;
        }

        ddl += ';';
        return ddl;
    }

    ////////////////////////////////////////////////////////////////////////
    //// STEP 3 FUNCTIONS - CREATE NEW TABLE ///////////////////////////////
    ////////////////////////////////////////////////////////////////////////

    $("#addField").click(function() {
        $("#fields").append(`
            <tr>
                <td><input type="text" class="form-control field-name"></td>
                <td>
                    <select class="form-control field-type">
                        <option value="VARCHAR">VARCHAR</option>
                        <option value="INT">INT</option>
                        <option value="DECIMAL">DECIMAL</option>
                        <option value="DATE">DATE</option>
                        <option value="TIME">TIME</option>
                        <option value="BOOLEAN">BOOLEAN</option>
                        <option value="TEXT">TEXT</option>
                    </select>
                </td>
                <td><input type="number" class="form-control field-size" value="255" min="1" max="255"></td>
                <td><input type="number" class="form-control field-decimals" value="" min="0" max="10" disabled></td>
                <td>
                    <select class="form-control field-required">
                        <option value="NOT NULL"><?=lang("App.maker_step_3_ddl_yes")?></option>
                        <option value="NULL"><?=lang("App.maker_step_3_ddl_no")?></option>
                    </select>
                </td>
                <td><input type="checkbox" class="field-pk"></td>
                <td><button class="btn btn-danger btn-sm remove-field"><?=lang("App.maker_step_3_btn_remove")?></button></td>
            </tr>
        `);
        updateDDL();
        smartWizardResize();
    });

    $(document).on("change", ".field-type", function() {
        let row = $(this).closest("tr");
        let type = $(this).val();
        let sizeField = row.find(".field-size");
        let decimalField = row.find(".field-decimals");

        if (type === "VARCHAR") {
            sizeField.prop("disabled", false).attr("min", 1).attr("max", 255).val(255);
            decimalField.prop("disabled", true).val("");
        } else if (type === "INT") {
            sizeField.prop("disabled", false).attr("min", 1).attr("max", 11).val(11);
            decimalField.prop("disabled", true).val("");
        } else if (type === "DECIMAL") {
            sizeField.prop("disabled", false).attr("min", 1).attr("max", 15).val(10);
            decimalField.prop("disabled", false).attr("min", 0).attr("max", 10).val(2);
        } else {
            sizeField.prop("disabled", true).val("");
            decimalField.prop("disabled", true).val("");
        }
        updateDDL();
    });

    $(document).on("click", ".remove-field", function() {
        $(this).closest("tr").remove();
        updateDDL();
        setTimeout(function() {
            $('#smartwizard').smartWizard("fixHeight");
        }, 100);
    });

    $(document).on("input change", ".field-name, .field-type, .field-size, .field-decimals, .field-required, .field-pk", function() {
        updateDDL();
    });

    function updateDDL() {
        let tableName = $("#tableName").val().trim();
        let ddl = `CREATE TABLE IF NOT EXISTS \`[DB_PREFIX]${tableName}\` (\n`;
        $("#fields tr").each(function() {
            let name = $(this).find(".field-name").val().trim();
            let type = $(this).find(".field-type").val();
            let size = $(this).find(".field-size").val();
            let decimals = $(this).find(".field-decimals").val();
            let required = $(this).find(".field-required").val();
            let isPK = $(this).find(".field-pk").prop("checked");

            if (name) {
                if (type === "DECIMAL") {
                    ddl += `    \`${name}\` ${type}(${size},${decimals}) ${required}`;
                } else if (type === "VARCHAR") {
                    ddl += `    \`${name}\` ${type}(${size}) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ${required}`;
                } else if (type === "INT") {
                    ddl += `    \`${name}\` ${type}(${size}) ${required}`;
                } else if (type === "BOOLEAN") {
                    ddl += `    \`${name}\` TINYINT(1) ${required}`;
                } else if (type === "TEXT") {
                    ddl += `    \`${name}\` ${type} CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ${required}`;
                } else {
                    ddl += `    \`${name}\` ${type} ${required}`;
                }
                if (isPK) {
                    ddl += " AUTO_INCREMENT PRIMARY KEY";
                }
                ddl += ",\n";
            }
        });
        ddl = ddl.replace(/,\n$/, "\n");
        ddl += `\n) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;`;
        codeMirror("ddlPreview", ddl);
    }

    ////////////////////////////////////////////////////////////////////////
    //// STEP 4 FUNCTIONS - FIELDS RELATIONSHIP ////////////////////////////
    ////////////////////////////////////////////////////////////////////////

    function getFieldDDL(json) {
        const primaryCol = tableJson.primary_key == "" ? tableJson.columns.find(col => col.attributes.includes("PRIMARY")).name : tableJson.primary_key;
        json.columns.forEach(column => {
            $("#fieldTable tbody").append(`
                <tr>
                    <td>${column.name}</td>
                    <td>
                        <select class="form-control">
                            <option value="text">Text</option>
                            <option value="email">Email</option>
                            <option value="number" ${column.type === "INT" ? 'selected':''}>Numeric</option>
                            <option value="date" ${column.type === "DATE" ? 'selected':''}>Date</option>
                            <option value="time" ${column.type === "TIME" ? 'selected':''}>Time</option>
                            <!--<option value="datetime">Date/Time</option>-->
                            <!--<option value="file">File</option>-->
                            <option value="password">Password</option>
                            <option value="hidden">Hidden</option>
                            <option value="range">Range</option>
                            <option value="color">Color</option>
                            <!--<option value="amout">Amount</option>-->
                            <option value="boolean" ${column.type === "BOOLEAN" ? 'selected':''}>Boolean</option>
                            <option value="radio">Radio</option>
                            <option value="checkbox">CheckBox</option>
                            <option value="selectList">Selection (List)</option>
                            <!--<option value="selectTable">Selection (Table)</option>-->
                            <option value="textarea" ${column.type === "TEXT" ? 'selected':''}>Text Area</option>
                            <!--<option value="summernote">Summernote</option>-->
                        </select>
                    </td>
                    <td>
                        <select class="form-control">
                            <option value="visible">Visible</option>
                            <option value="notIncluded" ${column.name === primaryCol ? 'selected':''}>Not Included</option>
                        </select>
                    </td>
                </tr>
            `);
        });
    }

    function getTableData() {
        const tableRows = document.querySelectorAll("#fieldTable tbody tr");
        const jsonData = [];

        tableRows.forEach(row => {
            const columns = row.querySelectorAll("td");

            const name = columns[0].textContent.trim();
            const type = columns[1].querySelector("select").value;
            const status = columns[2].querySelector("select").value;

            let additional = [];
            const extraField = columns[3]?.querySelector(".options-input, .table-select, .field-select");

            if (extraField) {
                if (extraField.tagName === "INPUT") {
                    try {
                        additional = JSON.parse(extraField.value);
                    } catch {
                        additional = extraField.value.split(",").map(item => item.trim());
                    }
                } else if (extraField.tagName === "SELECT") {
                    const tableSelect = columns[3].querySelector(".table-select");
                    const fieldSelect = columns[3].querySelector(".field-select");

                    if (tableSelect && fieldSelect) {
                        additional.push({ table: tableSelect.value, field: fieldSelect.value });
                    }
                }
            }

            jsonData.push({
                name,
                type,
                status,
                additional
            });
        });
        return jsonData;
    }

    ////////////////////////////////////////////////////////////////////////
    //// STEP 5 FUNCTIONS - TRANSLATIONS AND LANGUAGES /////////////////////
    ////////////////////////////////////////////////////////////////////////

    function getFieldLang(json) {
        json.columns.forEach(column => {
            $("#fieldTableLang tbody").append(`
                <tr>
                    <td>${column.name}</td>
                </tr>
            `);
        });
    }

    document.getElementById('languages').addEventListener('change', () => {
        const el = document.getElementById('languages');
        const lang = el.value;
        const langKey = el.options[el.selectedIndex].text;

        if (!lang) return;

        if (!document.querySelector(`#menuTableLang th.${lang}`)) {
            const th = document.createElement('th');
            th.textContent = langKey;
            th.classList.add(lang);
            document.querySelector('#menuTableLang thead tr').appendChild(th);

            const rows = document.querySelector('#menuTableLang tbody').rows;
            for (let row of rows) {
                const td = document.createElement('td');
                const input = document.createElement('input');
                input.setAttribute("data-group", lang);
                input.type = 'text';
                input.classList.add('form-control');
                input.placeholder = `Name in ${langKey}`;
                td.appendChild(input);
                row.appendChild(td);
            }
        }

        if (!document.querySelector(`#fieldTableLang th.${lang}`)) {
            let th = document.createElement("th");
            th.textContent = langKey;
            th.classList.add(lang);
            document.querySelector("#fieldTableLang thead tr").appendChild(th);

            document.querySelectorAll("#fieldTableLang tbody tr").forEach(row => {
                let td = document.createElement("td");
                let input = document.createElement("input");
                input.setAttribute("data-group", lang);
                input.type = "text";
                input.classList.add("form-control");
                input.placeholder = `Name in ${langKey}`;
                td.appendChild(input);
                row.appendChild(td);
            });
        }

        el.value = el.options[0].value;
        smartWizardResize();
    });

    function addMenu(routes) {
        const menuItem = {
            "icon": menuIcon,
            "title": `App.menu_${routes}`,
            "children": [
                {
                    "title": `App.menu_${routes}_list`,
                    "url": routes,
                    "external": false
                },
                {
                    "title": `App.menu_${routes}_add`,
                    "url": `${routes}/add`,
                    "external": false
                }
            ]
        };
        appJson.menu.push(menuItem)
    }

    function generateLang() {
        const result = {};

        function processTable(tableId) {
            const languageColumns = document.querySelectorAll(`#${tableId} thead th`);
            const languages = [];

            languageColumns.forEach(col => {
                const className = col.classList[0];
                if (className) {
                    if (!result[className]) {
                        result[className] = [];
                    }
                    languages.push(className);
                }
            });

            languages.forEach(language => {
                const rows = document.querySelectorAll(`#${tableId} tbody tr`);
                rows.forEach(row => {
                    const fieldName = row.cells[0].textContent.trim();
                    const input = row.querySelector(`input[data-group="${language}"]`);
                    if (input) {
                        const fieldValue = input.value.trim();
                        const fieldData = {};
                        fieldData[fieldName] = fieldValue;
                        result[language].push(fieldData);
                    }
                });
            });
        }

        processTable("fieldTableLang");
        processTable("menuTableLang");

        langJson = result;
    }


    ////////////////////////////////////////////////////////////////////////
    //// STEP 6 FUNCTIONS - SOURCE CODE CREATION ///////////////////////////
    ////////////////////////////////////////////////////////////////////////

    function codeMirror(id, value) {
        if (!editors[id]) {
            let textarea = document.getElementById(id);
            if (textarea) {
                editors[id] = CodeMirror.fromTextArea(textarea, {
                    mode: "javascript",
                    lineNumbers: true,
                    matchBrackets: true,
                    theme: "dracula",
                    readOnly: true
                });
                editors[id].setValue(value);
            }
        }else{
            editors[id].setValue(value);
        }
    }

    $('a[data-toggle="tab"]').on('shown.bs.tab', function(event) {
        switch ($(event.target).text()) {
            case "App":
                editors['generatedAppJsonCode'].refresh();
                break;
            case "Controller":
                editors['generatedControllerCode'].refresh();
                break;
            case "Model":
                editors['generatedModelCode'].refresh();
                break;
            case "View Index":
                editors['generatedViewIndexCode'].refresh();
                break;
            case "View Form":
                editors['generatedViewFormCode'].refresh();
                break;
            case "Routes":
                editors['generatedRouterCode'].refresh();
                break;
            default:
        }
    });

    function generateCode() {
        const tableName = tableJson.table_name.replace('<?=$prefix??''?>','');
        const primaryCol = tableJson.primary_key == "" ? tableJson.columns.find(col => col.attributes.includes("PRIMARY")).name : tableJson.primary_key;
        const allowedFields = tableJson.columns.filter(col => !primaryCol || col.name !== primaryCol).map(col => `'${col.name}'`);
        const className = formatString(tableName);
        const routeName = className.toLowerCase();
        const filteredFields = relationshipJson.filter(field => field.status !== "notIncluded");
        const columnNames = filteredFields.map(field => field.name);
        const rules = `$rules = [\n                ${columnNames.map(col => `'${col}' => 'required'`).join(",\n                ")}\n            ];`;
        const rulesError = `$rules_error = [\n                ${columnNames.map(col =>
            `'${col}' => [\n                    'required' => lang("App.grid_{$this->route}_${col}").' field is required',\n                ]`
        ).join(",\n                ")}\n            ];`;
        const storeFields = `${columnNames.map(col => `'${col}' => $this->request->getPost('${col}')`).join(",\n                        ")}`;
        columnNames.push("options");
        const tableHead = `$table->setHeading(${columnNames.map(col => `lang("App.grid_{$this->route}_${col}")`).join(",")});`;
        const selectedColumns = filteredFields.map(field => `${field.name}`);
        selectedColumns.push(`${primaryCol} AS options`);
        const tableGrid = `$data['grid'] = $this->model->select('${selectedColumns.join(",")}')
            ->orderBy('${primaryCol}','DESC')
            ->findAll();`;

        addMenu(routeName);
        const formFields = generateInputs(filteredFields);
        const replacePlaceholders = (template) =>
            template.replaceAll('{{FOLDER_NAME}}', className)
                .replaceAll('{{CLASS_NAME}}', className)
                .replaceAll('{{TABLE_NAME}}', tableName)
                .replaceAll('{{ROUTE_NAME}}', routeName)
                .replaceAll('{{TABLE_PRIMARY}}', primaryCol)
                .replaceAll('{{TABLE_FIELDS}}', `[\n        ${allowedFields.join(",\n        ")}\n    ]`)
                .replaceAll('{{FORM_FIELDS}}', formFields)
                .replaceAll('{{TABLE_HEAD}}', tableHead)
                .replaceAll('{{TABLE_GRID}}', tableGrid)
                .replaceAll('{{RULES}}', rules)
                .replaceAll('{{RULES_ERROR}}', rulesError)
                .replaceAll('{{STORE_FIELD}}', storeFields)
                .replaceAll('{{ICON}}', menuIcon)
                .replaceAll('%script%', 'script')
                .replaceAll('<%', '<'+'?')
                .replaceAll('%>', '?'+'>');
        classMaker = className;
        controllerMaker = replacePlaceholders(controller);
        modelMaker = replacePlaceholders(model);
        routeMaker = replacePlaceholders(route);
        indexMaker = replacePlaceholders(index);
        formMaker = replacePlaceholders(form);

        codeMirror("generatedAppJsonCode", JSON.stringify(appJson, null, 4));
        codeMirror("generatedControllerCode", controllerMaker);
        codeMirror("generatedModelCode", modelMaker);
        codeMirror("generatedViewIndexCode", indexMaker);
        codeMirror("generatedViewFormCode", formMaker);
        codeMirror("generatedRouterCode", routeMaker);
    }

    function formatString(str) {
        let cleanStr = str.replace(/[^a-zA-Z]/g, "");
        return cleanStr.charAt(0).toUpperCase() + cleanStr.slice(1).toLowerCase();
    }

    function generateInputs(fields) {
        let html = "";

        fields.forEach(field => {
            if (field.status === "hidden") {
                html += `<input type="${field.type}" name="${field.name}" id="${field.name}">`;
            } else {
                html += `<div class="col-md-12">
                        <div class="form-group">
                            <label for="${field.name}" class="text-dark"><%= lang("App.grid_{$route}_${field.name}") %></label>`;

                if (field.type === "checkbox" || field.type === "radio") {
                    field.additional.forEach(option => {
                        html += `<%php $${field.name}Selected = (isset($obj)) ? $obj['${field.name}'] : set_value('${field.name}');%>
                                <div class="form-check">
                                    <input class="form-check-input" type="${field.type}" name="${field.name}" id="${field.name}_${option}" value="${option}" <%= $${field.name}Selected == "${option}" ? 'checked' : '' %>>
                                    <label class="form-check-label" for="${field.name}_${option}">${option}</label>
                                 </div>`;
                    });
                } else if (field.type === "selectList") {
                    html += `<%php $${field.name}Selected = (isset($obj)) ? $obj['${field.name}'] : set_value('${field.name}');%>
                            <select name="${field.name}" id="${field.name}" class="form-control">`;
                    field.additional.forEach(option => {
                        html += `<option value="${option.key}" <%= $${field.name}Selected  == "${option.key}" ? 'selected' : '' %>>${option.value}</option>`;
                    });
                    html += `</select>`;
                } else if (field.type === "textarea" || field.type === "summernote") {
                    html += `<textarea name="${field.name}" id="${field.name}" rows="4" cols="50"><%= (isset($obj)) ? $obj['${field.name}'] : set_value('${field.name}') %></textarea>`;
                } else if (field.type === "boolean") {
                    html += `<%php $${field.name}Selected = (isset($obj)) ? $obj['${field.name}'] : set_value('${field.name}');%>
                            <select name="${field.name}" id="${field.name}" class="form-control">
                                <option value="0" <%= $${field.name}Selected  == "0" ? 'selected' : '' %>>Inactive</option>
                                <option value="1" <%= $${field.name}Selected  == "1" ? 'selected' : '' %>>Active</option>
                            </select>`;

                } else {
                    html += `<input type="${field.type}" name="${field.name}" id="${field.name}" class="form-control" value="<%= (isset($obj)) ? $obj['${field.name}'] : set_value('${field.name}') %>">`;
                }

                html += `</div></div>`;
            }
        });

        return html;
    }

    ////////////////////////////////////////////////////////////////////////
    //// PROJECT TEMPLATE FILES ////////////////////////////////////////////
    ////////////////////////////////////////////////////////////////////////

    const controller = `<%php
    namespace App\\Modules\\{{FOLDER_NAME}}\\Controllers;

    use App\\Controllers\\BaseController;
    use App\\Modules\\{{FOLDER_NAME}}\\Models\\{{CLASS_NAME}}Model;

    /**
     * Class {{CLASS_NAME}}
     */
    class {{CLASS_NAME}} extends BaseController
    {

        private {{CLASS_NAME}}Model $model;
        private string $primary;
        private string $route;
        private string $module;

        function __construct()
        {
            $this->model = new {{CLASS_NAME}}Model();
            $this->primary = '{{TABLE_PRIMARY}}';
            $this->route = '{{ROUTE_NAME}}';
            $this->module = '{{FOLDER_NAME}}';
        }

        public function index() {
            $data['title'] = [
                'module' => lang("App.form_{$this->route}_title"),
                'page'   => lang("App.form_{$this->route}_subtitle"),
                'icon'  => '{{ICON}}'
            ];

            $data['breadcrumb'] = [
                ['title' => lang("App.menu_dashboard"), 'route' => "/home", 'active' => false],
                ['title' => lang("App.form_{$this->route}_title"), 'route'  => "", 'active' => true]
            ];

            $data['btn_add'] = [
                'title' => lang("App.form_{$this->route}_add"),
                'route'   => "/{$this->route}/add",
                'class'   => 'btn btn-lg btn-primary float-md-right',
                'icon'  => 'fas fa-plus'
            ];

            $table = new \\CodeIgniter\\View\\Table([
                'table_open' => '<table id="table-grid" class="table">'
            ]);

            {{TABLE_HEAD}}

            {{TABLE_GRID}}

            foreach ($data['grid'] as $key => $value){
                $id = $data['grid'][$key]['options'];
                $data['grid'][$key]['options'] = ''.
                    '<div class="btn-group mr-1 mb-1" xmlns="http://www.w3.org/1999/html">
                        <button type="button" class="btn btn-primary btn-block dropdown-toggle" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                            Options
                        </button>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="/'.$this->route.'/edit/'.$id.'"><i class="fas fa-edit"></i> '.lang("App.menu_{$this->route}_edit").'</a>
                            <button class="dropdown-item" onclick="delete_'.$this->route.'(\'.$id.\');"><i class="fas fa-trash"></i> '.lang("App.menu_{$this->route}_delete").'</button>
                        </div>
                    </div>
                    ';
            }

            $data['table'] = $table;

            echo view("App\\Modules\\\\{$this->module}\\\\Views\\\\{$this->route}\\\\index",$data);
        }

        public function add()
        {
            helper('form');

            $data['title'] = [
                'module' => lang("App.form_{$this->route}_add"),
                'page'   => lang("App.form_{$this->route}_add_subtitle"),
                'icon'  => 'far fa-plus-square'
            ];

            $data['breadcrumb'] = [
                ['title' => lang("App.menu_dashboard"), 'route' => "/home", 'active' => false],
                ['title' => lang("App.form_{$this->route}_title"), 'route' => "/{$this->route}", 'active' => false],
                ['title' => lang("App.form_{$this->route}_add"), 'route'  => "", 'active' => true]
            ];

            $data['btn_return'] = [
                'title' => lang("App.form_{$this->route}_btn_back"),
                'route'   => "/{$this->route}",
                'class'   => 'btn btn-dark mr-1',
                'icon'  => 'fas fa-angle-left'
            ];

            $data['btn_submit'] = [
                'title' => lang("App.form_{$this->route}_btn_save"),
                'route'   => '',
                'class'   => 'btn btn-primary mr-1',
                'icon'  => 'fas fa-save'
            ];

            $data['route'] = $this->route;

            echo view("App\\Modules\\\\{$this->module}\\\\Views\\\\{$this->route}\\\\form",$data);
        }

        public function edit($token=null)
        {
            if(empty($token)){
                return redirect()->to("/{$this->route}");
            }

            helper('form');

            $data['title'] = [
                'module' => lang("App.form_{$this->route}_edit"),
                'page'   => lang("App.form_{$this->route}_edit"),
                'icon'  => 'fas fa-edit'
            ];

            $data['breadcrumb'] = [
                ['title' => lang("App.menu_dashboard"), 'route' => "/home", 'active' => false],
                ['title' => lang("App.form_{$this->route}_title"), 'route' => "/{$this->route}", 'active' => false],
                ['title' => lang("App.form_{$this->route}_edit"), 'route'  => "", 'active' => true]
            ];

            $data['btn_return'] = [
                'title' => lang("App.form_{$this->route}_btn_back"),
                'route'   => "/{$this->route}",
                'class'   => 'btn btn-dark mr-1',
                'icon'  => 'fas fa-angle-left'
            ];

            $data['btn_submit'] = [
                'title' => lang("App.form_{$this->route}_btn_save"),
                'route'   => '',
                'class'   => 'btn btn-primary mr-1',
                'icon'  => 'fas fa-save'
            ];

            $data['obj'] = $this->model->where($this->primary, $token)->first();
            if($data['obj']==null){
                return redirect()->to("/{$this->route}");
            }

            $data['route'] = $this->route;

            echo view("App\\Modules\\\\{$this->module}\\\\Views\\\\{$this->route}\\\\form",$data);
        }

        public function store()
        {
            $session = session();
            helper('form');

            {{RULES}}

            {{RULES_ERROR}}

            if ($this->validate($rules,$rules_error)){
                if(empty($this->request->getPost($this->primary))){
                    $this->model->save([
                        {{STORE_FIELD}}
                    ]);
                    $session->setFlashdata('sweet', ['success',lang("App.alert_{$this->route}_add")]);
                    return redirect()->to("/{$this->route}");
                }else{
                    $this->model->save([
                        $this->primary => $this->request->getPost($this->primary),
                        {{STORE_FIELD}}
                    ]);
                    $session->setFlashdata('sweet', ['success',lang("App.alert_{$this->route}_edit")]);
                    return redirect()->to("/{$this->route}");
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
                $this->model->where($this->primary, $id)->delete();
                $session->setFlashdata('sweet', ['success',lang("App.alert_{$this->route}_delete")]);
                return redirect()->to("/{$this->route}");
            }else{
                return redirect()->to('/login');
            }
        }
    }`;

    const model = `<%php
    namespace App\\Modules\\{{FOLDER_NAME}}\\Models;

    class {{CLASS_NAME}}Model extends \\App\\Models\\BaseModel
    {
        protected $table = '{{TABLE_NAME}}';
        protected $primaryKey = '{{TABLE_PRIMARY}}';
        protected $allowedFields = {{TABLE_FIELDS}};
        protected $useTimestamps = false;
        //protected $createdField  = 'created_at';
        //protected $updatedField  = 'updated_at';
    }`;

    const route = `<%php
    namespace Config;
    $routes = Services::routes();
    $routes->group('', ['namespace' => 'App\\Modules\\{{FOLDER_NAME}}\\Controllers'], static function($routes){
        $routes->get('{{ROUTE_NAME}}', '{{CLASS_NAME}}::index');
        $routes->get('{{ROUTE_NAME}}/add', '{{CLASS_NAME}}::add');
        $routes->get('{{ROUTE_NAME}}/edit/(:segment)', '{{CLASS_NAME}}::edit/$1');
        $routes->post('{{ROUTE_NAME}}/store', '{{CLASS_NAME}}::store');
        $routes->get('{{ROUTE_NAME}}/delete/(:segment)', '{{CLASS_NAME}}::delete/$1');
    });`;

    const index = `
    <%= $this->extend('themes/backend/focus2/layout/main');%>
    <%= $this->section('content') %>
    <!--Content Body-->
    <div class="content-body">
        <div class="container-fluid">
            <div class="row page-titles mx-0">
                <div class="col-sm-6 p-md-0">
                    <div class="welcome-text">
                        <h4><i class="<%= $title['icon']??'' %>"></i> <%= $title['module']??'' %></h4>
                        <span class="ml-1"><%= $title['page']??'' %></span>
                    </div>
                </div>
                <div class="col-sm-6 p-md-0 justify-content-sm-end mt-2 mt-sm-0 d-flex">
                    <ol class="breadcrumb">
                        <%php foreach ($breadcrumb??[] as $item) : %>
                            <%php if (!$item['active']) : %>
                                <li class="breadcrumb-item"><a href="<%= $item['route'] %>"><%= $item['title'] %></a></li>
                            <%php else : %>
                                <li class="breadcrumb-item active"><%= $item['title'] %></li>
                            <%php endif; %>
                        <%php endforeach; %>
                    </ol>
                </div>
            </div>

            <div class="row">
                <div class="col-12">
                    <div class="card">
                        <div class="card-header row">
                            <div class="col-sm-6">
                                <h4 class="card-title"><%= $title['page']??'' %></h4>
                            </div>
                            <div class="col-sm-6 justify-content-sm-end mt-2 mt-sm-0 d-flex">
                                <a href="<%= $btn_add['route']??'#'%>" class="<%= $btn_add['class']??''%>">
                                    <i class="<%= $btn_add['icon']??'' %>"></i> <%= $btn_add['title']??'' %>
                                </a>
                            </div>
                        </div>
                        <div class="card-body">
                            <div class="table-responsive">
                                <%php
                                use CodeIgniter\\View\\Table;
                                $table = $table??new Table();
                                echo $table->generate($grid??[]);
                                %>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <%= $this->endSection(); %>
    <%= $this->section('scripts');%>
    <!-- Datatable -->
    <%script% src="<%=site_url("themes/focus2/vendor/datatables/js/jquery.dataTables.min.js")%>"></%script%>
    <%script% src="<%=site_url("themes/focus2/vendor/pickers/daterange/moment.min.js")%>"></%script%>
    <%script% src="<%=site_url("themes/focus2/vendor/datatables/js/dataTables.datetime.js")%>"></%script%>
    <%script% src="<%=site_url("themes/focus2/vendor/datatables/js/dataTables.buttons.min.js")%>"></%script%>
    <%script% src="<%=site_url("themes/focus2/vendor/datatables/js/buttons.bootstrap4.min.js")%>"></%script%>
    <%script% src="<%=site_url("themes/focus2/vendor/datatables/js/jszip.min.js")%>"></%script%>
    <%script% src="<%=site_url("themes/focus2/vendor/datatables/js/pdfmake.min.js")%>"></%script%>
    <%script% src="<%=site_url("themes/focus2/vendor/datatables/js/vfs_fonts.js")%>"></%script%>
    <%script% src="<%=site_url("themes/focus2/vendor/datatables/js/buttons.html5.min.js")%>"></%script%>
    <%script% src="<%=site_url("themes/focus2/vendor/datatables/js/buttons.print.min.js")%>"></%script%>
    <%script% src="<%=site_url("themes/focus2/vendor/datatables/js/buttons.colVis.min.js")%>"></%script%>
    <!-- Alert -->
    <%script% src="<%=site_url("themes/focus2/vendor/sweetalert2/dist/sweetalert2.min.js")%>"></%script%>
    <%script% src="<%=site_url("themes/focus2/vendor/toastr/js/toastr.min.js")%>"></%script%>
    <!-- Custom -->
    <%script% src="<%=site_url("assets/js/main.js")%>"></%script%>
    <%script%>
        $(document).ready(function () {
            "use strict";
            let data = [];
            let order = [[0, "asc"]];
            let translate = '/themes/focus2/vendor/datatables/locales/<%=langJS()%>.json';
            let button = ["<%=lang("App.global_copy")%>","<%=lang("App.global_print")%>","<%=lang("App.global_excel")%>","<%=lang("App.global_pdf")%>"];
            loadDataTable('table-grid', '', translate, true, true, order, data, button);
        });
        function delete_{{ROUTE_NAME}}(id){
            "use strict";
            swal({
                title: "Are you sure you want to delete?",
                text: "You will not be able to retrieve this information!",
                type: "warning",
                showCancelButton: !0,
                confirmButtonColor: "#f34141",
                confirmButtonText: "Yes, Delete!",
                cancelButtonText: "Cancel",
                closeOnConfirm: !1
            }).then(function(isConfirm) {
                console.log(isConfirm);
                if (isConfirm.value) {
                    window.location.href = '/{{ROUTE_NAME}}/delete/'+id;
                }
            })
        }
    </%script%>
    <%= sweetAlert() %>
    <%= $this->endSection(); %>`;

    const form = `
    <%= $this->extend('themes/backend/focus2/layout/main');%>
    <%= $this->section('content') %>
    <!--Content Body-->
    <div class="content-body">
        <div class="container-fluid">
            <div class="row page-titles mx-0">
                <div class="col-sm-6 p-md-0">
                    <div class="welcome-text">
                        <h4><i class="<%= $title['icon']??'' %>"></i> <%= $title['module']??'' %></h4>
                        <span class="ml-1"><%= $title['page']??'' %></span>
                    </div>
                </div>
                <div class="col-sm-6 p-md-0 justify-content-sm-end mt-2 mt-sm-0 d-flex">
                    <ol class="breadcrumb">
                        <%php foreach ($breadcrumb??[] as $item) : %>
                            <%php if (!$item['active']) : %>
                                <li class="breadcrumb-item"><a href="<%= $item['route'] %>"><%= $item['title'] %></a></li>
                            <%php else : %>
                                <li class="breadcrumb-item active"><%= $item['title'] %></li>
                            <%php endif; %>
                        <%php endforeach; %>
                    </ol>
                </div>
            </div>
            <div class="row">
                <div class="col-12">
                    <div class="card">
                        <div class="card-header">
                            <h4 class="card-title"><%= $title['page']??'' %></h4>
                        </div>
                        <div class="card-body">
                            <%= formAlert() %>
                            <form class="form" action="/{{ROUTE_NAME}}/store" method="post">
                                <%= csrf_field() %>
                                <input type="hidden" name="{{TABLE_PRIMARY}}" value="<%= (isset($obj)) ? $obj['{{TABLE_PRIMARY}}'] : set_value('{{TABLE_PRIMARY}}') %>">
                                <div class="form-body">
                                    <div class="row">
                                    {{FORM_FIELDS}}
                                    </div>
                                </div>
                                <div class="form-actions mt-2">
                                    <a href="<%= $btn_return['route']??'#' %>" class="<%= $btn_return['class']??''%>">
                                        <i class="<%= $btn_return['icon']??'' %>"></i> <%= $btn_return['title']??'' %>
                                    </a>
                                    <button type="submit" class="<%= $btn_submit['class']??''%>">
                                        <i class="<%= $btn_submit['icon']??'' %>"></i> <%= $btn_submit['title']??'' %>
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <%= $this->endSection(); %>
    <%= $this->section('scripts');%>
    <!-- Required vendors -->
    <%script% src="<%=site_url("themes/focus2/vendor/global/global.min.js")%>"></%script%>
    <%script% src="<%=site_url("themes/focus2/js/quixnav-init.js")%>"></%script%>
    <%script% src="<%=site_url("themes/focus2/js/custom.min.js")%>"></%script%>
    <%script% src="<%=site_url("themes/focus2/vendor/select2/js/select2.full.min.js")%>"></%script%>
    <!-- Form -->
    <%script%>
        $(document).ready(function () {
            "use strict";
            $('form :input:visible:first').focus();
        });
    </%script%>
    <%= $this->endSection(); %>`;

    const sql_install = ``;

    const sql_uninstall = ``;

    $("#btnGenerate").click(function() {
        let csrfName = $("#csrf_token").attr("name");
        let csrfHash = $("#csrf_token").val();
        let dataToSend = {
            [csrfName]: csrfHash,
            jsonData: {
                classMaker,
                tableDDL,
                relationshipJson,
                sqlInstallMaker,
                sqlUninstallMaker,
                sqlUpdateMaker,
                controllerMaker,
                modelMaker,
                routeMaker,
                indexMaker,
                formMaker,
                appJsonMaker: appJson,
                langJsonMaker : langJson,
            }
        };
        $.ajax({
            url: "<?=site_url("/tools/generate")?>",
            type: "POST",
            contentType: "application/json",
            data: JSON.stringify(dataToSend, null, 2),
            dataType: "json",
            success: function(response) {
                if(response.url) {
                    let link = document.createElement("a");
                    link.href = response.url;
                    link.download = `${response.name}.zip`;
                    link.click();
                    $("#csrf_token").val(response.csrf_token);
                    msgAlert('success','Generated Code','Code generated successfully!')
                } else {
                    msgAlert('error','An error occurred','Error generating ZIP file.')
                }
            },
            error: function(xhr, status, error) {
                console.error("Erro:", error);
                msgAlert('error','An error occurred',`Return: ${xhr.responseText}`);
            }
        });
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
