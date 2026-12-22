Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970132;
	b=JTw7q4m1voiL36FJJ4JYCQvomwFKn/S7lToE7eoV4Z1KUoaPuglv2SH/c6adWKJxTp0Z
	 Cf/WhOchTlnxsIMg8NinTtKtT34KF7Krngs4rXo5CC+H+OxfFPlnARRi6Fo0H7h8T4vhO
	 sucVgkU6IDQne28mr+32WXjfc/5XgRpJ3awD7vt9RpwKbrzj9Sqqyuuzqa/8BOWWJIFdD
	 dhWOTjoATuWpalOfOsoYkk5U8Ge2nNYX0WgjQEszcim+LcWk6TY8S1o65Cbt4q1it6RvB
	 FkGkqlueemqjAJvNEggI0WLgtdTqduSApo5xuLBb8isIDdrsPzr26fE01afS/CGwEGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=bWR6P/tP0w4+d9tr+jZY6nV3cX3jdXwSTXKHAzYV4ic=;
	b=XwheSrMHQ965D3AUxE+AdazsvmY7U3gE0pguxzfqcV7OQ8XKSmBa987PKElfKs54CC/r
	 SVhnvf2nD2YqI2C0zBJiUdf05kAqEHbqsUWtuqYHTu+llC0sb9Rgu3+BTGIgDm69aaJ+4
	 kO3WFmC3rV1Rlhn/zdDFI3TchkowgXZ5YL5euUkM12+6yBLdh3oClN7QFyAJCxuH46wv5
	 6if7E89Zg3UiUPZnPtivybT1fm5Z3dt4PW0quAThZoF5c+PQ/vbDLv3aVgL8qwXfHPa2o
	 qaoG5kqAFBfgNjUxQN9wn5tDn54pf1HLiE0K9A6KrxM24539DmwmOWd6u7Ncqebt25g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KWxfEjlQ;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44102606A339
	for <google-soc@lists.linux.dev>; Tue, 22 Dec 2026 20:08:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44102606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KWxfEjlQ
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c56bf0629c1so250867166b.1
        for <google-soc@lists.linux.dev>; Tue, 22 Dec 2026 12:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797970130; x=1798574930; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bWR6P/tP0w4+d9tr+jZY6nV3cX3jdXwSTXKHAzYV4ic=;
        b=KWxfEjlQiKXzVngKwXwZrXlpMxfDu4n/Xh4GIAeHH86QjuatUJIKdt43ZDgcNtrJfm
         DlZfGMXzFdUwgcU1MilioD8diqEWjA8FifVX2t2Af0uKmJejC5bDV1ifBSA0xYQEAOsd
         RmoGw1zxMMKdHwR16BlZqlYKU+O5HjGwIpqM9N+pcAezCjHvQLx4T1tk64HogLqGsnvd
         qxRM6m+gh/GhLhRiY89bowfEsXeMqHG1a9wCtLx5Bb9us3+S5Ejz2+CxgNofp4NM396b
         7Hpwoy7OOww6l/BvC7pGlzTrvc6ykNelZNfBhGWlAr1WMcPGoS4roLKYL3E/TmhufFVa
         D2HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970130; x=1798574930;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bWR6P/tP0w4+d9tr+jZY6nV3cX3jdXwSTXKHAzYV4ic=;
        b=IQPyosmUXag/mX3n7bHwQoTm2rjd6udFsW+/QHiG8YmZdSYHmqHQRBEsR/4QjmJPDw
         rb881a3bpmYnVNbOQwHC0giehClePppFT/11roAIau6u9lRS5G1tLmRCCIT/Qzr4Q9qY
         7B3LnPjT3uReah2Aj8jkocpqwdzXmvhH35rsovGckmzB630JhVnKv4qXpsx07FX8+SoW
         tc5rlwhYSHVj7QSbigX7Qscrgkwg3F2brFWNScy5122uJqkAFHUQPKgL+rPmWljIr4i2
         m1PFwsKQTUiOnZYaEpjURqFn4tnVzzRLgnW6yVvrhluNM+p/i2+HB1Xqk/3OoFPkY2yC
         gxxg==
X-Forwarded-Encrypted: i=1; AL+hErHlF4TkPYiyxGxk6ymmGZ2L3KdcLD0xxCUc6EYclokF34ykyW0mCffqWERIC//1ElXNDyAe+N6AY6xv@lists.linux.dev
X-Gm-Message-State: AB4q+uF331aUgoKa6o1sHP2vTpGTA5AEon6ekk0KFOAXw62vbpLEmZYe
	WlKm9DdvluhiS9f/jn1SZUubE/U3D1OGzYQ9+0DncDlAYMEVXsCEyedg5PkrBDalnuc=
X-Gm-Gg: AZFdTZdAj+eLJtUsSKERJjPg1mNqhKK38r7I8+hXH0v1Wxnih1VZKxXNCMa/o5U5q1r
	VdriUjDYgKmveZ1ko4FJkeESl9inrvu3Rz8FJKivjx3wj8UAfkJk3tVzCFtcfRdJEiycrzZVUbP
	1O3q04S/s42GrhcjAghmPOhOho9Ltt7BwP07ta05a0mJmcy3YDcIfmZK0R0ek9TDc+0qnD0fNVn
	KPeGeWrdFMY6pie8d9eQZp1PiAHHGwCyY7ZxmoupdfzvVe90K+fRQHx8+82wmQwl7CGHJXfx3lh
	yqVxw0zbhPrXtiveKBXU/9alal//VqlsySPRT+0A85iMTGW0qrdmqrQ6+IPVLYpVPu3WxW18pc0
	ATQthWwHDMDIAvl4u4whmCyDDhIvG4UuEd7TsgbtQe+jzYzSF9JcVv4nq2YdQv2p+JjXTPh7RM+
	lKJnDifeaDynLAX3+fkhQydr2CVsfi4xJhU4Ju4Stv6zFqtE3xegQmxRnGkVqBKoxk6XZcRglIy
	uOxrDinNju8ZwmPFYshTsuxnE3+AU+fvqlqXvvzzWhTvsqwFddXS3bghWF/P403joYceZ8KlBil
	IxcPQNAReGodvn/m3cdqEVEOdaRjaut6isMsJKiLQHxPc9kpv/NWl2GBtoGWx1gjLwv0FX3zOe7
	Jc9MIKdyFf0fzzu0+U1vzq0q+rqoPNNqZHS7nCKI=
X-Received: by 2002:a17:906:a49d:b0:c59:e7dd:ab08 with SMTP id a640c23a62f3a-c59e7ddabc3mr234052466b.3.1797970130398;
        Tue, 22 Dec 2026 12:08:50 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632b6bsm273808266b.51.2026.12.22.12.08.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:08:49 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 22 Dec 2026 20:08:44 +0000
Subject: [PATCH 2/4] phy: phy-google-usb: fix UAF on probe failure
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
Message-Id: <20261222-lga-usbphy-rpm-v1-2-e94f1ea817d5@linaro.org>
References: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
In-Reply-To: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, RD Babiera <rdbabiera@google.com>, 
 Neill Kapron <nkapron@google.com>, Naveen Kumar <mnkumar@google.com>, 
 Joy Chakraborty <joychakr@google.com>, Roy Luo <royluo@google.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, google-soc@lists.linux.dev, 
 linux-phy@lists.infradead.org, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

A failed google_usb_phy_probe() can leave concurrently probing PHY
consumers holding handles to freed gphy and gphy->insts memory, leading
to a use-after-free.

This is because google_usb_phy_probe() publishes the OF PHY provider
via devm_of_phy_provider_register() before calling
typec_switch_register(), which can fail. Without fw_devlink
serialization (e.g. fw_devlink=off or fw_devlink=permissive), a
consumer can acquire a struct phy handle in that window, and neither
of_phy_provider_unregister() nor phy_destroy() waits for existing
consumers to release their handles during devres rollback.

Register the Type-C orientation switch with a devm release action before
devm_of_phy_provider_register(), allowing google_usb_phy_remove() and
the sw pointer in struct google_usb_phy to be removed.

Fixes: cbce66669c82 ("phy: Add Google Tensor SoC USB PHY driver")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/phy-google-usb.c | 39 ++++++++++++++++++++-------------------
 1 file changed, 20 insertions(+), 19 deletions(-)

diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
index b820b1e34ad9..102382a9bd13 100644
--- a/drivers/phy/phy-google-usb.c
+++ b/drivers/phy/phy-google-usb.c
@@ -165,7 +165,6 @@ struct google_usb_phy {
 	 * concurrent access to phy_state.
 	 */
 	struct mutex phy_mutex;
-	struct typec_switch_dev *sw;
 	enum typec_orientation orientation;
 	enum combo_phy_state phy_state;
 };
@@ -535,11 +534,17 @@ static int google_usb_phy_parse_resets(struct google_usb_phy *gphy)
 	return 0;
 }
 
+static void google_usb_phy_typec_switch_unregister(void *data)
+{
+	typec_switch_unregister(data);
+}
+
 static int google_usb_phy_probe(struct platform_device *pdev)
 {
 	struct typec_switch_desc sw_desc = { };
 	struct phy_provider *phy_provider;
 	struct device *dev = &pdev->dev;
+	struct typec_switch_dev *sw;
 	struct google_usb_phy *gphy;
 	u32 args[1];
 	int ret;
@@ -606,6 +611,20 @@ static int google_usb_phy_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	sw_desc.fwnode = dev_fwnode(dev);
+	sw_desc.drvdata = gphy;
+	sw_desc.name = fwnode_get_name(dev_fwnode(dev));
+	sw_desc.set = google_usb_set_orientation;
+
+	sw = typec_switch_register(dev, &sw_desc);
+	if (IS_ERR(sw))
+		return dev_err_probe(dev, PTR_ERR(sw),
+				     "failed to register typec switch\n");
+
+	ret = devm_add_action_or_reset(dev, google_usb_phy_typec_switch_unregister, sw);
+	if (ret)
+		return ret;
+
 	phy_provider = devm_of_phy_provider_register(dev, google_usb_phy_xlate);
 	if (IS_ERR(phy_provider))
 		return dev_err_probe(dev, PTR_ERR(phy_provider),
@@ -615,26 +634,9 @@ static int google_usb_phy_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	sw_desc.fwnode = dev_fwnode(dev);
-	sw_desc.drvdata = gphy;
-	sw_desc.name = fwnode_get_name(dev_fwnode(dev));
-	sw_desc.set = google_usb_set_orientation;
-
-	gphy->sw = typec_switch_register(dev, &sw_desc);
-	if (IS_ERR(gphy->sw))
-		return dev_err_probe(dev, PTR_ERR(gphy->sw),
-				     "failed to register typec switch\n");
-
 	return 0;
 }
 
-static void google_usb_phy_remove(struct platform_device *pdev)
-{
-	struct google_usb_phy *gphy = dev_get_drvdata(&pdev->dev);
-
-	typec_switch_unregister(gphy->sw);
-}
-
 static const struct of_device_id google_usb_phy_of_match[] = {
 	{
 		.compatible = "google,lga-usb-phy",
@@ -645,7 +647,6 @@ MODULE_DEVICE_TABLE(of, google_usb_phy_of_match);
 
 static struct platform_driver google_usb_phy = {
 	.probe	= google_usb_phy_probe,
-	.remove = google_usb_phy_remove,
 	.driver = {
 		.name		= "google-usb-phy",
 		.of_match_table	= google_usb_phy_of_match,

-- 
2.98.0.rc2.307.g244b56dba8-goog

