Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970133;
	b=ETFlhwvQKXdVyg05Ok+cMkGQinxsOrvOGb/I/DkPhAUckDEOhMlhAHj2XBsbD7lqndI5
	 2pQiiCEvdUgJ+dUWgxinXMfZoJJUEJZ+uoUWzkoX2eDmCDHrFwgf8MY/zUem55KYG8ePI
	 3tj+84Ai7/sIMkS+KKup/QfCleb+XN9cdVgRi2XDw4y5IH68qKyyrqTmmy19/DhKkkP+J
	 RdQ9+Z3EFJBngsKg92YR4Cg+nQ7Y3E1olH0Lr1t1PjJx7w6a624BUp5hkpH7PwDMfE1hX
	 vlbzwrCk2A8jurvWoYgLdMaSYSxWEUioRcYyFHADJynNHpaf4KEL1576JV51xGjtq/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/2oDd0BkXhePqSNaRr9XgiP/Ndw7e+UldDjkcl+ZkEI=;
	b=uTMDVJy8GFiEIBl+77be1+GZ17/0wiBt5UN10Cx1yLWZcV6sH0nBDWi97F42FeZWcuRA
	 vC9I5JXKHdMHd3W+qFoilDVhC0zdwtrThb7uT5f351E+YyVvraMsH12PPr3W1uGv7ybmT
	 qHzGrtFdblzQkiifvxxGwRcSApgdvw9ep7fvn3+qGldMZPiJHpbZmZ/6aAl+n7bwD7PLs
	 WWpPZA4kIo6LY2HlsZjQPrS1uSHXpKHwtES5SmClJ7ja7urEw1AL4AnJF499wYHKZWqgQ
	 XzeM/qB3j1wmuHtOgqqWOsvgWx3RrgQ5aiFZnCHChG4OuQ4LwW5ALMN4E7gIiHRQNtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Kn7qXkt0;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2233B606A337
	for <google-soc@lists.linux.dev>; Tue, 22 Dec 2026 20:08:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2233B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Kn7qXkt0
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c59fa9b695aso22932066b.0
        for <google-soc@lists.linux.dev>; Tue, 22 Dec 2026 12:08:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797970131; x=1798574931; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/2oDd0BkXhePqSNaRr9XgiP/Ndw7e+UldDjkcl+ZkEI=;
        b=Kn7qXkt0G3Ra4f0UleKZ5vgSC660swhVVSlHtFZSrfcYsYV7iDCLKA4GCs+sRXfufz
         8G3knedp1XgAY5EHROSADVfRe4z07EtF/fuadMoGboAnaujxVjPW+iym8jtYrnYwyyLX
         OQ86/ixVZ6vu7qPduc/UAhlJcgmH5VkbUB6+gdbI5/9TjO3DFsOa6RSxKIetOHtoIya6
         sz3LpYwZlKwhrG8XBlPqUZEaAGBYoiuHG3brLz9JdOdK7YOCjECfURjPsHMiKENogDpq
         UVI7APVGORCcZyRzbxPtXOCvcqoeaxXVRqzbTv3yQiiX90wfZOGnHz6ITL1XozrQb153
         sFIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970131; x=1798574931;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/2oDd0BkXhePqSNaRr9XgiP/Ndw7e+UldDjkcl+ZkEI=;
        b=VQgnk1sjmZ1n2KLfjXPJGNJV68564OSU+DQuQlYqg8yJ/7dkG5TZWZ0fuRJvj539t9
         uIAeEP3bY6nCzQiY8L5wVr98DP8nONwPDRlJ69I4DjOFJkin404YBLIwhf8RNQ1cvY1u
         Bn//4yWS8PK3BkERyqF0ZLKYA+ddUxBAOZbh4nHbK9H4PUL97N3rqKRHdLT2km86WMs4
         c3jqaH8P9T7nZ6KRiYcLYyRUstp8g7S128YpTu0lvatQdTOSYY9S8totraSnJ8R0q9LZ
         azJsGwxtkp6DytmyQaKmYKsWkO0LHvGgAQEu02D/CsdXkRTKEoPiyyHuQxVIOiLlNUPg
         Crqw==
X-Forwarded-Encrypted: i=1; AL+hErF2QVt6QPXuEUI33lYm4O8zeur89m5OiEO4KVR4Mz5SXzQaW9BHdEHCCS0yAxQUjgd4sttrs4vjmUeL@lists.linux.dev
X-Gm-Message-State: AB4q+uHMkXoGeetwnwwy8yol7M+KNIhtQ7V3bKIvnctTXAaA+6Pl0VbV
	YHuBDEnUNdeq+sknGJfNLq1uDSAX8W2uTnAvL4M39speg9HDzbKeb20h8NRB7YjPZII=
X-Gm-Gg: AZFdTZfXELUO3x7qrVRncndeVQMWUjTuU77z8o9M0zlsELaE1zG/tZ7A/e8C4e9pV+h
	Zo98FDeIHBAdb6kTwLlpCgBdrOGYduoQq3nMcwV429vd43VZgsrs6kGCQgNNMgXsbsJpUmlQI1w
	c41e0pV8KvL1HLQPnxjCILd+0aRFRRESteU3z7mCojIwkcRGjTPFqv9d2Fh54FNsco4ioAUK7OP
	rXXVqb4AwVHEGnEN0pp2E+x3LGkIF39/p8Q0JUnS8fh+vt9Pf29/SceqV0Zz9V+GTJcVV8taUvM
	xTiGwU6avd55dLbOrjUFEEKk6ntL7IYZCXXqJDeVi3A5qjytHyoLYJIdmRWIYK2sKdzH5JV//+X
	TsMl8w8LbcpBPfjwV8hFw3V76szvCqvQGK6egwt0mt1+HsKTdsyWHmiXbIujFmb7l4y9zIOD5zD
	CMWDbN9hd4LS6Kl4Pj3tVnK6S08cTYUyReNILNl0c+ljNhqVL9y4/xunYDPDCh0CfAFykJ4TrLU
	lT4+ZwIJBgz3kN9Y+v+rFWEPNJEPiF0yCb2ntZD1bG6x2pGTZC5u9ZpXuODXMT4K4xo/ifgwBcw
	Eltx3nZmm4PKi0WpCsf2Da+Jd0UQreffPpNyl7sAzke1A4j3eStueabMof/jTDVI9ak02b1Lc+w
	WSMdi2BIyK1tGHgcwli9lr0lluTDsbyjxD8jk2VY=
X-Received: by 2002:a17:906:7306:b0:c59:890d:92dc with SMTP id a640c23a62f3a-c59ea825042mr219394666b.39.1797970131595;
        Tue, 22 Dec 2026 12:08:51 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632b6bsm273808266b.51.2026.12.22.12.08.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:08:51 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 22 Dec 2026 20:08:45 +0000
Subject: [PATCH 3/4] phy: phy-google-usb: fix runtime PM enable order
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
Message-Id: <20261222-lga-usbphy-rpm-v1-3-e94f1ea817d5@linaro.org>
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

The USB2 and USB3 PHYs never participate in PHY-core runtime PM.
Without fw_devlink=rpm adding a supplier link from the consumer,
gphy->dev stays RPM_SUSPENDED while USB is in use, causing
google_usb_set_orientation() to drop orientation updates.

This is because google_usb_phy_probe() calls devm_pm_runtime_enable()
after devm_phy_create() and devm_of_phy_provider_register(), while
phy_create() enables runtime PM on child PHYs only when it is already
enabled on the parent. This ordering also leaves gphy->dev marked
RPM_SUSPENDED despite platform_probe() powering on its PM domain, lets
consumers call phy_init() before runtime PM is enabled, and causes
devres to disable parent runtime PM before destroying the child PHYs on
unbind.

Parse clocks and resets first so they are available before creating the
PHYs and are released only after devres destroys the child PHYs. Then
hold a usage reference with guard(pm_runtime_noresume)(dev) and mark the
device active and enable runtime PM with
devm_pm_runtime_set_active_enabled() before creating the child PHYs;
the driver core triggers the post-probe idle via pm_request_idle().

Fixes: cbce66669c82 ("phy: Add Google Tensor SoC USB PHY driver")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/phy-google-usb.c | 25 +++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
index 102382a9bd13..c28d6f080840 100644
--- a/drivers/phy/phy-google-usb.c
+++ b/drivers/phy/phy-google-usb.c
@@ -587,6 +587,19 @@ static int google_usb_phy_probe(struct platform_device *pdev)
 	if (!gphy->insts)
 		return -ENOMEM;
 
+	ret = google_usb_phy_parse_clocks(gphy);
+	if (ret)
+		return ret;
+
+	ret = google_usb_phy_parse_resets(gphy);
+	if (ret)
+		return ret;
+
+	guard(pm_runtime_noresume)(dev);
+	ret = devm_pm_runtime_set_active_enabled(dev);
+	if (ret)
+		return ret;
+
 	gphy->insts[GOOGLE_USB2_PHY].phy = devm_phy_create(dev, NULL, &google_usb2_phy_ops);
 	gphy->insts[GOOGLE_USB2_PHY].index = GOOGLE_USB2_PHY;
 	gphy->insts[GOOGLE_USB2_PHY].parent = gphy;
@@ -603,14 +616,6 @@ static int google_usb_phy_probe(struct platform_device *pdev)
 				     "failed to create usb3 phy instance\n");
 	phy_set_drvdata(gphy->insts[GOOGLE_USB3_PHY].phy, &gphy->insts[GOOGLE_USB3_PHY]);
 
-	ret = google_usb_phy_parse_clocks(gphy);
-	if (ret)
-		return ret;
-
-	ret = google_usb_phy_parse_resets(gphy);
-	if (ret)
-		return ret;
-
 	sw_desc.fwnode = dev_fwnode(dev);
 	sw_desc.drvdata = gphy;
 	sw_desc.name = fwnode_get_name(dev_fwnode(dev));
@@ -630,10 +635,6 @@ static int google_usb_phy_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(phy_provider),
 				     "failed to register phy provider\n");
 
-	ret = devm_pm_runtime_enable(dev);
-	if (ret)
-		return ret;
-
 	return 0;
 }
 

-- 
2.98.0.rc2.307.g244b56dba8-goog

