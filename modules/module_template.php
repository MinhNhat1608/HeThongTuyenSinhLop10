<?php
// Dùng file này làm mẫu: đặt $currentPage, $pageTitle và danh sách chức năng trước khi include header.
$currentPage = isset($currentPage) ? $currentPage : 'module1';
$pageTitle   = isset($pageTitle) ? $pageTitle : 'Module';
$features    = isset($features) ? $features : array();
require_once dirname(dirname(__FILE__)) . '/includes/header.php';
?>
<div class="page-heading">
<div>
<h1>
<?php echo htmlspecialchars($pageTitle); ?>
</h1>
<p>Chọn chức năng nghiệp vụ để bắt đầu làm việc.</p>
</div>
</div>
<div class="feature-grid">
<?php foreach ($features as $feature) {
    $href  = isset($feature['href']) ? $feature['href'] : '#';
    $icon  = isset($feature['icon']) ? $feature['icon'] : '📌';
    $title = isset($feature['title']) ? $feature['title'] : '';
    $desc  = isset($feature['desc']) ? $feature['desc'] : '';
?>
  <a class="feature-card" href="<?php echo htmlspecialchars($href); ?>">
<div class="feature-icon">
<?php echo htmlspecialchars($icon); ?>
</div>
<h3>
<?php echo htmlspecialchars($title); ?>
</h3>
<p>
<?php echo htmlspecialchars($desc); ?>
</p>
<span class="feature-action">Mở chức năng →</span>
</a>
<?php } ?>
</div>
<?php require_once dirname(dirname(__FILE__)) . '/includes/footer.php'; ?>