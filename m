Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970134;
	b=PGWSYOqZORTmJBO3MPsKstvAnNMiIe8K5LZAUk0D5qQTZBXXZ5Tir8fRgMN5d0Xkhpzz
	 B/zH4sW/fFxdzwFWtdUDLAhvBu5rYprABIV/dPP6DJWmvyUjkT66TdqVy1RiLi+OegM8q
	 eCDOka2Gr2BKduG3/PsHvWUny+lIPqtLoqsvz/HR8qGabQgP28oULYamIJ/i1WVLlazRx
	 HJFoclLEIPVjsplP1YfwTVbYaUmhSLGW3mw0McgUxSPRImGIdnGOB4CzvYuesnyyFsz+v
	 NhhKmdY7Suka3VUI3SvHxDA6O/LnqloSjkRC6Fb1m4J82MAicpTD0y7fp3UA8R0wbSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=w1JUmB9rECv/TNb9drB8MyjHZ59MyHFyYNPZmgiOZOc=;
	b=QbfejD2A3MrPWD/QOtpkWKt1lFaINNhhto4KFeIlnWVw08mV+vzQx4kisQdWk87YmfIW
	 wkvFHdDKHBh8ilC6zZgCKQKqlC+aEPqi9DPoAMeWEyJPtZUFc9vYpohO/3XWY/H+pKRYN
	 Ks2pmVqv/KYybkNCEq7oGD8gjkn09H/8ZfdOIFboQcJbwBg8m/1BWuZ8lZId3TzXeW4NL
	 l6y8bMUSJTzJyVKI3Y5nEcp5CVD6xqY0OP1+5QYwd0h+UY7qtKf8TA5RYIC0h6UI1l/WO
	 w1eXIbknmFsQll08O/ofcVmTeuv1uWi60BD6/3RqHSSbGFvhy9sn3b9geSLO1ckEgtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cS1RPJi+;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74D99606A338
	for <google-soc@lists.linux.dev>; Tue, 22 Dec 2026 20:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74D99606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cS1RPJi+
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c56b64846dbso223504566b.1
        for <google-soc@lists.linux.dev>; Tue, 22 Dec 2026 12:08:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797970133; x=1798574933; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w1JUmB9rECv/TNb9drB8MyjHZ59MyHFyYNPZmgiOZOc=;
        b=cS1RPJi+LlctV9R3yWGCb0fYlxD7+YUinI2v5vQmulPT75CBTczEtUL9V98jV3NC6S
         gHbseU487j5hGgemNCrA9BiSeTupOIp+gKRNxXZKWcZ3/GXu/udB4ABag4wC72X7yP5Q
         635GXAZygtyfKE+MqDyAbi9tv76XS1+FtHYv/Civ08JoDkUCfFodDitiGudSCvlcI1t/
         GTyv76IjQqbJDGC7HRQ8OJbL42zPNX0ZBNoOMf3D8NdiybCADeYYOukZcAE1xjP2npfx
         W3/I89ThlpyiuvLs9+VbdBVyrOiwyhQsgox7vuCi9rAOPx7WsaxPpANZCXrMngHrgAIW
         jYOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970133; x=1798574933;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w1JUmB9rECv/TNb9drB8MyjHZ59MyHFyYNPZmgiOZOc=;
        b=nGV4c0LETZuDWz/1gSiKTghBtJaYvPZhKnaJtMuLkg9Y3PkbkRUqoeTqXAAxTz/MCi
         7p1yueYjUxTRrDkIF8nt9f8XkK1YnaPkf1i3moTs4X/2Y8x6/y3UhZvZh8Gj6EAdoSzU
         +kzMSzE17QQpLb1TdarcC4/70e746x23FtXiNIB2KhCmzld+ywSvejSUcmdDp3sTH2p1
         Ch3KzjXG6REBdEV+WkJzetMQ6z3AdAXrtEabRelATLohMRpnk10vzPXjv4LnYpxqvZek
         8OdM9BcoVe7ZsFUiamSH+fqkxhsMOBEWoeoUGiIzRQvb2iVW7xFFm1IXOY633WosuLnB
         AFVQ==
X-Forwarded-Encrypted: i=1; AL+hErHM2HbjxoHTr3gJfVsMRYLdt2Fzfd1jPxbjPedudGBaS4uMdQjse2MYtB4kV8Mx1ROYZr62Q/nU7les@lists.linux.dev
X-Gm-Message-State: AB4q+uHdUir5CrREv77obW8ACsg8bzmJQNN65KljyS8D7cZjMBSTpMgI
	/xv5kKKz7gR0YNQTzERp+GX5AlAuQAnyp2P3qS8+7bl/Dt+Oikd5VN2wONfbnbhDd/s=
X-Gm-Gg: AZFdTZcenKthueycbuAVcXansQAvhxZWTuShhqHqr00ZVKgTo8s6+sZA48hqX4Z3HxR
	geq9koSMWAXPzpv6nAkNOlrzpBM+9ZucK9QDVfP3cmoctxscvKPPV3sb9I/XSuAX+lYhlXaxeTP
	fs4QhfTWa2Iwgz34OrWgo5AqN7555ron1whjpOPLpkUUe49tpopkZbWMkhhXzrQTZL7QDKMBMWK
	ynCbfXG0/TIk4Yl47o22Yhv39cQAdJd37kYq9vK37qCYaiAOw2nBxFHkf+OLsay1eIYuo7xGk56
	6HDRLkOsEd2Y/BVrXCvyDf/1K0Yyh3PKtA0TAbXCVJD/7JOPiWb7NDwttTnqyifNUBsTCWX4U2T
	S4zmQC/KsBU/bdwQ65995bSQmzNJLLaPZPSMZsi8vaZ5w80brIiWwfan+Uk1jV/OUw/3PrTNs1j
	+2zmMYC4TPe/C+tXVp9Yi4S0IiiHCEtTm+dLvoWst6Hpxcq8CYs7BY6bhPO/4LaoFBT1huS3JXo
	LcIto3VcLX1jZ+s6uOFy+zoxHG81BOVQ0ivaqi7Z2mXfTOY3t8iFlyUJ/AB0cGx7YVW9COQdTFi
	zOcYiP0gfB9bs9VHSJP6QbGKbvLxNa5/YolF62LEV95uVQ0HT0BvXl63l2uyh/hCGsqfAOZZvfW
	1Wzzid7B880VEDEzi+SG9lFjGrE0Px4iU0z6bbLw=
X-Received: by 2002:a17:907:9d1a:b0:c52:75aa:9bc0 with SMTP id a640c23a62f3a-c59ea7f83cbmr241995066b.11.1797970132767;
        Tue, 22 Dec 2026 12:08:52 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632b6bsm273808266b.51.2026.12.22.12.08.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:08:52 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 22 Dec 2026 20:08:46 +0000
Subject: [PATCH 4/4] phy: phy-google-usb: fix premature runtime suspend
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
Message-Id: <20261222-lga-usbphy-rpm-v1-4-e94f1ea817d5@linaro.org>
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

gphy->dev can runtime-suspend while the USB2 or USB3 PHY is still
initialized, causing google_usb_set_orientation() to drop SYS_VBUSVALID
and TCA updates and leaving gphy->dev marked RPM_SUSPENDED while its
clocks and resets remain active.

This is because both PHYs enable clocks, deassert resets, and program
hardware in .init() until .exit(), while the driver relies solely on
external runtime PM references. phy-core holds a runtime PM reference
only across phy_power_on()..phy_power_off(), dropping it right after
phy_init() and before phy_exit(). Without a fw_devlink=rpm supplier
link holding the parent active, gphy->dev can therefore suspend between
phy_init() and phy_power_on() (during dwc3_core_soft_reset()), between
phy_power_off() and phy_exit(), or whenever a consumer suspends while
keeping the PHYs initialized without holding them powered on.

Acquire a runtime PM reference on gphy->dev in google_usb2_phy_init()
and google_usb3_phy_init() outside phy_mutex, and release it via
pm_runtime_put() in google_usb2_phy_exit() and google_usb3_phy_exit().

Fixes: cbce66669c82 ("phy: Add Google Tensor SoC USB PHY driver")
Fixes: 8c2b331e6327 ("phy: Add USB3 PHY support to Google Tensor SoC USB PHY driver")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/phy-google-usb.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
index c28d6f080840..b1c4af309f9b 100644
--- a/drivers/phy/phy-google-usb.c
+++ b/drivers/phy/phy-google-usb.c
@@ -138,6 +138,8 @@ static inline void google_usb_phy_rst_disable(struct google_usb_phy_instance *in
 DEFINE_FREE(inst_rst_disable, struct google_usb_phy_instance *,
 	    if (_T) google_usb_phy_rst_disable(_T))
 
+DEFINE_FREE(google_usb_phy_rpm_put, struct device *, if (_T) pm_runtime_put(_T))
+
 /*
  * combo_phy_state
  *	COMBO_PHY_IDLE: The ComboPHY has been torn down and USB3 has not completed
@@ -291,6 +293,11 @@ static int google_usb2_phy_init(struct phy *_phy)
 
 	dev_dbg(gphy->dev, "initializing usb2 phy\n");
 
+	ret = pm_runtime_resume_and_get(gphy->dev);
+	if (ret)
+		return ret;
+	struct device *rpm_dev __free(google_usb_phy_rpm_put) = gphy->dev;
+
 	guard(mutex)(&gphy->phy_mutex);
 
 	regmap_read(gphy->usb_cfg_regmap, gphy->usb2_cfg_offset + USBCS_USB2PHY_CFG21_OFFSET, &reg);
@@ -320,6 +327,7 @@ static int google_usb2_phy_init(struct phy *_phy)
 	regmap_write(gphy->usb_cfg_regmap, gphy->usb2_cfg_offset + USBCS_USB2PHY_CFG21_OFFSET, reg);
 
 	retain_and_null_ptr(clk_dev);
+	retain_and_null_ptr(rpm_dev);
 
 	return 0;
 }
@@ -341,6 +349,8 @@ static int google_usb2_phy_exit(struct phy *_phy)
 	reset_control_bulk_assert(inst->num_rsts, inst->rsts);
 	clk_bulk_disable_unprepare(inst->num_clks, inst->clks);
 
+	pm_runtime_put(gphy->dev);
+
 	return 0;
 }
 
@@ -359,10 +369,17 @@ static int google_usb3_phy_init(struct phy *_phy)
 
 	dev_dbg(gphy->dev, "initializing usb3 phy\n");
 
+	ret = pm_runtime_resume_and_get(gphy->dev);
+	if (ret)
+		return ret;
+	struct device *rpm_dev __free(google_usb_phy_rpm_put) = gphy->dev;
+
 	guard(mutex)(&gphy->phy_mutex);
 
 	if (gphy->phy_state != COMBO_PHY_IDLE) {
 		dev_warn(gphy->dev, "usb3 phy init called when combo phy state is not idle\n");
+		/* Keep the runtime PM reference for the matching .exit(). */
+		retain_and_null_ptr(rpm_dev);
 		return 0;
 	}
 
@@ -415,6 +432,7 @@ static int google_usb3_phy_init(struct phy *_phy)
 	retain_and_null_ptr(rst_dev);
 	retain_and_null_ptr(clk_dev);
 	retain_and_null_ptr(pmgt_ref_clk_req_dev);
+	retain_and_null_ptr(rpm_dev);
 
 	return 0;
 }
@@ -434,6 +452,8 @@ static int google_usb3_phy_exit(struct phy *_phy)
 
 	gphy->phy_state = COMBO_PHY_IDLE;
 
+	pm_runtime_put(gphy->dev);
+
 	return 0;
 }
 

-- 
2.98.0.rc2.307.g244b56dba8-goog

