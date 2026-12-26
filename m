Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273153;
	b=p8OU1lGFu1wVnGNAmWHB10VnYrKKC9tpRNdH6+E5PEbEjlNopaoZxrPK92YYH2LCr1rK
	 U5iYnm5X2giJjnKqw6t91/ND5IReJawCcjXO65bL+IJ/ajDdYXrvbYgNF1BUTebu9qrSy
	 BHt0tSLXnrVLtGdHaLri1s9M2evsHhl17XsvLABKtAJo1kWaHzaNooaAoztw7rsubU71o
	 kaSQCB6skY52BvwnzI+O3QltFC2ZLKm/ySPRLloaaMOji8lsMD4oDWQUmtV4gaDXrhTtd
	 jSvL0bZfGRJc80z5PMI0mPm6xAJ7z8o5c4/H42NVgYmhwa74rQ8kaiifMcJmM2OSZng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4Pd+Dmz7ba87nmjDjMJ5WwRgYQHr5vL8P51/A8r7UCg=;
	b=hmU5ngj/w6iD/sOPOPdhQKnXQ9vy6OfNZvaOGmmhMMnBL5aP+iAwd7QSI2bsAIQ3Kujg
	 OP5EAQpB5JZrj89gngyp2LBmkidnHTTBu3SmlTkFOMpnrluvPkkEfhahjjuHuJxsa9kLY
	 jO+0GqBESwAspTceaURqjRChbWHcy+S/TUybizw4F/o29LiXAuTGX1hLTmpxd+iUDxYt8
	 OfJWJtIgFikucOKa/Ld4qvmmkcV16GW6ex+c1rYdXQB3OHIhYnMyyCTkYBU6a92zEUjPg
	 wXYv2zclctVg3QLO1vHmrbwXuydj0RG9viTStipVB2uaC2EtT5wUPRQNVeIV8UTceuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HLuopSS1;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3AAC606A32C
	for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 08:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3AAC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HLuopSS1
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so4981313a12.0
        for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 00:19:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273151; x=1798877951; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Pd+Dmz7ba87nmjDjMJ5WwRgYQHr5vL8P51/A8r7UCg=;
        b=HLuopSS10s9guTgDN0lmmuv6B/O8kwkxe+v9rn1cmxNEmsvM14YD6drfga9jXRCKwI
         gYHZhr5krfjn0rTPL34GAf/sQTIK51nIQ90neV6VVw0fJZSsGUkxrzldafw1XUCqntmG
         tcYEpivLNgyrhBY9pZQMs8CqbyONk/+8B0vffn1OSA1/OAOdgzmZyZ+FkZiGi/BCdks/
         cn3qoJ5NKlXtEYoxjwPZwdm4m2oNCI3LMELQRsre8lXZNdTsj0avM5mnAuCDBtG8VFnE
         cMTSaizh7Ki0OpRc5EPzNKLEYZijQYnL9JFciTk/TtZTNkTro5kOe1fzPSekQby2c6+s
         35eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273151; x=1798877951;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Pd+Dmz7ba87nmjDjMJ5WwRgYQHr5vL8P51/A8r7UCg=;
        b=OcsaeU4++7PAx8tGQinaLjmf88JLvCEmIOUvMINsCifYSVkPd7sF4onT2HvDkL0yLV
         kChtDQ/fM+WLl6WP1oaaW6jS3c3nuhnsheoSFO1Zvj9QuTkRx4y96PUmG9mySkM9vSpu
         v6dWySBD/SsUKzzxj/uF89RYcxoV+VmzwUKNVQ3m9ym5xzBLUP3kCcrUJgarrIf5CgJg
         JOgqmbxpNBUpI6t+nHMsnqQpnupiSIWv3X13AhcMzC4Kt1nHL8ZAKtSJW2fPRxvW12vx
         puxUJguDWzi4K3l1e6nyVjziWhxeGT7bUFaQZi7wjh/itTJHoTDuMnTyt6tmy2R00LYL
         D9hQ==
X-Forwarded-Encrypted: i=1; AL+hErH17PmXRVlIIE/KkV+p8seCZ8i8H1Kbfwg3ndLBvwtMDtGAu6cNqZ08A8NrgaTWKbmNdWhI77HAZCck@lists.linux.dev
X-Gm-Message-State: AB4q+uFDY83voafr1duCodQQ+az4yVNOo4TtZ6aiE4jK0I4D5Zbsxyp7
	zGuUyepJipL4dufb5OBknM9MkwWzkRqVlhrvA4Bjtu1sa/+bG4z7Ai8rZ+p1LCNpbwo=
X-Gm-Gg: AZFdTZfhxx6XGozEeclRD9SKYn00UwxrfLYh9xyT4pMdqlCNXhgQ7EyBvU8hQduNaJ3
	rezycUvEgMNB2gIylWm/YrBpMnnyYveQA0tsvf7g26WqajSdgBWZbo0USBAJy6I4PHI9A5zPdTE
	8jalBp8uvG7d4DnlmJWQL0bPlkxP4ll5FPpsT7BB5vjBOa5p/KpxDSzF25oSYBirbNaD8EFPJYo
	Ku+SgCyHDzmvpnQFSKEfAvmzwHXveFEdUoFZkX9mNtnxzR2DY5HR3C3KSTJjNad9q8AFsz8h3IP
	Ft5n6p+VizEA8VyI/FU1m/dftgt7hudBfpv4rRlnI+LePy8q6nO6Y6fzexVH2HPkfodf4ZeTete
	B657BKuaFOrK3fbAuPKnGvbZML7F3EF9uOZ77OB57fHoiMAKzaPJAQmX5Ni6eWXCYv16eUWPo1p
	pG3HtYWlk073f9QtgYMtBfiGQxtkzXtSIpMWH16/wIcNcreKCol1Y0b1WKAISpMrJmwV6DDs2mA
	y4ofNqFogoSasCnq0csnceC2zuUFk4wK/gJntlLMNtDaVPjCoCqiEmZOgyzzcluMdIrzRtxPcKC
	+mi3rCASpicqmKOdMO5heWSS3wOMY3YPZhIMAdHFfSQM2NSdxX+MG3D/GT3CRLLq8Hmvxays4m5
	4gQcQJdh1QgK8UQmIHYVDicYxXFmP09+gw9+h8ss=
X-Received: by 2002:a05:6402:4056:10b0:6bd:73e8:e040 with SMTP id 4fb4d7f45d1cf-6d268092417mr6184997a12.20.1798273151034;
        Sat, 26 Dec 2026 00:19:11 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:10 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:18:59 +0000
Subject: [PATCH 01/15] scsi: ufs: dt-bindings: allow multiple interrupts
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
Message-Id: <20261226-blazer-ufs-v1-1-b40144510d55@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>, 
 Ajay Neeli <ajay.neeli@amd.com>, Heiko Stuebner <heiko@sntech.de>, 
 Orson Zhai <orsonzhai@gmail.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Chunyan Zhang <zhang.lyra@gmail.com>, Jan Kotas <jank@cadence.com>, 
 Li Wei <liwei213@huawei.com>, Peter Wang <peter.wang@mediatek.com>, 
 Chaotian Jing <chaotian.jing@mediatek.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
 Shawn Lin <shawn.lin@rock-chips.com>, Zhe Wang <zhe.wang1@unisoc.com>, 
 Avri Altman <avri.altman@sandisk.com>, linux-rockchip@lists.infradead.org, 
 Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.15.2

ufs-common.yaml caps interrupts at maxItems: 1, which rejects UFS 4.0
controllers that wire dedicated per-queue MCQ completion interrupt lines
in addition to the main UFSHCI interrupt.

Relax interrupts in ufs-common.yaml to minItems: 1 and maxItems: 33
(one main UFSHCI interrupt plus up to 32 MCQ interrupt aggregation group
lines, matching the 5-bit CQxCFG.IAG field). Add explicit interrupts:
maxItems: 1 constraints to the existing UFS bindings that relied on
ufs-common.yaml so their validation remains unchanged.

Cc: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
Cc: Ajay Neeli <ajay.neeli@amd.com>
Cc: Heiko Stuebner <heiko@sntech.de>
Cc: Orson Zhai <orsonzhai@gmail.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Chunyan Zhang <zhang.lyra@gmail.com>
Cc: Jan Kotas <jank@cadence.com>
Cc: Li Wei <liwei213@huawei.com>
Cc: Peter Wang <peter.wang@mediatek.com>
Cc: Chaotian Jing <chaotian.jing@mediatek.com>
Cc: Bjorn Andersson <andersson@kernel.org>
Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
Cc: Shawn Lin <shawn.lin@rock-chips.com>
Cc: Zhe Wang <zhe.wang1@unisoc.com>
Cc: Avri Altman <avri.altman@sandisk.com>
Cc: linux-rockchip@lists.infradead.org
Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 Documentation/devicetree/bindings/ufs/amd,versal2-ufs.yaml       | 3 +++
 Documentation/devicetree/bindings/ufs/cdns,ufshc.yaml            | 3 +++
 Documentation/devicetree/bindings/ufs/hisilicon,ufs.yaml         | 3 +++
 Documentation/devicetree/bindings/ufs/mediatek,ufs.yaml          | 3 +++
 Documentation/devicetree/bindings/ufs/qcom,ufs-common.yaml       | 3 +++
 Documentation/devicetree/bindings/ufs/renesas,ufs.yaml           | 3 +++
 Documentation/devicetree/bindings/ufs/rockchip,rk3576-ufshc.yaml | 3 +++
 Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yaml    | 3 +++
 Documentation/devicetree/bindings/ufs/snps,tc-dwc-g210.yaml      | 3 +++
 Documentation/devicetree/bindings/ufs/sprd,ums9620-ufs.yaml      | 3 +++
 Documentation/devicetree/bindings/ufs/ufs-common.yaml            | 6 +++++-
 11 files changed, 35 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/ufs/amd,versal2-ufs.yaml b/Documentation/devicetree/bindings/ufs/amd,versal2-ufs.yaml
index 655cd7fa287a..194cc47d7e7b 100644
--- a/Documentation/devicetree/bindings/ufs/amd,versal2-ufs.yaml
+++ b/Documentation/devicetree/bindings/ufs/amd,versal2-ufs.yaml
@@ -31,6 +31,9 @@ properties:
       - const: core
       - const: ref
 
+  interrupts:
+    maxItems: 1
+
   power-domains:
     maxItems: 1
 
diff --git a/Documentation/devicetree/bindings/ufs/cdns,ufshc.yaml b/Documentation/devicetree/bindings/ufs/cdns,ufshc.yaml
index 835e17269d2d..df46b109c87a 100644
--- a/Documentation/devicetree/bindings/ufs/cdns,ufshc.yaml
+++ b/Documentation/devicetree/bindings/ufs/cdns,ufshc.yaml
@@ -43,6 +43,9 @@ properties:
       - const: phy_clk
       - const: ref_clk
 
+  interrupts:
+    maxItems: 1
+
   power-domains:
     maxItems: 1
 
diff --git a/Documentation/devicetree/bindings/ufs/hisilicon,ufs.yaml b/Documentation/devicetree/bindings/ufs/hisilicon,ufs.yaml
index 4432bfa0cbc7..77d710354bb9 100644
--- a/Documentation/devicetree/bindings/ufs/hisilicon,ufs.yaml
+++ b/Documentation/devicetree/bindings/ufs/hisilicon,ufs.yaml
@@ -48,6 +48,9 @@ properties:
       - description: UFS register address space
       - description: UFS SYS CTRL register address space
 
+  interrupts:
+    maxItems: 1
+
   resets:
     maxItems: 1
 
diff --git a/Documentation/devicetree/bindings/ufs/mediatek,ufs.yaml b/Documentation/devicetree/bindings/ufs/mediatek,ufs.yaml
index 15c347f5e660..5c7d89bbdb05 100644
--- a/Documentation/devicetree/bindings/ufs/mediatek,ufs.yaml
+++ b/Documentation/devicetree/bindings/ufs/mediatek,ufs.yaml
@@ -31,6 +31,9 @@ properties:
   reg:
     maxItems: 1
 
+  interrupts:
+    maxItems: 1
+
   vcc-supply: true
 
   mediatek,ufs-disable-mcq:
diff --git a/Documentation/devicetree/bindings/ufs/qcom,ufs-common.yaml b/Documentation/devicetree/bindings/ufs/qcom,ufs-common.yaml
index 962dffcd28b4..18bc6867b9f7 100644
--- a/Documentation/devicetree/bindings/ufs/qcom,ufs-common.yaml
+++ b/Documentation/devicetree/bindings/ufs/qcom,ufs-common.yaml
@@ -29,6 +29,9 @@ properties:
       - const: ufs-ddr
       - const: cpu-ufs
 
+  interrupts:
+    maxItems: 1
+
   iommus:
     minItems: 1
     maxItems: 2
diff --git a/Documentation/devicetree/bindings/ufs/renesas,ufs.yaml b/Documentation/devicetree/bindings/ufs/renesas,ufs.yaml
index ac11ac7d1d12..e46e5d08ec1a 100644
--- a/Documentation/devicetree/bindings/ufs/renesas,ufs.yaml
+++ b/Documentation/devicetree/bindings/ufs/renesas,ufs.yaml
@@ -27,6 +27,9 @@ properties:
       - const: fck
       - const: ref_clk
 
+  interrupts:
+    maxItems: 1
+
   power-domains:
     maxItems: 1
 
diff --git a/Documentation/devicetree/bindings/ufs/rockchip,rk3576-ufshc.yaml b/Documentation/devicetree/bindings/ufs/rockchip,rk3576-ufshc.yaml
index e738153a309c..469781b5e29b 100644
--- a/Documentation/devicetree/bindings/ufs/rockchip,rk3576-ufshc.yaml
+++ b/Documentation/devicetree/bindings/ufs/rockchip,rk3576-ufshc.yaml
@@ -37,6 +37,9 @@ properties:
       - const: pclk_mphy
       - const: ref_out
 
+  interrupts:
+    maxItems: 1
+
   power-domains:
     maxItems: 1
 
diff --git a/Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yaml b/Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yaml
index 710ce493f3b6..38af8b34c676 100644
--- a/Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yaml
+++ b/Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yaml
@@ -56,6 +56,9 @@ properties:
       - const: pclk
       - const: sysreg
 
+  interrupts:
+    maxItems: 1
+
   phys:
     maxItems: 1
 
diff --git a/Documentation/devicetree/bindings/ufs/snps,tc-dwc-g210.yaml b/Documentation/devicetree/bindings/ufs/snps,tc-dwc-g210.yaml
index 671a70d95138..56191543a26f 100644
--- a/Documentation/devicetree/bindings/ufs/snps,tc-dwc-g210.yaml
+++ b/Documentation/devicetree/bindings/ufs/snps,tc-dwc-g210.yaml
@@ -34,6 +34,9 @@ properties:
   reg:
     maxItems: 1
 
+  interrupts:
+    maxItems: 1
+
 required:
   - compatible
   - reg
diff --git a/Documentation/devicetree/bindings/ufs/sprd,ums9620-ufs.yaml b/Documentation/devicetree/bindings/ufs/sprd,ums9620-ufs.yaml
index 36a8ae77949f..7c8fe763c65f 100644
--- a/Documentation/devicetree/bindings/ufs/sprd,ums9620-ufs.yaml
+++ b/Documentation/devicetree/bindings/ufs/sprd,ums9620-ufs.yaml
@@ -28,6 +28,9 @@ properties:
       - const: cfg_eb
       - const: core
 
+  interrupts:
+    maxItems: 1
+
   resets:
     maxItems: 2
 
diff --git a/Documentation/devicetree/bindings/ufs/ufs-common.yaml b/Documentation/devicetree/bindings/ufs/ufs-common.yaml
index cc32e1189d50..c8713640e86e 100644
--- a/Documentation/devicetree/bindings/ufs/ufs-common.yaml
+++ b/Documentation/devicetree/bindings/ufs/ufs-common.yaml
@@ -41,7 +41,11 @@ properties:
     type: object
 
   interrupts:
-    maxItems: 1
+    description:
+      Main UFSHCI interrupt line, optionally followed by per-queue MCQ
+      completion interrupts.
+    minItems: 1
+    maxItems: 33
 
   lanes-per-direction:
     $ref: /schemas/types.yaml#/definitions/uint32

-- 
2.98.0.rc2.307.g244b56dba8-goog

