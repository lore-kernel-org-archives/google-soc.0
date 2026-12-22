Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939938;
	b=qqvxRQX6dp70hLBrybiYzKkWM0ulWYXRAaE0M2jFTg4uBG6rIP5suSb6YxPtjqr3VKQ3
	 9KbJng0U/kskcTlSXZ4HIoJ0gmIHs99lwjT+d2SbGbb3nM/BsiZ08Z8tY0Xan3QfPmaVo
	 N52G4EqhrW5S6jCN3StHQPV74wrms84sjgd7huk86Q6sbOStRHrq+5+VkQQFLrG0vez+z
	 xhu7CZfFVt0tuqFrkgQ2JRUdCR2LufXl4K0juWEvW7EFdMggx9a6vEUfa5KGGiwcOTWXi
	 qWhdGLcNz+Knq4GhRxx6rjbL8b1ij1R1XDC1r2x7Gt7bWoK2AQx0l31FLeGPx2uIWdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=XvjxOkjX5fARq7MKYWdtQmMxU+la7KGaIQ+FHf8gPS8=;
	b=gO4uTwWu24OH7g2eaH7Ht+B3dPxFODwLj1DD5qe0F6OrQYGpJZajdTVZZXzwWm25rA/Q
	 6idX7WF6TUGPw9shjTpIeyCF2QMc79VadHq8pIDiTC0HM67EmcA327xCOQ6WSVhLhHC/y
	 IGk3/0OtMG6XN7uAOojQjouAxE8aXs3acNW2GQo1s0lcj+UjPA7ybar6UnxM1qT4tDCZ2
	 u+nxIDIFPGmDLRRbTh74NQ6hmm/SU44sqT2A3bbTIXX/u1J0oFtIOb9uU4zsTPE1MK9ql
	 3YMzFnTk6QqvNR20XL1mv73AGDzHFe0fTAnrghmzuq4fpSZ7tVvPu0+4MuGBSGcVO/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=U1FvKVKA;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC7B8606A68C
	for <google-soc@lists.linux.dev>; Tue, 22 Dec 2026 11:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC7B8606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=U1FvKVKA
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c598e3634b5so145143966b.1
        for <google-soc@lists.linux.dev>; Tue, 22 Dec 2026 03:45:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797939936; x=1798544736; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XvjxOkjX5fARq7MKYWdtQmMxU+la7KGaIQ+FHf8gPS8=;
        b=U1FvKVKA2vp2YMp3OIiibZJnomrzJfWAvk/Wa7OrReQVMrs2QiGAW2BhlcEopY1eGP
         Sjhfz5ZY4faLAt6WPipsHsiByjaM7wJhkiMqPY6TZthI0ABDvbMsy6aJLqJW/Naa7JhS
         9oYTJzJU5GlFhl6WiGwy5cR2diDAijIjMFRiFodEUrXQJ+laK/VDpDHJFVEbkdPlPoJj
         1uivjrpSR/T/jxcrtFK9BNnjb3u/duY+Xd0a4UVKwVcbWGc4kxu4zpyAfwZitRnwUGvz
         YZ86n8fQtT2jzGlKQSFWsoKtHJiMpOIedb0EXSDduBLMgQfn1ks0VIC5sLhOeSoutaUP
         Gyqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939936; x=1798544736;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XvjxOkjX5fARq7MKYWdtQmMxU+la7KGaIQ+FHf8gPS8=;
        b=Pzz6BE9B67i604D9bPwTnypMahWB8K1X+n9yfl/sCz5/Fe5TS0cCpqBkoLOUcYsVDM
         2yNZz/wHUkGjZYX8nU0bUv7kwExtcnfFxK3Y6r4pTfbJvTDwkqHGsoB09bgnhdfX6ZuR
         anlR/aVZWMJ4djk5FD60c+zfEIRslzn7mucUShQFVIVSr3OPs56Az2AXXccXRY4QBAjh
         Ay6V6kzO6r+HxY0L7AGcsjB25te16I0jTfhDiP0sETir1+KIj64wOXQeLNFPY6RnPzAn
         IAcguAWchv6U/D1WfXwgzQB5y973ePpen48UlK1OHW59OYFASbZtl7sNvCVwzs6lW1ET
         3e/Q==
X-Forwarded-Encrypted: i=1; AL+hErFmKCQUA3/7EGk5J4QgMa0nlHPdQws+IpJTlLk8HU3U8R+gQtEcbiRIKmk2BfXkPiaq/NyNOt/ktW21@lists.linux.dev
X-Gm-Message-State: AB4q+uH7CJCMcX1y9GmfSZbGVeqDxrnbH3mqFK3FvuHZ4pwAXbXovQhW
	SXmINWFNKqeubfWGOHNOcgs1DXcReRO7O1KNBHmM8vcYhWdtUnYUwahk0hDWh3YQNhE=
X-Gm-Gg: AZFdTZd8PcZ7mQ6FtJsSqlAiIjqKnwdLIbC5wKMDSRUBzuQi2YJ4JROyy3Xggpvqmk9
	q9UZL+aFRF6klXUmT04yM/lDRcBo7+/SsKLpHZkl8wdd8Ce/MT/jgfgcBaWahWa1VXR1TlgJ22u
	jN7s0mYDFB8fsHmVOXOmIoXRndhxvYWBgXcS0NMKzMQsYVcHaIgKCi0SuXupygZpNqr/2C0qat9
	KUnIYHuYeBZDLQHnomsNfGqfWdDgXsvNp7tP2y+rxSqieoddnD8zqy/dB3A2XNyPODrTSyT/arO
	7BkGYC2uKVxSwEpFoPMbqxIulQWaOUhsLHhUGpxUaadWHt6lAA6y8jZFw1Jxktu/+Ube5163jqN
	kqv8s1ngX8yJpp6T1GALtgVJGjVwMS7/HWdm3vNlL06eqmgm8HmX0pDvMc/rXLMCQ/ZE/ZNxS2C
	pC3C10vBOvubupI8kq9/1EMe77LQEBAVTDfd1CuKSkcn+0/1mKQqnTeg7nHGafJp+NdULJtnpH2
	dqMvQvuN0TTlx5zAEd5Q/vuJNDbpkvv2oYm1GXqqr0yLf905UuZT1xvK5tel8pHi9acMFmGUItJ
	gh84tLHrp+uTcy8wXHQaddrZnYTiNQeRNKVprQZtNc02YPkIRr757q/a7ubmQmmevhF0qkPatvk
	o3e6P14Rm7s76+HLp1852dt8jQuOCw3Mguz8x5YI=
X-Received: by 2002:a17:907:60d0:b0:c59:1ffd:98a3 with SMTP id a640c23a62f3a-c59ea9393bamr121506766b.46.1797939936018;
        Tue, 22 Dec 2026 03:45:36 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a773964sm239603666b.85.2026.12.22.03.45.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:45:35 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 22 Dec 2026 11:45:34 +0000
Subject: [PATCH] phy: phy-google-usb: skip continuous RX adaptation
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
Message-Id: <20261222-lga-usbphy-rx-cca-v1-1-52555e5411ef@linaro.org>
X-B4-Tracking: v=1; b=H4sIAN5iKmsC/yXMQQqDQAxA0atI1gY6oVjtVcTFTEw1RaxMnGIR7
 96pXb7F/zuYRBWDe7FDlLeavuYMVxbAo58HQe2zgS5UOXI1ToPHZGEZPxg3ZPZIHG7XqqbehwZ
 yt0R56HY+2+5vS+EpvP5GcBxf2oBkGHUAAAA=
X-Change-ID: 20261218-lga-usbphy-rx-cca-2cb74682dab9
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Neill Kapron <nkapron@google.com>, 
 RD Babiera <rdbabiera@google.com>
Cc: linux-arm-kernel@lists.infradead.org, google-soc@lists.linux.dev, 
 linux-phy@lists.infradead.org, stable@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

On Google Tensor G5 (Pixel 10, ROM firmware v2.18.0), a SuperSpeed link
drops into SS.Inactive ("Erratic Error [U0]") after ~75-80 seconds in U0
because the ComboPHY ROM firmware's mission-mode RX continuous
calibration and adaptation (CCA) loop ramps VGA_ADPT_CODE from 0x0a0 to
0x1e0, triggering RX 8b10b decode errors in GDBGLNMCC until LTSSM
Recovery fails.

Map the "usb3_core" register block already required by the
google,lga-usb-phy binding and, once the PHY exits reset in
google_usb3_phy_init(), set the mission-mode skip bits for RX phase/DFE
slicer calibration, VGA/DFE continuous adaptation, and figure-of-merit
evaluation in RAWLANEAONX_DIG_RX_CONT_ALGO_CTL. The skipped stages match
the workaround in Synopsys cases 01698072 and 01706410 (slicer
calibration and VGA/DFE adaptation) together with the figure-of-merit
skip in ComboPHY firmware v2.27. The broadcast always-on register covers
both Type-C orientations and persists across P3 power gating, while
start-up RX adaptation and continuous AFE, duty-cycle-correction, and
reference-level stages remain enabled.

DWC3 holds GUSB3PIPECTL.SUSPHY clear while the TCA transitions to
No-Connection, keeping the PHY in P2 so usb3_core APB accesses avoid
static power-gating timeouts.

Fixes: 8c2b331e6327 ("phy: Add USB3 PHY support to Google Tensor SoC USB PHY driver")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Tested on Google Pixel 10 (frankel) and Pixel 10 Pro (blazer) at
SuperSpeed (5 Gbit/s):

- The skip bits apply at every link rate; testing covered SuperSpeed
  (5 Gbit/s) only.
- A 150 s continuous-U0 ADB stream soak holds U0 with constant RX VGA
  code and zero GDBGLNMCC errors (previously dropped into SS.Inactive
  after ~75-80 s).
- Applies cleanly on next-20261217 and independently of
  "phy: phy-google-usb: reset USB3 PHY before init".
---
 drivers/phy/phy-google-usb.c | 39 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
index 2acdb2b0e534..e8e3efcc2e93 100644
--- a/drivers/phy/phy-google-usb.c
+++ b/drivers/phy/phy-google-usb.c
@@ -6,8 +6,10 @@
  */
 
 #include <linux/bitfield.h>
+#include <linux/bits.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
+#include <linux/err.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
 #include <linux/kernel.h>
@@ -20,6 +22,7 @@
 #include <linux/pm_runtime.h>
 #include <linux/regmap.h>
 #include <linux/reset.h>
+#include <linux/types.h>
 #include <linux/usb/typec_mux.h>
 
 /* USB_CFG_CSR */
@@ -49,6 +52,15 @@
 #define UPCS_PIPE_CONFIG_PG_MODE_STATIC BIT(6)
 #define UPCS_PIPE_CONFIG_LANE_RESET_NO_PG_EXIT BIT(9)
 
+/* USB3_CORE */
+#define RAWLANEAONX_DIG_RX_CONT_ALGO_CTL_OFFSET 0xe206
+#define RX_CONT_ALGO_CTL_SKIP_RX_PHS_CAL_CONT BIT(1)
+#define RX_CONT_ALGO_CTL_SKIP_RX_DFE_CAL_CONT BIT(2)
+#define RX_CONT_ALGO_CTL_SKIP_RX_VGA_ADAPT_CONT BIT(5)
+#define RX_CONT_ALGO_CTL_SKIP_RX_DFE_ADAPT_TAP1_CONT BIT(6)
+#define RX_CONT_ALGO_CTL_SKIP_RX_DFE_ADAPT_TAP25_CONT BIT(7)
+#define RX_CONT_ALGO_CTL_SKIP_RX_FOM_CONT BIT(8)
+
 /* USB3_TCA */
 #define TCA_INTR_STS_OFFSET 0x8
 #define TCA_INTR_STS_XA_ACT_EVT BIT(0)
@@ -157,6 +169,7 @@ struct google_usb_phy {
 	struct regmap *usb_cfg_regmap;
 	unsigned int usb2_cfg_offset;
 	void __iomem *usbdp_top_base;
+	void __iomem *usb3_core_base;
 	void __iomem *usb3_tca_base;
 	struct google_usb_phy_instance *insts;
 	/*
@@ -355,6 +368,7 @@ static int google_usb3_phy_init(struct phy *_phy)
 	struct google_usb_phy_instance *inst = phy_get_drvdata(_phy);
 	struct google_usb_phy *gphy = inst->parent;
 	int ret = 0;
+	u16 reg16;
 	u32 reg;
 
 	dev_dbg(gphy->dev, "initializing usb3 phy\n");
@@ -410,6 +424,25 @@ static int google_usb3_phy_init(struct phy *_phy)
 		return ret;
 	}
 
+	/*
+	 * On Tensor G5 ROM firmware (v2.18.0), mission-mode RX continuous
+	 * calibration and adaptation (CCA) drives VGA gain up after ~75s in
+	 * U0, causing 8b10b decode errors and dropping the link into
+	 * SS.Inactive. Skip the mission-mode RX slicer calibration, VGA/DFE
+	 * adaptation, and FOM stages while keeping start-up adaptation and
+	 * continuous AFE, DCC, and reference-level stages enabled.
+	 */
+	reg16 = readw(gphy->usb3_core_base +
+		      RAWLANEAONX_DIG_RX_CONT_ALGO_CTL_OFFSET);
+	reg16 |= RX_CONT_ALGO_CTL_SKIP_RX_PHS_CAL_CONT |
+		 RX_CONT_ALGO_CTL_SKIP_RX_DFE_CAL_CONT |
+		 RX_CONT_ALGO_CTL_SKIP_RX_VGA_ADAPT_CONT |
+		 RX_CONT_ALGO_CTL_SKIP_RX_DFE_ADAPT_TAP1_CONT |
+		 RX_CONT_ALGO_CTL_SKIP_RX_DFE_ADAPT_TAP25_CONT |
+		 RX_CONT_ALGO_CTL_SKIP_RX_FOM_CONT;
+	writew(reg16, gphy->usb3_core_base +
+		      RAWLANEAONX_DIG_RX_CONT_ALGO_CTL_OFFSET);
+
 	gphy->phy_state = COMBO_PHY_INIT_DONE;
 
 	retain_and_null_ptr(rst_dev);
@@ -570,6 +603,12 @@ static int google_usb_phy_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(gphy->usbdp_top_base),
 				    "invalid usbdp top\n");
 
+	gphy->usb3_core_base = devm_platform_ioremap_resource_byname(pdev,
+								     "usb3_core");
+	if (IS_ERR(gphy->usb3_core_base))
+		return dev_err_probe(dev, PTR_ERR(gphy->usb3_core_base),
+				     "invalid usb3 core\n");
+
 	gphy->usb3_tca_base = devm_platform_ioremap_resource_byname(pdev,
 								    "usb3_tca");
 	if (IS_ERR(gphy->usb3_tca_base))

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-lga-usbphy-rx-cca-2cb74682dab9

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

