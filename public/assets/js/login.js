"use strict";
function load(){
    document.getElementById('msg').style.display = 'block';
    setTimeout(function(){
        document.getElementById("sendForm").submit();
    }, 500);
}
function pass(){
    if(document.getElementById('password').type === 'text'){
        document.getElementById('password').type = 'password';
        document.getElementById('btn_pass').innerHTML = '<i class="far fa-eye"></i>';
    }else{
        document.getElementById('password').type = 'text';
        document.getElementById('btn_pass').innerHTML = '<i class="far fa-eye-slash"></i>';
    }
}
function accepted(){
    document.getElementById('accept').checked = true;
    $('.terms-conditions-modal-lg').css('display', 'none');
    $('.modal-backdrop').remove();
}