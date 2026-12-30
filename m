Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627403;
	b=PFlpM02MaVElYhml9pC2LNTlmxsoWL8jw+bk1FL3rwxSHjt6IACbhmWw4lJ+b+4B19K/
	 QogTueP9GcuJ2mNIlG+LlVmLwG5Q8BGHmmsQ5OYRxpu5sojyiTFmBz89GPJjPn1zpvld/
	 PliRxTLH77azBMQeDB1PtI/6P89LyxDnrx8jmBFylJMdUz7yih//zW71wQEQcw8ouhs5S
	 8A8LvWekHAlBKCaS6E7a5EtlBtkZMVNm1avwDtr4sZU8IGhSi1IEh/dpQS4aRI7/2uu3x
	 BfcneXwbv4p6YhoqmUfl6m+fD+i2TXuZDFkUNyd6rqTbFiHdCpFexpNob7E7yQy7ZMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=hIKCsjdQ+QpAIhbGA47kSvXdjrh/3zgaRQpAvxa4JtM=;
	b=LOrkMvqFXGlKuOigtyawxWkyl5f2/XEceMY8CNFqoWDHY9VDLFYaTkn6c50c4is9VW9i
	 r8ApvEMqvk5JigomM88Z7aohxF/8uqt3DQzkqeW3S9/5jZdIC7CzX+ofpySyjs3Fg67Oo
	 7zrQaRDzuJxFHoJLntTy0N4ya6K8eBVUlRUaKdUv60hXyQKuSJ1rfu+VLJqGHe9lbfIxC
	 kLJmSDKzgqsKNQ0LUXYSJiyuROb5ZgNCM2wez4zh3fve8S+ulLTg3k9x4NfcmflZem91w
	 zq5RVHrAbvv/7mpPYW7F3qQelGtNRK8oeBBdFxdeLd4Bj0YAaHNYlHJYBDvn8fcpTVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bgasMu0f;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F3E606A6A2
	for <google-soc@lists.linux.dev>; Wed, 30 Dec 2026 10:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5F3E606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bgasMu0f
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5a84b9acfaso147279466b.0
        for <google-soc@lists.linux.dev>; Wed, 30 Dec 2026 02:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627401; x=1799232201; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hIKCsjdQ+QpAIhbGA47kSvXdjrh/3zgaRQpAvxa4JtM=;
        b=bgasMu0foiqlhAy1bcEsgO5mUHBnwtLk/TH1PO6wWSRRJK6h/u60uzrnhCSzZ03skC
         4TY1YUIzax/uEsR12CfyIG5UIc+RGrMkkIaxZTOvE2VjIWrH8jjmdCFhMpAp4obqqnAM
         7ajeD4ZWgTXnr8oETUfuOF8wWRW7SexcxaESfwgmq8C+IezFFzm0w0aKgGfdboRFCHwG
         PLULx99OhIT6pnh6Bl/mGy/oXjElfw6wyZC8SIk2tGojZ0X3O5C9KDDvQgVphMswzFDA
         VU9uxBSPvPxr65IyCggcRycNM5Sxzu9Xd85se6/Rwn6cvLXmx6154VgZAcoL2BCAatdz
         +bGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627401; x=1799232201;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hIKCsjdQ+QpAIhbGA47kSvXdjrh/3zgaRQpAvxa4JtM=;
        b=a1vEqv8Czgid32NzjiEiAhPNKwTLvcEf4QtZaJjGdDs3eZ3UgNfmomaHwXlt7McofB
         uNOi4JWcyKJVEVYl54Peuf7vOUaNxBAbwcpcCvJU5Uy0PIGmHhARTV5K9qXG6PjrN3Sp
         +xXaUCuoMrOC4iQbTJ3o7iKMshbwl56wJDuRNhOcnk+dqr6/jea6q2YrYJ8IzBntj63/
         YGNkrNl51Zdoj1JFtcC3rlODsVvNPQLTju/bfm3FHf2ok7+0eXfWlx0g0Hpza751r6yZ
         KnBM+JvkY5tzXn7iDryutMEB0kUBKFHZG8pJ66phSgD0Vwf5ZB8a0B5GN8X/3dStV1xW
         KlwA==
X-Forwarded-Encrypted: i=1; AL+hErFAG4xIxAdSFlLplRjnGT0LqvQxlxUDhe+pAHhpZXtGBav1woogPQ7Jx1reo9QxL7VeVXZyFavKpKO4@lists.linux.dev
X-Gm-Message-State: AB4q+uEA/5aFoygzX78CwwVq2N8hDcc1UM5lKzNIo0zv1BX8iZJWxFxS
	tQbHCrj+u0dcBELt4WvaAd9fRQH0kWpW9YyBV09LtPcVL3zYHuiTedmI0rwrDXHsoIY=
X-Gm-Gg: AZFdTZeKoLfNwF/mV/S5NIU6elsXSRjcRSHvr+L4CefF/RIdAtSm1i+udX+XzbGPmf4
	EDboeMvuTmi6kqAnmkbeH37CuIIzKP/Kr3hfohjBuPIU7bSEoUSeLceXRfnE4jyfb6KkGEnCUyf
	PLKzpv8C3xR7o9BdAJ5892Ektj0bG0IXmxRl6laoqFGXXAjfXqiiwiI72PwuVrnArqKkLLAxTX/
	2iIWIq1b/9/r1CUWnAz+a1yg7Pjx+lou0ia9vE3p2R7zkgLWpkTSxdfLKNMbuTbM8mnoEXvYz6A
	/f2K0bybzpDu1yXtF3uCQMx8PtKU/uUUZoC5OU/gWK7nuEH5B6cFOHrZ7280ZRQ2vBYXnoFeVWb
	wwr2MwwIogcADwbH3yOSyenb7pkrgusUKxhq/Sa8zoJS2m9yA6OGVpW4V8pm0MEd/gDsbAltcU7
	Zr3TYYg+Wc1N8gUgw1Knp4Slztdiu3/bw83aLTKnXl/Tpeg1gK0I2gn1Q8C//RRefRLK9FcyPIU
	0O9vSVSoHH4P7csby2xFZjtuxPyWhqhxKi+MIv8OU/GDZx9IvOIeWLWuxAz/0kTdF6YcXlJlIQu
	VeTtksQc7rHKsRAmsMYOf0YfHSBhjYfovY6itlPW3y/p+DEF5r7WOfQeNcLvoxf5FLAhpyyBdR2
	TXxx68RLl5cpkpokcH5lxlnM4j7JqUh0HkQsG9yY=
X-Received: by 2002:a17:907:9488:b0:c54:cfb7:892d with SMTP id a640c23a62f3a-c59ea82c13fmr1488623566b.32.1798627401246;
        Wed, 30 Dec 2026 02:43:21 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:20 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:18 +0000
Subject: [PATCH v2 13/15] scsi: ufs: dwc-google: enable runtime PM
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
Message-Id: <20261230-blazer-ufs-v2-13-e7a333deffb9@linaro.org>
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
never gates aux while the shared main IRQ stays enabled. If runtime or
system resume fails, leave aux enabled until error recovery or remove
so error recovery cannot enable the shared hba->irq while aux is gated
(aux_enabled keeps later calls idempotent).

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
 drivers/ufs/host/ufs-dwc-google.c | 167 +++++++++++++++++++++++++++++++++++---
 1 file changed, 154 insertions(+), 13 deletions(-)

diff --git a/drivers/ufs/host/ufs-dwc-google.c b/drivers/ufs/host/ufs-dwc-google.c
index 04c4cd624236..0bca8346eb40 100644
--- a/drivers/ufs/host/ufs-dwc-google.c
+++ b/drivers/ufs/host/ufs-dwc-google.c
@@ -27,6 +27,7 @@
 #include <linux/platform_device.h>
 #include <linux/pm.h>
 #include <linux/pm_domain.h>
+#include <linux/pm_runtime.h>
 #include <linux/regulator/consumer.h>
 #include <linux/reset.h>
 #include <linux/types.h>
@@ -61,7 +62,9 @@
 struct ufs_dwc_google_host {
 	void __iomem *top_mmio;
 	struct gpio_desc *reset;
+	struct clk *aux;
 	struct notifier_block genpd_nb;
+	bool aux_enabled;
 	bool ah8_paused;		/* protected by hba->ahit_mutex */
 };
 
@@ -95,6 +98,36 @@ static int ufs_dwc_google_enable_clk(struct device *dev, struct clk *clk)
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
@@ -127,7 +160,7 @@ static int ufs_dwc_google_init(struct ufs_hba *hba)
 	struct platform_device *pdev = to_platform_device(hba->dev);
 	struct ufs_dwc_google_host *host;
 	struct device *dev = hba->dev;
-	struct clk *ref, *aux;
+	struct clk *ref;
 	int ret;
 
 	host = devm_kzalloc_obj(dev, *host);
@@ -148,9 +181,9 @@ static int ufs_dwc_google_init(struct ufs_hba *hba)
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
@@ -169,10 +202,6 @@ static int ufs_dwc_google_init(struct ufs_hba *hba)
 	/* Let the reference clock stabilize before deasserting reset. */
 	usleep_range(300, 310);
 
-	ret = ufs_dwc_google_enable_clk(dev, aux);
-	if (ret)
-		return dev_err_probe(dev, ret, "failed to enable aux clock\n");
-
 	/*
 	 * Keep the UFS power domain on across runtime and system sleep so
 	 * bootloader M-PHY initialization is retained (M-PHY init is not
@@ -191,7 +220,17 @@ static int ufs_dwc_google_init(struct ufs_hba *hba)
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
@@ -397,8 +436,29 @@ static void ufs_dwc_google_hibern8_notify(struct ufs_hba *hba,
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
@@ -450,6 +510,7 @@ static const struct ufs_hba_variant_ops ufs_dwc_google_hba_vops = {
 	.negotiate_pwr_mode	= ufs_dwc_google_negotiate_pwr_mode,
 	.pwr_change_notify	= ufs_dwc_google_pwr_change_notify,
 	.hibern8_notify		= ufs_dwc_google_hibern8_notify,
+	.suspend		= ufs_dwc_google_suspend,
 	.resume			= ufs_dwc_google_resume,
 	.device_reset		= ufs_dwc_google_device_reset,
 	.mcq_config_resource	= ufs_dwc_google_mcq_config_resource,
@@ -461,9 +522,88 @@ static int ufs_dwc_google_probe(struct platform_device *pdev)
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
+	/*
+	 * Leave aux enabled if resume fails so error recovery cannot enable
+	 * the shared hba->irq while aux is gated. host->aux_enabled keeps
+	 * subsequent enable and disable calls idempotent.
+	 */
+	return resume_fn(dev);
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
@@ -475,9 +615,10 @@ static const struct of_device_id ufs_dwc_google_of_match[] = {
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

