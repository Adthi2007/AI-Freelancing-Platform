<?php
function h($v){return htmlspecialchars((string)$v,ENT_QUOTES,'UTF-8');}
function rows($stmt){$out=[];if($stmt)while($r=sqlsrv_fetch_array($stmt,SQLSRV_FETCH_ASSOC))$out[]=$r;return $out;}
function dateText($v){return $v instanceof DateTime?$v->format('Y-m-d H:i'):(string)$v;}
function adminRequired(){if(empty($_SESSION['AdminID'])){header('Location: login.php');exit;}}
function layoutStart($title){$inAdmin=basename(dirname($_SERVER['SCRIPT_NAME']))==='admin';$adminHref=$inAdmin?'dashboard.php':'/AIFreelance_Final/Admin/admin/dashboard.php';echo '<!doctype html><html><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>'.h($title).'</title><link rel="stylesheet" href="../assets/style.css"></head><body><header><strong>AI Freelance Marketplace</strong><nav><a href="/AIFreelance_Final/PaymentReview/payments/history.php">Payments</a><a href="/AIFreelance_Final/PaymentReview/reviews/index.php">Reviews</a><a href="'.h($adminHref).'">Admin</a></nav></header><main><h1>'.h($title).'</h1>';}
function layoutEnd(){echo '</main><footer>Member 05 &amp; Member 06 module</footer></body></html>';}
