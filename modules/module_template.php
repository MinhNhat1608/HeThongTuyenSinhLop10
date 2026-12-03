<?php
// Dùng file này làm mẫu: đặt $currentPage, $pageTitle và danh sách chức năng trước khi include header.
$currentPage = $currentPage ?? 'module1';
$pageTitle = $pageTitle ?? 'Module';
$features = $features ?? [];
require __DIR__ . '/../includes/header.php';
?>
<div class="page-heading">
<div>
<h1>
<?= htmlspecialchars($pageTitle) ?>
</h1>
<p><?= htmlspecialchars($pageDescription ?? 'Chọn chức năng nghiệp vụ để bắt đầu làm việc.') ?></p>
</div>
</div>
<div class="feature-grid">
<?php foreach ($features as $feature): ?>
  <a class="feature-card" href="<?= htmlspecialchars($feature['href'] ?? '#') ?>">
<div class="feature-icon">
<?= htmlspecialchars($feature['icon'] ?? '📌') ?>
</div>
<h3>
<?= htmlspecialchars($feature['title']) ?>
</h3>
<p>
<?= htmlspecialchars($feature['desc'] ?? '') ?>
</p>
<?php if (!empty($feature['accessNote'])): ?>
<small style="display:block;margin-top:8px;color:<?= !empty($feature['accessGranted']) ? '#15803d' : '#b45309' ?>;font-size:12px"><?= htmlspecialchars($feature['accessNote']) ?></small>
<?php endif; ?>
<span class="feature-action"><?= htmlspecialchars($feature['action'] ?? 'Mở chức năng') ?> →</span>
</a>
<?php endforeach; ?>
</div>
<?php require __DIR__ . '/../includes/footer.php'; ?>
