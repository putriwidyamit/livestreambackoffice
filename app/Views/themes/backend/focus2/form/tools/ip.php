<?= $this->extend('themes/backend/focus2/layout/main');?>
<?= $this->section('content') ?>
<link rel="stylesheet" href="<?=site_url("assets/vendor/leaflet/leaflet.css")?>" />
<style>
    .scrollable-card {
        max-height: 400px;
        overflow-y: auto;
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
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header text-dark">
                        <h4><i class="fas fa-ban"></i> <?=lang("App.maker_ip_title_0")?></h4>
                    </div>
                    <div class="card-body">
                        <form id="block-ip-form">
                            <input type="hidden" id="csrf_token" name="<?= csrf_token() ?>" value="<?= csrf_hash() ?>">
                            <div class="form-row">
                                <div class="col-md-4 mb-3">
                                    <label for="ip-address"><?=lang("App.maker_ip_form_1")?></label>
                                    <input type="text" class="form-control" id="ip-address" placeholder="<?=lang("App.maker_ip_form_3")?>" required>
                                </div>
                                <div class="col-md-8 mb-3">
                                    <label for="block-reason"><?=lang("App.maker_ip_form_2")?></label>
                                    <input type="text" class="form-control" id="block-reason" placeholder="<?=lang("App.maker_ip_form_4")?>" required>
                                </div>
                            </div>
                            <button type="submit" class="btn btn-danger"><i class="fas fa-ban"></i> <?=lang("App.maker_ip_form_5")?></button>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <div class="row" id="blockedIPs" style="display: none;">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header text-dark">
                        <h4><i class="fas fa-list"></i> <?=lang("App.maker_ip_title_1")?></h4>
                    </div>
                    <div class="card-body">
                        <ul id="blocked-ips-list" class="list-group text-dark"></ul>
                    </div>
                </div>
            </div>
        </div>

        <div class="row">
            <div class="col-md-6">
                <div class="card mb-4">
                    <div class="card-header text-dark">
                        <h4><i class="fas fa-chart-bar"></i> <?=lang("App.maker_ip_title_2")?></h4>
                    </div>
                    <div class="card-body scrollable-card">
                        <table class="table table-striped">
                            <thead>
                            <tr>
                                <th>#</th>
                                <th><?=lang("App.maker_ip_form_6")?></th>
                                <th><?=lang("App.maker_ip_form_7")?></th>
                                <th><?=lang("App.maker_ip_form_8")?></th>
                                <th><?=lang("App.maker_ip_form_9")?></th>
                                <th><?=lang("App.maker_ip_form_10")?></th>
                            </tr>
                            </thead>
                            <tbody id="top-ips-table">
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="card mb-4">
                    <div class="card-header text-dark">
                        <h4><i class="fas fa-map-marked-alt"></i> <?=lang("App.maker_ip_title_3")?></h4>
                    </div>
                    <div id="map" style="height: 400px; z-index:2;"></div>
                </div>
            </div>
        </div>

        <div class="card">
            <div class="card-header text-dark">
                <h4><i class="fas fa-chart-line"></i> <?=lang("App.maker_ip_title_4")?></h4>
            </div>
            <div class="card-body">
                <canvas id="accessGraph" height="70"></canvas>
            </div>
        </div>
    </div>
</div>
<?= $this->endSection(); ?>

<?= $this->section('scripts');?>
<script src="<?=site_url("assets/vendor/chart/chart.js")?>"></script>
<script src="<?=site_url("assets/vendor/leaflet/leaflet.js")?>"></script>
<script src="<?=site_url("assets/js/main.js")?>"></script>
<script>
    const blockedIPs = <?= json_encode($blocked) ?>;
    const topIPs = <?= json_encode($ips) ?>;
    const fictitiousData = <?= json_encode($accessGraph) ?>;

    function toggleBlockedIPs() {
        const el = document.getElementById("blockedIPs");
        if (blockedIPs.length === 0) {
            el.style.display = "none";
        } else {
            el.style.display = "block";
        }
    }

    function renderBlockedIPs() {
        const list = document.getElementById("blocked-ips-list");
        list.innerHTML = "";
        blockedIPs.forEach((item, index) => {
            const listItem = document.createElement("li");
            listItem.className = "list-group-item d-flex justify-content-between align-items-center";
            listItem.innerHTML = `
                    ${item.ip} - ${item.reason}
                    <button class="btn btn-sm btn-danger" onclick="unblockIP(${index})"><i class="fas fa-unlock"></i> <?=lang("App.maker_ip_form_13")?></button>
                `;
            list.appendChild(listItem);
        });
        toggleBlockedIPs();
    }

    function unblockIP(index) {
        let ip = blockedIPs[index]['ip'];
        send(ip,'remove','remove');
        blockedIPs.splice(index, 1);

    }

    async function renderTopIPs() {
        const tableBody = document.getElementById("top-ips-table");
        tableBody.innerHTML = "";

        for (const item of topIPs) {
            try {
                const response = await fetch(`http://ip-api.com/json/${item.ip}`);
                const data = await response.json();

                if (data.status === "success") {
                    const city = data.city || "Desconhecido";
                    const countryCode = data.countryCode || "Desconhecido";

                    const row = document.createElement("tr");
                    row.innerHTML = `
                            <td>${topIPs.indexOf(item) + 1}</td>
                            <td>${item.ip}</td>
                            <td>${item.count}</td>
                            <td>${city}</td>
                            <td>${countryCode} <img src="https://flagsapi.com/${countryCode}/flat/24.png"></td>
                            <td><button class="btn btn-sm btn-danger" title="Unlock" onclick="blockIPFromTop('${item.ip}')"><i class="fas fa-ban"></i></button></td>
                        `;
                    tableBody.appendChild(row);
                    if (data.lat && data.lon) {
                        L.marker([data.lat, data.lon])
                            .addTo(map)
                            .bindPopup(`${city}, ${countryCode} (${item.ip})`)
                            .openPopup();
                    }
                } else {
                    console.warn(`Error getting location for IP ${item.ip}:`, data.reason);
                }
            } catch (error) {
                console.error("Error querying API:", error);
            }
        }
    }

    function blockIPFromTop(ip) {
        const reason = prompt("<?=lang("App.maker_ip_form_11")?>");
        if (reason) {
            send(ip,reason,'add');
        }
    }

    const labels = fictitiousData.data.map(item => item.day);
    const data = fictitiousData.data.map(item => item.access);

    const ctx = document.getElementById('accessGraph').getContext('2d');
    const accessGraph = new Chart(ctx, {
        type: 'line',
        data: {
            labels: labels,
            datasets: [{
                label: '<?=lang("App.maker_ip_form_12")?>',
                data: data,
                borderColor: 'rgba(75, 192, 192, 1)',
                borderWidth: 2,
                fill: false
            }]
        },
        options: {
            responsive: true,
            plugins: {
                legend: {
                    display: true
                }
            }
        }
    });

    function initMap() {
        window.map = L.map('map').setView([0, 0], 2);
        L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
            maxZoom: 18,
            attribution: '© OpenStreetMap contributors'
        }).addTo(window.map);
    }

    document.getElementById("block-ip-form").addEventListener("submit", function (e) {
        e.preventDefault();
        const ip = document.getElementById("ip-address").value;
        const reason = document.getElementById("block-reason").value;
        send(ip,reason,'add');
    });

    function send(ip,reason,action){
        let csrfName = $("#csrf_token").attr("name");
        let csrfHash = $("#csrf_token").val();
        let dataToSend = {
            [csrfName]: csrfHash,
            ip: ip,
            reason: reason,
            action: action
        };
        if (ip && reason) {
            $.ajax({
                url: "<?=site_url("/tools/ip")?>",
                type: "POST",
                contentType: "application/json",
                data: JSON.stringify(dataToSend, null, 2),
                dataType: "json",
                success: function(response) {
                    if(action === 'add'){
                        blockedIPs.push({ ip, reason });
                        msgAlert('success','Saved','Saved successfully!')
                        document.getElementById("block-ip-form").reset();
                    }

                    if(action === 'remove'){
                        msgAlert('success','Deleted','Successfully deleted!')
                    }

                    renderBlockedIPs();
                    $("#csrf_token").val(response.csrf_token);
                },
                error: function(xhr, status, error) {
                    console.error("Erro:", error);
                    msgAlert('error','An error occurred',`Return: ${xhr.responseText}`);
                }
            });
        }
    }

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

    renderBlockedIPs();
    initMap();
    renderTopIPs();
</script>

<?= sweetAlert() ?>
<?= toastAlert() ?>
<?= $this->endSection(); ?>
