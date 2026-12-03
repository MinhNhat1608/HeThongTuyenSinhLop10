<?php
// Dùng file này làm mẫu: đặt $currentPage, $pageTitle và danh sách chức năng trước khi include header.
$currentPage = $currentPage ?? 'module1';
$pageTitle = $pageTitle ?? 'Module';
$features = $features ?? [];
require __DIR__ . '/../includes/header.php';
?>
<section class="module-welcome module-welcome-<?= htmlspecialchars($currentPage) ?>">
    <div class="module-welcome-copy">
        <span class="module-welcome-kicker"><span aria-hidden="true">✦</span> KHÔNG GIAN NGHIỆP VỤ</span>
        <h1><?= htmlspecialchars($pageTitle) ?></h1>
        <p><?= htmlspecialchars($pageDescription ?? 'Chọn một chức năng bên dưới để bắt đầu.') ?></p>
    </div>
    <div class="module-welcome-exam">
        <span class="module-exam-icon" aria-hidden="true">🗓️</span>
        <div><small>KỲ TUYỂN SINH ĐANG THEO DÕI</small><strong><?= htmlspecialchars($examName ?? 'Kỳ tuyển sinh lớp 10') ?></strong></div>
    </div>
</section>
<?php if (!empty($permissionLoadError)): ?>
<div class="global-alert-error" role="alert"><?= htmlspecialchars($permissionLoadError) ?></div>
<?php endif; ?>
<div class="feature-grid module-feature-grid">
<?php foreach ($features as $featureIndex => $feature): ?>
  <a class="feature-card module-feature-card" href="<?= htmlspecialchars($feature['href'] ?? '#') ?>" aria-label="<?= htmlspecialchars(($feature['action'] ?? 'Mở chức năng') . ': ' . $feature['title']) ?>">
<div class="feature-card-top"><div class="feature-icon">
<?= htmlspecialchars($feature['icon'] ?? '📌') ?>
    </div><span class="feature-card-index"><?= sprintf('%02d', $featureIndex + 1) ?></span></div>
<h3>
<?= htmlspecialchars($feature['title']) ?>
</h3>
<p>
<?= htmlspecialchars($feature['desc'] ?? '') ?>
</p>
<?php if (!empty($feature['accessNote'])): ?>
<small style="display:block;margin-top:8px;color:<?= !empty($feature['accessGranted']) ? '#15803d' : '#b45309' ?>;font-size:12px"><?= htmlspecialchars($feature['accessNote']) ?></small>
<?php endif; ?>
<span class="feature-action"><?= htmlspecialchars($feature['action'] ?? 'Bắt đầu') ?> <span aria-hidden="true">→</span></span>
</a>
<?php endforeach; ?>
</div>
<?php require __DIR__ . '/../includes/footer.php'; ?>
