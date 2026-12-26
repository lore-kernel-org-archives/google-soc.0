Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273173;
	b=Lb4mZKfhhIKpQAQyomp1wHVbXdRAaE10e+MjaEEXANFDSRS75dHHWGtR1IYaEuk47C17
	 oLQQ3nrSgwkonNtNvu/DpZgArvxvmYmBFbUWHR/nfl/btkIyovsDr7XeUSlMBZddkEwNV
	 0SI3Lw65x1V1ZJXnv/d12J2+0Gvk5YhrrEKfGBXEfO3it4R0aK6NOuwggAUX/6G0RD/fY
	 vhZ+z2SHKlWbBaPijvRp7SX9CBfIGjCGcUGcaP8RWyzCWGSfRVAgkxmZR9y0MpjEDx+Pj
	 EC0mC6IeqYuRSw2AjCtgneGGaSCBm910LG5+h6KFB5ymur9tCqJ3X1JOxoQpU9xDPdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=AZAGIM60XbW0mYvxvLdQx0FxpfhGqhHfmZNPS5j+g6U=;
	b=4TqX560ukcg6L3B93xmoRDOvWgxuL66UOr13Ycih8IA5NJrp3LoPVe4Exh9CRM7ftrd0
	 u8RMQu4RprHXdXOf0bHvzBDD12jhDlRKPgPu1g+ycuwrv2eTcLeHjrse47BEvHhB+FBw+
	 Ha5S5vXZZlEuwci9F3iQoxDbXV62digb/e871PKo8nqwik676tKscsBgPRfbezrdAftwr
	 AmrTQhk8ChKsESY579se+xJ/y1/Ox8IGrWx5OgBLBScirm+Nc14XXxA8ZzsX5I0pRgY8W
	 u9Iu80p7iW2XBg223iGjC0KBWe6sSgEjHXGN+QRfOgQDkVgBQpTZTl7ToKWvadOozeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DumYRJIU;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA31A606A31F
	for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 08:19:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA31A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DumYRJIU
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so4920846a12.0
        for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 00:19:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273171; x=1798877971; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AZAGIM60XbW0mYvxvLdQx0FxpfhGqhHfmZNPS5j+g6U=;
        b=DumYRJIUUwA0qXhEI4nESm7Gt9CWQVHOnYlga0ezSHQ6c8CX3LTF1qjDG6WU9/GNn2
         ffqu78zwS/7w6WF0Yn2d5Q96wA8/NNIEbNXPHrHAH44SmnVDaqoBmyA+wwu38gwvYmps
         6azrM92OwL9YBdlHBFx6uphBCa2sAdc2TaBHLwgkYLv8PK3lWjitNoW9miylv663FBty
         j/G4cSwni3QkYIGetPBRPFcy3QjSavqJas176LEyo9TACBtuWuHpqxbh84Z6Qhli+LKU
         Unh6ThnGERAvXswwQb9V+GVZ7hBMTDjTFt6/yuT+iNWgJ32sFIFMAkfSlccmx3zGJ8JE
         UARw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273171; x=1798877971;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AZAGIM60XbW0mYvxvLdQx0FxpfhGqhHfmZNPS5j+g6U=;
        b=dGg9nsWvEja3eB9pu3MciXUMf4cgRZqcDbUG3+mULBbzN+H3QVXJPqO0/wodbXS2YN
         X70ziNrhpMpMElV61eeYE71HMPZ4960wiu0DVPc1zuML24dQXVg1lGMjipAVFMHDwH1j
         CQPxdzDwGeKnbCqKgxk09KFb9m/eDH/DqWo3n742/GIuBd3mYGH7jWclkayDkj4SbK8o
         YUalrnHWSGxHQfZlMDad4sQyXEhjwlHsjg6IRdWWi5BOQPFFeqXPR/OB7b3pAj2usAtK
         Yx3R9mYTACCnSmNXDIaSb/IMRfWc642AEcKTVWVGvu303ARIB21oapkH2ZcHBW8eE6cj
         86Vw==
X-Forwarded-Encrypted: i=1; AL+hErEh3nIoUvtdcan7fFgrt2j2LVTe4arvnYdke1VCmb+FbOY2HO5hFylrmEsTpK8V+L8Kx6Dnmmc2T4Uw@lists.linux.dev
X-Gm-Message-State: AB4q+uGJY8KTHy0TVLsyP+Lh3qPM/thVOfZzCX2nvlfJNQJi1rEYtCez
	y5uE8tPCkpfx+KHRUOSI3Pixb3uHp9mNRjVDxRqiSVrMGrroW2L3G3KLdAy53Lz1ESk=
X-Gm-Gg: AZFdTZcRjQ3pjeybF1sN2+Hi5CQeEu8xutn7iH9xY09rPNSm7AorMy7ZeinyHCOjSb3
	2fzApXOuwmIiHVxEcgFJHnTUp7G6SJ+me5FjQ7thSL/k7ZZT+NYZMFtxLG7Gg8MQ50wDzrTOCs4
	Ta+PO7PV3+q9ZS3Qvx35h+kxgnx3f/lFyt7EHzTRSu/U6KKR9IiLWM98x9KGQ2VhJUHT47hX724
	k5T5vVdUjIZmI7m0H4242lAYMciL018ZNPOdwc7kdnXvLbo/g7ej06hx5voVJWx+4H0WLJ5XTCn
	jTTnASpeKEGSpJr7JmDJ0j2TsmWAY6jtUsPhc0vPjPiugUx0JodQisZ12ElQjnSKOTT1VtxVQW/
	lmBlTSpOIHy1taHtLzYP5nYtZAabNEeJhOjeY7KDCosTECqIb/OxRub82AUXip22sIAWIlSKzsW
	D60MhlzwIkMIz8MrLXbwIB78eU/ZqJ3KCp8XDRhyCx6t8SRcGEOIhS3dYfNh089NGekrpK7DQNi
	mcfWUj0Gicam2W3Qr8r9LVNkuvSJqhqbdPf2nVypb8lH1JWSlil/04xOxf/7bBbwHNegEoiD2Q3
	kGDqHAWnxBFpcf8szfiT/HaIeLJcYh2tmDjq91T40SoOxcgHprUbhLIvwJPAu27Nc9yDAMYI5xw
	h0cCzhA1xcoRBKobpuC1VC3U2FDCzce5qGTboII4=
X-Received: by 2002:a05:6402:4287:b0:6cc:db97:4d9b with SMTP id 4fb4d7f45d1cf-6d30055976fmr7737686a12.43.1798273170972;
        Sat, 26 Dec 2026 00:19:30 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:30 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:10 +0000
Subject: [PATCH 12/15] scsi: ufs: dwc-google: enable Auto-Hibern8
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
Message-Id: <20261226-blazer-ufs-v1-12-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
In-Reply-To: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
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
 drivers/ufs/host/ufs-dwc-google.c | 77 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 75 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/host/ufs-dwc-google.c b/drivers/ufs/host/ufs-dwc-google.c
index d48fc9f0ea72..e6d184c32574 100644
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
@@ -19,6 +21,7 @@
 #include <linux/gpio/consumer.h>
 #include <linux/io.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/notifier.h>
 #include <linux/platform_device.h>
 #include <linux/pm.h>
@@ -58,6 +61,7 @@ struct ufs_dwc_google_host {
 	void __iomem *top_mmio;
 	struct gpio_desc *reset;
 	struct notifier_block genpd_nb;
+	bool ah8_paused;		/* protected by hba->ahit_mutex */
 };
 
 static int ufs_dwc_google_genpd_notify(struct notifier_block *nb,
@@ -187,8 +191,9 @@ static int ufs_dwc_google_init(struct ufs_hba *hba)
 	}
 
 	ufshcd_set_variant(hba, host);
-	hba->quirks |= UFSHCD_QUIRK_BROKEN_AUTO_HIBERN8 |
-		       UFSHCD_QUIRK_SET_IID_TO_ONE;
+	hba->quirks |= UFSHCD_QUIRK_SET_IID_TO_ONE |
+		       UFSHCD_QUIRK_AH8_BREAKS_DME |
+		       UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT;
 
 	return 0;
 }
@@ -216,6 +221,42 @@ static int ufs_dwc_google_set_dma_mask(struct ufs_hba *hba)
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
+	if (!--hba->ahit_disable_depth && restore_hw)
+		ufshcd_writel(hba, READ_ONCE(hba->ahit),
+			      REG_AUTO_HIBERNATE_IDLE_TIMER);
+}
+
 static int ufs_dwc_google_link_startup_pre(struct ufs_hba *hba)
 {
 	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
@@ -233,6 +274,13 @@ static int ufs_dwc_google_link_startup_post(struct ufs_hba *hba)
 	u32 tactivate, val;
 	int ret;
 
+	/*
+	 * A failed Hibern8 entry or exit is recovered by restarting the link,
+	 * without a Hibern8 exit notification. The core reprograms the
+	 * Auto-Hibern8 idle timer after link startup.
+	 */
+	ufs_dwc_google_ah8_unpause(hba, false);
+
 	usleep_range(500, 600);
 
 	ret = ufshcd_dme_get(hba, UIC_ARG_MIB(PA_TACTIVATE), &tactivate);
@@ -323,6 +371,29 @@ ufs_dwc_google_pwr_change_notify(struct ufs_hba *hba,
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
@@ -362,6 +433,8 @@ static const struct ufs_hba_variant_ops ufs_dwc_google_hba_vops = {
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

