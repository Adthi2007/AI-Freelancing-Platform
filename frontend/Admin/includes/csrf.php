<?php
if (session_status() !== PHP_SESSION_ACTIVE) session_start();
if (empty($_SESSION['csrf_token'])) $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
function csrfField(){ echo '<input type="hidden" name="csrf_token" value="'.htmlspecialchars($_SESSION['csrf_token'],ENT_QUOTES).'">'; }
function verifyCSRF(){ $t=$_POST['csrf_token']??''; if(!is_string($t)||!hash_equals($_SESSION['csrf_token']??'', $t)){http_response_code(403);exit('Invalid security token.');} }
