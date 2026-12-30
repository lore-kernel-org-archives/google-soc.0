Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627398;
	b=NswAzhfAKAc/ZNSb0xG36K2aex0uVWoDyzY+qoTBXNQh6JIKwAwA7ZnVONYpbW8TCf+4
	 1C3PkpOyWpLiJ95NPf5gK1zsjtqufDLgOfSD0w7aCBBM8Es6gKryyXP75SJ81ao+yUqWs
	 PuoWhJku1cdnCl6X042FwJvsxwiwKsAImtHngdLeiXlB1vtEVStcRshlfdyZy68L9dI5v
	 DSsAh4KszenJoufQYXtZ8Q3xuhIJzMIjAKX8+Fu9kJMm7Ms200tWOiu9WP59o5Aexy6k7
	 ZAfaGOsI3seBlGbE7Us2bSg/b1iSJMBNunGEuUgNOO5CZpZvKgHe+j8IFXI/BkJdTww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=FfTNBOZ+kZGkQcPOzFt26Rr5ZTMXYteTTRqTbRo1nB4=;
	b=nBcX5RV3yMxex6/l5lbctOXlia6Q9YoDrVs9YAW4ncCnhJ8H3gxYpQqtbtIoqi/PeuEI
	 iZerDS8LS6rSWSnXcjt3un/NBCZHfjukwTBAvk+2rqfpg9BDAJL58tHaI2w8lVYEPFWQg
	 /nliT9NntXEm8wBk8bJMcYTPSXGbaQL9WavRCJUuxoN+CiGgEYz6sauZkx2LjUZqSocPO
	 lHocUCw/IHNDhF4EdmC7hbu7pJEFnOpd6h4Bx/6qlhuKsn8GrzToYF6VBtBFa1WqIihkJ
	 36AFri9ZiWbOivUw8WjaMkcSkx+QmgRrFhbo4ZtqlQC5ecDS3Mpt9PNrKmoWFZAxZgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=L2Xp5HGq;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E803606A688
	for <google-soc@lists.linux.dev>; Wed, 30 Dec 2026 10:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E803606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=L2Xp5HGq
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c598afac7ebso892158166b.1
        for <google-soc@lists.linux.dev>; Wed, 30 Dec 2026 02:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627396; x=1799232196; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FfTNBOZ+kZGkQcPOzFt26Rr5ZTMXYteTTRqTbRo1nB4=;
        b=L2Xp5HGqR4HUj+Cv+EA6WciGk3jsQWVO0Hx2/dzBIDTJPNVTtOK6z/nVImDgDQeoMH
         ky3FRW3jBjkMjHufmo1CBq6fRRpTLaFtg7354pMuBiWmx6nxUlik7DhRVhR9GgakGPyW
         TGS7JalNKaJ+25ZK2ES5obeToCSlo+U1VCtaJHth19Wdir5k+mKFIbO4ozA6/rCyXtR4
         8/rRtk8HPOOw6l2+ZyixY4mXVGoPQGPsrhE272caYK1T+k/pXHA25NNPo9BICf+OPBsT
         rIGKQtC94vfOMtEz8vXhMPiIf6ws8GZxikGA4RFyAn3Zg38G6aLr4SK8QvnspEoMCp5I
         YjpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627396; x=1799232196;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FfTNBOZ+kZGkQcPOzFt26Rr5ZTMXYteTTRqTbRo1nB4=;
        b=XWBoyb7MiY8wDybkcHfTfzmRUp4JTlQ0IibA8pDfc1U3mHgA/aR0WktN+QDf+A6dgU
         8pU0RK+DfAB9CaPALUjsRYnQOwsgfBbiBjOsmqedbNw63e4LLisH3MoXmfjzr7Jqq4aG
         pokzVS0d0Tjk35rJ2hLckUE3ZS/z96iMP/gk6jkBPyGsyP4zHEHc+AL8zi+y1TFW4tSy
         ENIMqgRU9zeh43sALWFE5W0R/gYii8chDI0r8l68fV+35FwI6pxrbLz+PURLrVOqkgP0
         jLPpze1XJc18kUrrfxOYbSDC7J7uSal11aodSQPKHjgtVB+gv/0+vY+QxUuC8xXe3EDv
         BRpw==
X-Forwarded-Encrypted: i=1; AL+hErGXzHt84ZfnM3w19XDqPGfCGz8ZbycDGgv10w77Q/vrUiWBT1p+dDcBMLDySnHBesd1/9N6Yjc4f3Aj@lists.linux.dev
X-Gm-Message-State: AB4q+uHVo39TSpWvomp9BpbbZ22q8bjabXXsnsZb+W7U3mJQr4xabpGu
	QhSKAbGhaSaWw8iDVyKRUn152EVsnGFKinQN4CGPs1Tish7nxWO1M8UNITNzWF5daeU=
X-Gm-Gg: AZFdTZdiZ7But5BcFYqi6zyd8NCqw1/67Niv+M1a2DgGfHivxZ2mfJSaFdpplODX64L
	2w/9c13nRZwZOo0pVeIJFgKgkLlb7wPGzBTT5zDnGdv301asQ9CJJj2qG9uSNwMTU1ccHn7GnvM
	QrpwYDyoc3L8eePeP+jKCvmUZXAFzBoo1eOr/9iTHdUJlCkjTmUvDg/oh1gctJ/PsIDprEQUS7Y
	ujjyj4ozV0nrUd+bH9YuZXNMQzoBiAlMo3cAzrR1mJiLZpd+PXN/kxjgBXLz3IwYyW22FQYL3AQ
	8KK/lNnSg6ttjW974ruQkzdp0Yc/g/yFrYex9cHwFYTXtE8WhFJyqJe9izZtrHb0amXOYsRLU47
	lK+CdGBv5BrDVOC4qTCHgN6CJWZyxJCHP2Bcvtg3VyoaG7KnhN0l4pBRmsTULrVzBcYYVoQiUXz
	tQ77lk3sez0ipTMkGdROUha8OwB2n6NH5iQosqaQaEF6ZGji5a4Zj4OAM/DvL9JESsfhRv3y0e/
	wJc58W7nTVwhHYCBGqBko2tXqUZkTAGtkry70R+c6aZPLe3ehThbRUAwAWpa7dnAPqbO8uQ8XWW
	TJt3/TP9eJlqqh2IFyFPePwZSVd7SKB5eKxJVNqEg/W0kpcW4pyOzZTcQS5P5Qx+s+6qWGgV1nv
	vIRybBdhang6E7oZFGq32NHkoU1KLLMD4xoL+oyE1rjB8Jz0JQqrczCQyIeOb
X-Received: by 2002:a17:906:4788:b0:c52:7251:15ed with SMTP id a640c23a62f3a-c59ea8278d2mr1650026166b.32.1798627395507;
        Wed, 30 Dec 2026 02:43:15 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:15 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:06 +0000
Subject: [PATCH v2 01/15] scsi: ufs: dt-bindings: allow multiple interrupts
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
Message-Id: <20261230-blazer-ufs-v2-1-e7a333deffb9@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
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

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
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

