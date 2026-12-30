Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627402;
	b=F9lenmrBz9d41mG5UU/btplqXlzO4YiJSGNJb72VLDpbboKyWuUS2Ox7fcf/BY8WZo7/
	 vML8eQOtWIVSi1FUcH/sqoy/RGrIItqgV44ICFNgbqmrSCYYGkDABDhdIV/If1r9LyDX4
	 H+UAThCKFuc5FaxTbpW1ZWTb+i1j58VxBhxpUh3B5k+RCfNhxnwuyQkT3vzeuqB5OV1UY
	 suz562CdpHuYRsTibsdb+JUnjPcnLn/LK00nsLGg+AkmR37RtnRR4MSGy20UAGYkCMWoL
	 ZcMph7R+tW74WDHQsoDZCzRLYFwM+z2bnanIyPIz0I966aVyPjEU2QwdCbF1M5VTDnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=xjaboELYonBtQtSGyeaenhTIgfFpPA/AOMkvl5E5iEk=;
	b=PoW8IEH2uxUr/IP+VT+BeNuZYI0jL1tknpWR1duBmKlFpbLirKNVVk/iOtprosODjPNP
	 WKEMUfifZMefWDRTjwd4Sy/kmRb5zveX+B+i226Rwei4VQQyb2iZbvjJY+Zx15xH4CAkj
	 B4dgmfbftQ0WScG7HANDo4aPDckjBIJwIdN+RJyfQ0YdmCzbR3zYUU4PbQhTapNaTVagY
	 sxWkart84kP2qrxBAVlCvjjIhR7KcPGHHwyoqO/X840MzX80jPYNiGH4fAYlcYPXBNs9q
	 LL4lY88e2SRCubRr5bKapDwzbt+s4V/lhYbwtT7+T9Ta0EREIyh8CYxA3pXDbF68Xng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="RJMib/qJ";
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEE0606A69E
	for <google-soc@lists.linux.dev>; Wed, 30 Dec 2026 10:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FEE0606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RJMib/qJ
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5a89895a1dso121539366b.2
        for <google-soc@lists.linux.dev>; Wed, 30 Dec 2026 02:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627401; x=1799232201; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xjaboELYonBtQtSGyeaenhTIgfFpPA/AOMkvl5E5iEk=;
        b=RJMib/qJpRa576VRI6hH5WYSWJkpB3imViPkHHDe5/aNiPIDnsFKoUYcVChvulpxsO
         nzisIlC99iDv+fsMAAzNOZjuIqKG5bCxD/E8TJY76J11CW6n1exb/SYMao8ya1u9jDA0
         ljTaZFnotJlOld3SsNVTk6Z1QLrsnqgOEKPK2JYkW3Xd4JZU2cbli7bIgQ4WUue/YqsM
         fCpxtyWdt8eROSFhvwl1iZG4xpcz8yVjGXTrR+HHH1/2oZwvYfallBN9YDeIHEV2hfz8
         iQo31KyIXT08KyxAf5zYxdEUpgdKGWPZC1HcRZ32/tiVlBWNhxgHr9g3WdyNHNm8SBIE
         Zw1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627401; x=1799232201;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xjaboELYonBtQtSGyeaenhTIgfFpPA/AOMkvl5E5iEk=;
        b=kCiZ8xZ3sapD9HkExkFABUUa5WJhcDJZZmGcBXWwjpjJRltOs97VQD9wwUgBbh+8Hn
         3v0rzHfo00YWq6aUM2MV9XFv7fhqQFeKhzoksJkdT1B7jaPZdlVvTgId0DOYyCtzYjHB
         9CgWsiv+FzSxURvTyf0UfzUs9XhS5mGYGfbGxm+tcchTTd9e7e+bCmf+f8yh6ZQ3gvMQ
         AUXN1HQZWwQkzY7z2KgfpOXB6G5KvJkXr4IGNK45bwMZ939poq4ZZHb2LFDALYe+8qtR
         IyjOiv+T8VvjXEYlTOKE9VEvNT6BNuZmGPGAoNeUsgTXwJmLsCsT4atzXOO9bC7FQOoM
         kb4w==
X-Forwarded-Encrypted: i=1; AL+hErEMgBMzM6qjgAHGqdejPXQ8sqc3uGYknstK7Lt6Scs7xsjHut1DL7EOU0YQx2ibbPY75xJqUHwLWqip@lists.linux.dev
X-Gm-Message-State: AB4q+uHWPiuj70KbLEL8oeEN23pN+2Qrx/cX10stQ8ajuSbL4Vn0gttT
	LygDzW1UigzPeHeISNRbwD55nDxQVanTEKDArzoprPN1KmoybgoR62T2zv5lpVfunnA=
X-Gm-Gg: AZFdTZf3qSkEay4sKa46dBCEMdjLeU+CjKPJ2EHPBjgXGnb9suoTiCgB6z2CNA4kSPO
	lr5wR0YYAY2s0i/UJYQoQpsG51IYYcdhl6JvMp5uu4qktoZC0CpjZ7/IlLyfZfsjGdREBpoQhQf
	rxMyNksnpMYo3v6qSZCGyOCSc+w2M9QOvB6F686zUZwIdNUXR0xEwwlh97HxTMW0BBNnTqJvgbS
	6vN/LFKmGuGYs8FaqSRfYwifB2tthrxkIN/txr7ZPqk0stFcqyB3dxRvSY0Ig4teY2iHrpqV9XD
	nALvyCeclxYJHJPcM4kdn+edIXz0R27+pb6IeJ6r8cytblSGLJKUpUnnECXNvD/foF74wk9tR6g
	yr6iDs4sbzPqjHEllzgW0Wqe950Odvkn7RW2bBZbSAahPFXXr/S3deUGp5/Txjaf7peGtNyrMXi
	+FX6ySBjraebnARkoReoJAfHhHDv+B1ykBVExyLXfeV7O2/TfkgPZ6mgWbWkfqUTHWeSuFqqGo+
	bqHkEiLtoUzQvyrAH/N0Fq2f1gLzgBnHvTBsjQ7WV+hKM50wIuBfsywlyNmRIMEGtAbGCBjbDty
	OgI7yueQ2URjZ6QjKDju9cBBoTp5q5kgWaK3q+G2sGtgb4bwC7GeG1oSyN20gOXugZnBGHMfwqE
	SiD3tv3swLQxnDObaH1XOnujidy17uYvaKoZUbTs=
X-Received: by 2002:a17:907:da4:b0:c59:bdf2:c5d3 with SMTP id a640c23a62f3a-c59ea94435fmr1523929166b.43.1798627400761;
        Wed, 30 Dec 2026 02:43:20 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:20 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:17 +0000
Subject: [PATCH v2 12/15] scsi: ufs: dwc-google: enable Auto-Hibern8
X-Mailing-List: google-soc@lists.linux.dev
List-Id: <google-soc.lists.linux.dev>
List-Post: <mailto:google-soc@lists.linux.dev>
List-Help: <mailto:google-soc+help@lists.linux.dev>
List-Subscribe: <mailto:google-soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:google-soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:google-soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-blazer-ufs-v2-12-e7a333deffb9@linaro.org>
References: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
In-Reply-To: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Enable Auto-Hibern8 on the Tensor G5 UFS host controller so the UniPro
link enters Hibern8 automatically during idle periods to save power.

Enabling Auto-Hibern8 requires three workarounds on this controller:

- Atomic UIC command register writes when Auto-Hibern8 is active,
  because interrupting the register write sequence can break the
  command.
- Disabling Auto-Hibern8 and waking the link out of Hibern8 during
  submission queue abort, because submission queue cleanup does not
  complete while the controller idles in Hibern8 and clearing the idle
  timer alone does not exit Hibern8.
- Keeping Auto-Hibern8 disabled across software-initiated Hibern8
  transitions, following Synopsys guidance not to enter software Hibern8
  while Auto-Hibern8 is enabled.

Drop UFSHCD_QUIRK_BROKEN_AUTO_HIBERN8 so the core programs its default
idle timer, set UFSHCD_QUIRK_AH8_BREAKS_DME and
UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT, and implement .hibern8_notify() to
pause Auto-Hibern8 from software Hibern8 entry until Hibern8 exit.

Track the pause with hba->ahit_mutex and hba->ahit_disable_depth so
concurrent sysfs idle-timer updates cannot re-enable Auto-Hibern8 in
between. Clear the paused state after link startup and on resume when
the link is already active, as failed Hibern8 transitions recover
without a Hibern8 exit notification.

Host controller and M-PHY power gating during Auto-Hibern8 remain
disabled.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/host/ufs-dwc-google.c | 82 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 80 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/host/ufs-dwc-google.c b/drivers/ufs/host/ufs-dwc-google.c
index a78cca5f4054..04c4cd624236 100644
--- a/drivers/ufs/host/ufs-dwc-google.c
+++ b/drivers/ufs/host/ufs-dwc-google.c
@@ -9,7 +9,9 @@
 #include <linux/array_size.h>
 #include <linux/bitfield.h>
 #include <linux/bits.h>
+#include <linux/cleanup.h>
 #include <linux/clk.h>
+#include <linux/compiler.h>
 #include <linux/delay.h>
 #include <linux/dev_printk.h>
 #include <linux/device.h>
@@ -20,6 +22,7 @@
 #include <linux/io.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/notifier.h>
 #include <linux/platform_device.h>
 #include <linux/pm.h>
@@ -59,6 +62,7 @@ struct ufs_dwc_google_host {
 	void __iomem *top_mmio;
 	struct gpio_desc *reset;
 	struct notifier_block genpd_nb;
+	bool ah8_paused;		/* protected by hba->ahit_mutex */
 };
 
 static int ufs_dwc_google_genpd_notify(struct notifier_block *nb,
@@ -188,8 +192,9 @@ static int ufs_dwc_google_init(struct ufs_hba *hba)
 	}
 
 	ufshcd_set_variant(hba, host);
-	hba->quirks |= UFSHCD_QUIRK_BROKEN_AUTO_HIBERN8 |
-		       UFSHCD_QUIRK_SET_IID_TO_ONE;
+	hba->quirks |= UFSHCD_QUIRK_SET_IID_TO_ONE |
+		       UFSHCD_QUIRK_AH8_BREAKS_DME |
+		       UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT;
 
 	return 0;
 }
@@ -217,6 +222,47 @@ static int ufs_dwc_google_set_dma_mask(struct ufs_hba *hba)
 	return dma_set_mask_and_coherent(hba->dev, DMA_BIT_MASK(36));
 }
 
+/*
+ * Keep Auto-Hibern8 off while the link is in software-initiated Hibern8. The
+ * nesting count blocks sysfs updates of the idle timer in the meantime.
+ */
+static void ufs_dwc_google_ah8_pause(struct ufs_hba *hba)
+{
+	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+
+	if (!ufshcd_is_auto_hibern8_supported(hba))
+		return;
+
+	guard(mutex)(&hba->ahit_mutex);
+	if (!host->ah8_paused) {
+		host->ah8_paused = true;
+		hba->ahit_disable_depth++;
+	}
+	ufshcd_writel(hba, 0, REG_AUTO_HIBERNATE_IDLE_TIMER);
+}
+
+static void ufs_dwc_google_ah8_unpause(struct ufs_hba *hba, bool restore_hw)
+{
+	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+
+	if (!ufshcd_is_auto_hibern8_supported(hba))
+		return;
+
+	guard(mutex)(&hba->ahit_mutex);
+	if (!host->ah8_paused)
+		return;
+
+	host->ah8_paused = false;
+	if (!--hba->ahit_disable_depth) {
+		bool skip = hba->ahit_skip_restore;
+
+		hba->ahit_skip_restore = false;
+		if (!skip && restore_hw)
+			ufshcd_writel(hba, READ_ONCE(hba->ahit),
+				      REG_AUTO_HIBERNATE_IDLE_TIMER);
+	}
+}
+
 static int ufs_dwc_google_link_startup_pre(struct ufs_hba *hba)
 {
 	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
@@ -252,6 +298,13 @@ static int ufs_dwc_google_link_startup_post(struct ufs_hba *hba)
 	val &= ~(LP_AH8_POWER_GATING_EN | LP_POWER_GATING_EN);
 	ufshcd_writel(hba, val, REG_BUSTHRTL);
 
+	/*
+	 * A failed Hibern8 entry or exit is recovered by restarting the link,
+	 * without a Hibern8 exit notification. The core reprograms the
+	 * Auto-Hibern8 idle timer after link startup.
+	 */
+	ufs_dwc_google_ah8_unpause(hba, false);
+
 	return 0;
 }
 
@@ -334,6 +387,29 @@ ufs_dwc_google_pwr_change_notify(struct ufs_hba *hba,
 	}
 }
 
+static void ufs_dwc_google_hibern8_notify(struct ufs_hba *hba,
+					  enum uic_cmd_dme cmd,
+					  enum ufs_notify_change_status status)
+{
+	if (cmd == UIC_CMD_DME_HIBER_ENTER && status == PRE_CHANGE)
+		ufs_dwc_google_ah8_pause(hba);
+	else if (cmd == UIC_CMD_DME_HIBER_EXIT && status == POST_CHANGE)
+		ufs_dwc_google_ah8_unpause(hba, true);
+}
+
+static int ufs_dwc_google_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
+{
+	/*
+	 * If an earlier resume rollback failed to re-enter Hibern8 after
+	 * PRE_CHANGE paused Auto-Hibern8, the link is already active and no
+	 * Hibern8 exit notification will follow.
+	 */
+	if (ufshcd_is_link_active(hba))
+		ufs_dwc_google_ah8_unpause(hba, false);
+
+	return 0;
+}
+
 static int ufs_dwc_google_mcq_config_resource(struct ufs_hba *hba)
 {
 	hba->mcq_base = hba->mmio_base + ufshcd_mcq_queue_cfg_addr(hba);
@@ -373,6 +449,8 @@ static const struct ufs_hba_variant_ops ufs_dwc_google_hba_vops = {
 	.link_startup_notify	= ufs_dwc_google_link_startup_notify,
 	.negotiate_pwr_mode	= ufs_dwc_google_negotiate_pwr_mode,
 	.pwr_change_notify	= ufs_dwc_google_pwr_change_notify,
+	.hibern8_notify		= ufs_dwc_google_hibern8_notify,
+	.resume			= ufs_dwc_google_resume,
 	.device_reset		= ufs_dwc_google_device_reset,
 	.mcq_config_resource	= ufs_dwc_google_mcq_config_resource,
 	.op_runtime_config	= ufs_dwc_google_op_runtime_config,

-- 
2.98.0.rc2.307.g244b56dba8-goog

