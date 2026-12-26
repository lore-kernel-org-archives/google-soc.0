Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273174;
	b=JTmv/NgVhtyaCfpniYU7LOtI2J05jmxR5bhVrHsBWKeYDCsl5XupO3xESZnFYDNfIMkL
	 8cc+tjF9PaWpaKerwwETiQEAyypZARyUczxF+6a1q+WHMlo4sxQUo9drosUWgLQja3L9Y
	 JQEfXe2Poh2/JVfLb9/sL2c4bCcoUcRhzHX/i6PswwSjTaqARhPtauelW6F1woeiXE118
	 /7Dwz3TQK08jko9S+s4pSeb8s2HtTHLqpbwUWZwt6zQwKsim7Go2nIqbuU1gJLzJcv0Kj
	 TQ1ZwbZdeRjpLRW3iiHc6qHnv5Ep1QVPF1LhBY1AYCamdSKaUTGgovJrilt5S1n/Jmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Kc5NxtbGHim1VmpufxE46mK5bFDFqHMAaKYdOexwEV8=;
	b=d1BQ+Ey/swtcQ7pt8VqniVJ/ADAwruChC57EvD5PppoJVIDPGEDLLkI1sEV7F4rhmjPE
	 qf/VEIB6IO22E6u3MPR/xISxtsREvkG8mmqGp/VCcJbW5JCwnpi+iPy4/T5mIP7rOt1un
	 7VPhCmeLll8CkL1a4FXBGVIXev+hzKdzA5wg5jy2FkdidzxXO/b5M9LXzHI18cNgX2/Uk
	 JYrqg/nsfHjGKrieSAP+mGWaGIyh7WYjOCXKW1bZ05vMJRn08E+GtwM8C/Ag3pWjiZNz7
	 5NH7nHgvjEKhPlw5UpOBJXT2EhnkqsSIrjC9p0YMzU2kEHNn1SVUNvYuFt6pR30Vmbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="i/uINa6O";
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B504E606A324
	for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 08:19:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B504E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=i/uINa6O
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so4981506a12.0
        for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 00:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273172; x=1798877972; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kc5NxtbGHim1VmpufxE46mK5bFDFqHMAaKYdOexwEV8=;
        b=i/uINa6OQjSk3sFgsxmoMa03JMZ9rP8l9k/9h7KNQ7Q8q2h5F55rTuvmGb3eAVnNkb
         rsvwLc0KYl+fGVjAlSgA0qBGUfxXNI1AzZpQsU32P5RB9rnKJ/GgQub6okS0xeBC48NW
         RM+W3ln3iFlaYDee75sRtj5gse1r+cISo8iZUuIcGY15hHv/Cm1EuCY3oQlqcrvXsZwS
         ktMLLVbkQC3PYxGVaBFj6FLDO/J4weFn3oYeD+39AnTRDQafx8wYkgQ3AIxCQsmQbMBE
         7Ln9gPjM/QN96jWWvicc75mnhWM2RMdMWNaU3egBHFolk2W/s5Pi+QrfYVPlD90u/1lk
         +z7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273172; x=1798877972;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kc5NxtbGHim1VmpufxE46mK5bFDFqHMAaKYdOexwEV8=;
        b=c8Cei6JggpNR4DX3Vn0xP43Ks/4dtz+BjiEzX1XfSZe8g1imwvxRrTxP6W59Zi17ds
         d4w6aDuDJ1fQCJ4nz2p00sXCJ7CC7KEUD2zQljIeE4wUKHxkdPGqyEOfwXVGVzxjXe8u
         luBRGVpqoQNl/oAyupvIQB9K+ypcnOGJy+vxoMSQTbYLYkqW+yS5zEqAR7L4WG76XkBp
         h+zVlE+WXPmK7dxhIxqRxdJn3900cAKJ2GWZ+ngTg1maakiXjylbNgmVJ9CHi+nLvaYo
         4ZyQaK05QErqV0gl2H5vzJfU54sG44k9FIoRWFqoz5GZUw6YzfZba0IkQzJVjp7mudQq
         TX5w==
X-Forwarded-Encrypted: i=1; AL+hErEkepfy4022FFTZLjnKdUpR/MpRXL+I2vgAnoHmw9a5jgpCWm8tcg9SZVsJfUL3vccq4X2DUcHQOkeL@lists.linux.dev
X-Gm-Message-State: AB4q+uFQRny5u6uhaAoQLF/NeXF/Q7jVyRP4RJrYRCKeYGO8SBp6I1RW
	2r3bTblUWdEiEn4KMN1dnkxU4mobsroKASLi3AFoBtg62zDgF3QltAKchjIRHtBnzfk=
X-Gm-Gg: AZFdTZec8pLDwk7G1r7QlYdVv8vWnHsGjSCOxeomncM+xqqLnse6ZGq1xgyDB7Pg0Tl
	asWCcisAAR+Otv/Onv63KaKMtJaK1KVV3zha8tO/EYXdJAPIoZDWTyx7ZYNkFIKNkmEsJ3Zbv86
	fH1/9c1A0QjwVj10IwZr0eVkpfhP2y4cCraJ+n2yVy7K4zaM4/uUda9e4iIBctSED969u+M0A+3
	nf1Ol3y9aE32xKJ0wmTKkKOMwJ9f603lN0QD1bhlF+rezpQGqUjYN19LLWQDNW4N4uV0IWd21+j
	WSqdEv5YfNCyr+Di/FVIJdTkO4N8Pv4KffQUL3J1BC5SyHuOcZWUw72tZM+BLH0236HmIkhLhju
	bouS+wQFeLtp9ArWH4fyJmKWwMSF72Bxqh1POpzV7zt+OEAtmIA6Zu9t1kbh2cpkSarRi12uzhT
	5/Fl6aNkBnjnElIESvt9M75bxZdgSw6XwceRqfKT/XuuZE2MKfU5Rj+s/0dkRKeOGS2x3T6i+0L
	2fVPCMPZITWkQ92tW4TS7KSmDOLwpiyMMR7KKcMyJCt69zcITPXiUICAUCH2B1IOuStCQGymzXO
	1eH5CMLUxwgWaymH+PRa7wgbieSWXWI4Nkiv50SeWkPP8d0zf525tHtKZ/jr86J0cqE6H7Rioef
	6YKGZG/vnmBHKPaPJs8RPw4UF67zPPWBilZWX8gEohbul5neNe4dMfguvCAdN
X-Received: by 2002:a05:6402:cd92:b0:6c2:89ac:db0f with SMTP id 4fb4d7f45d1cf-6d2fed37c9fmr5441253a12.6.1798273172141;
        Sat, 26 Dec 2026 00:19:32 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:31 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:11 +0000
Subject: [PATCH 13/15] scsi: ufs: dwc-google: enable runtime PM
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
Message-Id: <20261226-blazer-ufs-v1-13-b40144510d55@linaro.org>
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

Enable runtime PM, system PM, and power-down handling for the Tensor G5
UFS glue driver. Set UFSHCD_CAP_RPM_AUTOSUSPEND so the core enables
runtime autosuspend on SCSI logical units with its default UFS_PM_LVL_3
(device sleep with the link in Hibern8) and 2000 ms delay.

At UFS_PM_LVL_3 the core drops only vcc and leaves vccq enabled,
keeping coupled supply configurations powered. At UFS_PM_LVL_5 and on
shutdown the link enters UIC_LINK_OFF_STATE and both supplies are cut.
On shutdown, the child ufs_device_wlun driver's ufshcd_wl_shutdown()
invokes ufshcd_suspend() directly before the parent platform device's
.shutdown callback runs, bypassing dev_pm_ops.

Gate the auxiliary clock (aux) in runtime and system PM whenever the
link is not active, and in the platform .shutdown callback when
ufshcd_is_link_off(hba) and !hba->is_irq_enabled so a degraded shutdown
never gates aux while the shared main IRQ stays enabled.

Register a devm cleanup action in ufs_dwc_google_init() (which runs
before ufshcd_init() requests hba->irq) so devres LIFO disables aux
only after hba->irq is freed on probe failure or remove. Keep ref
enabled because software gating triggers CPM clock timeouts on Tensor
G5 and hardware reference clock auto-gating is not yet implemented.

Implement vops->suspend to assert RST_n on POST_CHANGE whenever the
link is off. Resuming from link-off deasserts it through
ufshcd_reset_and_restore() and ufshcd_device_reset().

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/host/ufs-dwc-google.c | 166 +++++++++++++++++++++++++++++++++++---
 1 file changed, 153 insertions(+), 13 deletions(-)

diff --git a/drivers/ufs/host/ufs-dwc-google.c b/drivers/ufs/host/ufs-dwc-google.c
index e6d184c32574..f43fb779b6c0 100644
--- a/drivers/ufs/host/ufs-dwc-google.c
+++ b/drivers/ufs/host/ufs-dwc-google.c
@@ -26,6 +26,7 @@
 #include <linux/platform_device.h>
 #include <linux/pm.h>
 #include <linux/pm_domain.h>
+#include <linux/pm_runtime.h>
 #include <linux/regulator/consumer.h>
 #include <linux/reset.h>
 #include <linux/types.h>
@@ -60,7 +61,9 @@
 struct ufs_dwc_google_host {
 	void __iomem *top_mmio;
 	struct gpio_desc *reset;
+	struct clk *aux;
 	struct notifier_block genpd_nb;
+	bool aux_enabled;
 	bool ah8_paused;		/* protected by hba->ahit_mutex */
 };
 
@@ -94,6 +97,36 @@ static int ufs_dwc_google_enable_clk(struct device *dev, struct clk *clk)
 	return devm_add_action_or_reset(dev, ufs_dwc_google_disable_clk, clk);
 }
 
+static int ufs_dwc_google_enable_aux(struct ufs_dwc_google_host *host)
+{
+	int ret;
+
+	if (host->aux_enabled)
+		return 0;
+
+	ret = clk_prepare_enable(host->aux);
+	if (ret)
+		return ret;
+
+	host->aux_enabled = true;
+
+	return 0;
+}
+
+static void ufs_dwc_google_disable_aux(struct ufs_dwc_google_host *host)
+{
+	if (!host->aux_enabled)
+		return;
+
+	clk_disable_unprepare(host->aux);
+	host->aux_enabled = false;
+}
+
+static void ufs_dwc_google_disable_aux_action(void *host)
+{
+	ufs_dwc_google_disable_aux(host);
+}
+
 static int ufs_dwc_google_init_mphy(struct device *dev)
 {
 	static const char * const supplies[] = { "vdd-mphy", "vddh-mphy" };
@@ -126,7 +159,7 @@ static int ufs_dwc_google_init(struct ufs_hba *hba)
 	struct platform_device *pdev = to_platform_device(hba->dev);
 	struct ufs_dwc_google_host *host;
 	struct device *dev = hba->dev;
-	struct clk *ref, *aux;
+	struct clk *ref;
 	int ret;
 
 	host = devm_kzalloc_obj(dev, *host);
@@ -147,9 +180,9 @@ static int ufs_dwc_google_init(struct ufs_hba *hba)
 		return dev_err_probe(dev, PTR_ERR(ref),
 				     "failed to get ref clock\n");
 
-	aux = devm_clk_get(dev, "aux");
-	if (IS_ERR(aux))
-		return dev_err_probe(dev, PTR_ERR(aux),
+	host->aux = devm_clk_get(dev, "aux");
+	if (IS_ERR(host->aux))
+		return dev_err_probe(dev, PTR_ERR(host->aux),
 				     "failed to get aux clock\n");
 
 	ret = ufs_dwc_google_init_mphy(dev);
@@ -168,10 +201,6 @@ static int ufs_dwc_google_init(struct ufs_hba *hba)
 	/* Let the reference clock stabilize before deasserting reset. */
 	usleep_range(300, 310);
 
-	ret = ufs_dwc_google_enable_clk(dev, aux);
-	if (ret)
-		return dev_err_probe(dev, ret, "failed to enable aux clock\n");
-
 	/*
 	 * Keep the UFS power domain on across runtime and system sleep so
 	 * bootloader M-PHY initialization is retained (M-PHY init is not
@@ -190,7 +219,17 @@ static int ufs_dwc_google_init(struct ufs_hba *hba)
 				     "failed to register genpd notifier\n");
 	}
 
+	ret = ufs_dwc_google_enable_aux(host);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to enable aux clock\n");
+
+	ret = devm_add_action_or_reset(dev, ufs_dwc_google_disable_aux_action,
+				       host);
+	if (ret)
+		return ret;
+
 	ufshcd_set_variant(hba, host);
+	hba->caps |= UFSHCD_CAP_RPM_AUTOSUSPEND;
 	hba->quirks |= UFSHCD_QUIRK_SET_IID_TO_ONE |
 		       UFSHCD_QUIRK_AH8_BREAKS_DME |
 		       UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT;
@@ -381,8 +420,29 @@ static void ufs_dwc_google_hibern8_notify(struct ufs_hba *hba,
 		ufs_dwc_google_ah8_unpause(hba, true);
 }
 
+static int ufs_dwc_google_suspend(struct ufs_hba *hba, enum ufs_pm_op pm_op,
+				  enum ufs_notify_change_status status)
+{
+	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+
+	if (status != POST_CHANGE)
+		return 0;
+
+	if (ufshcd_is_link_off(hba))
+		gpiod_set_value_cansleep(host->reset, 1);
+
+	return 0;
+}
+
 static int ufs_dwc_google_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 {
+	struct ufs_dwc_google_host *host = ufshcd_get_variant(hba);
+	int ret;
+
+	ret = ufs_dwc_google_enable_aux(host);
+	if (ret)
+		return ret;
+
 	/*
 	 * If an earlier resume rollback failed to re-enter Hibern8 after
 	 * PRE_CHANGE paused Auto-Hibern8, the link is already active and no
@@ -434,6 +494,7 @@ static const struct ufs_hba_variant_ops ufs_dwc_google_hba_vops = {
 	.negotiate_pwr_mode	= ufs_dwc_google_negotiate_pwr_mode,
 	.pwr_change_notify	= ufs_dwc_google_pwr_change_notify,
 	.hibern8_notify		= ufs_dwc_google_hibern8_notify,
+	.suspend		= ufs_dwc_google_suspend,
 	.resume			= ufs_dwc_google_resume,
 	.device_reset		= ufs_dwc_google_device_reset,
 	.mcq_config_resource	= ufs_dwc_google_mcq_config_resource,
@@ -445,9 +506,87 @@ static int ufs_dwc_google_probe(struct platform_device *pdev)
 	return ufshcd_pltfrm_init(pdev, &ufs_dwc_google_hba_vops);
 }
 
+static void ufs_dwc_google_shutdown(struct platform_device *pdev)
+{
+	struct ufs_hba *hba = platform_get_drvdata(pdev);
+	struct ufs_dwc_google_host *host;
+
+	host = ufshcd_get_variant(hba);
+
+	if (ufshcd_is_link_off(hba) && !hba->is_irq_enabled)
+		ufs_dwc_google_disable_aux(host);
+}
+
+static int ufs_dwc_google_pm_suspend(struct device *dev,
+				     int (*suspend_fn)(struct device *dev))
+{
+	struct ufs_hba *hba = dev_get_drvdata(dev);
+	struct ufs_dwc_google_host *host;
+	int ret;
+
+	host = ufshcd_get_variant(hba);
+
+	ret = suspend_fn(dev);
+	if (ret)
+		return ret;
+
+	if (!ufshcd_is_link_active(hba))
+		ufs_dwc_google_disable_aux(host);
+
+	return 0;
+}
+
+static int ufs_dwc_google_pm_resume(struct device *dev,
+				    int (*resume_fn)(struct device *dev))
+{
+	struct ufs_hba *hba = dev_get_drvdata(dev);
+	struct ufs_dwc_google_host *host;
+	int ret;
+
+	host = ufshcd_get_variant(hba);
+
+	ret = ufs_dwc_google_enable_aux(host);
+	if (ret)
+		return ret;
+
+	ret = resume_fn(dev);
+	if (ret && !ufshcd_is_link_active(hba))
+		ufs_dwc_google_disable_aux(host);
+
+	return ret;
+}
+
+static int ufs_dwc_google_system_suspend(struct device *dev)
+{
+	if (pm_runtime_suspended(dev))
+		return ufshcd_system_suspend(dev);
+
+	return ufs_dwc_google_pm_suspend(dev, ufshcd_system_suspend);
+}
+
+static int ufs_dwc_google_system_resume(struct device *dev)
+{
+	if (pm_runtime_suspended(dev))
+		return ufshcd_system_resume(dev);
+
+	return ufs_dwc_google_pm_resume(dev, ufshcd_system_resume);
+}
+
+static int ufs_dwc_google_runtime_suspend(struct device *dev)
+{
+	return ufs_dwc_google_pm_suspend(dev, ufshcd_runtime_suspend);
+}
+
+static int ufs_dwc_google_runtime_resume(struct device *dev)
+{
+	return ufs_dwc_google_pm_resume(dev, ufshcd_runtime_resume);
+}
+
 static const struct dev_pm_ops ufs_dwc_google_pm_ops = {
-	SYSTEM_SLEEP_PM_OPS(ufshcd_system_suspend, ufshcd_system_resume)
-	RUNTIME_PM_OPS(ufshcd_runtime_suspend, ufshcd_runtime_resume, NULL)
+	SYSTEM_SLEEP_PM_OPS(ufs_dwc_google_system_suspend,
+			    ufs_dwc_google_system_resume)
+	RUNTIME_PM_OPS(ufs_dwc_google_runtime_suspend,
+		       ufs_dwc_google_runtime_resume, NULL)
 	.prepare	= pm_sleep_ptr(ufshcd_suspend_prepare),
 	.complete	= pm_sleep_ptr(ufshcd_resume_complete),
 };
@@ -459,9 +598,10 @@ static const struct of_device_id ufs_dwc_google_of_match[] = {
 MODULE_DEVICE_TABLE(of, ufs_dwc_google_of_match);
 
 static struct platform_driver ufs_dwc_google_driver = {
-	.probe	= ufs_dwc_google_probe,
-	.remove	= ufshcd_pltfrm_remove,
-	.driver	= {
+	.probe		= ufs_dwc_google_probe,
+	.remove		= ufshcd_pltfrm_remove,
+	.shutdown	= ufs_dwc_google_shutdown,
+	.driver		= {
 		.name		= "ufs-dwc-google",
 		.pm		= pm_ptr(&ufs_dwc_google_pm_ops),
 		.of_match_table	= ufs_dwc_google_of_match,

-- 
2.98.0.rc2.307.g244b56dba8-goog

