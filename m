Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273155;
	b=U26XlVwaM2B8t6PsJ9mKlVrNEZ5Fzzb/ctou+2kQ4E3YUIhZidKivOjUYvavn6W9YZw5
	 z0FY3pb2eLMFEAhqiqP8IwIqJ4bvfnU59O/yX6gRHYnnZTn+yH263anNP8XB79olb8HAm
	 CB1LjtDpAq5/svQ5mwmFTSRxWwst2PZQDRXIUcO++RAWjYYQmtEuT4YQ9tJoTcBnrqcv1
	 iR2AkkVQB4I3XXSQYvjTtEy664gYeOHaey+XRN28DJGTNM3IhGR+CNiuEFW+U3dDgTz29
	 pgLuuZMhpC8wfCCs2NJeN17G1nC/HhBwyDjAA4p/Uk94OLbxDP9SNqUAs7QKZ1cdXfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0ao1hV35XDY8CAoQalBFzVBMe6l1ugh3C/On1gs+oFc=;
	b=PQilidWrTleCvDh4d5Hf11eIjn2oiT1AV91fQ+YvRB7mVSFrUkmuCw0mJ5kD/FdhqX7X
	 0/ej02tDhHwh6j2LBvoTjOd+9NeapzzSBEctmXK4eZkm50/mIrkbXJAxcyWSCOXkVyff6
	 BZ0L8wwZO+JdjjRnT69yc1LO0qUJACsutfiuVMBpLOizqeTQslsyAf2GNBAC9rLBg6F59
	 T7zu/zY/t/M8CACd9bQ2IlgiXVG6rDQshvsyWK0WuSPBVGmmpsdkQA5TE7Zg/b5QJYRrx
	 DresTod/8rg3tPeHYEW1RjQS/VWxEosI78O7JVWHJNxMkbVAKqWG+B9aaef+Uj19DUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=a2NrwJBq;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B79BE606A336
	for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 08:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B79BE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=a2NrwJBq
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6d9f4089debso763974a12.3
        for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 00:19:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273153; x=1798877953; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0ao1hV35XDY8CAoQalBFzVBMe6l1ugh3C/On1gs+oFc=;
        b=a2NrwJBq5DBwLFdXXDlv9ytquW94EO8weG6Tlz/CtsV9t66rSWNUSaCi0/+p2m3z+6
         0JIRQELU7gFcRZT+mnEwot9771SMibOCFp1Bf1DXw/lXM8FZ5QxflyF9mdtTxBe7txIP
         /XIXi9OipwIxHh5CXy06kGwVJVfUB0QwmzpzfvpMEOCefIX6ZzSafFYtR9dhoZcDQFgV
         P+m/eZiKZkHICTC4zvEj9A2rMf8wTQi1R/wBL7mnO5XuxvjAAysNePG2XUS474/8ULLa
         gK+Wl6qMWtg6opqDpIYw6efdgyp8+1dy5bYmQH2WG9Fu1kNO8a7L4msQ6WdaL++YPmC8
         BZfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273153; x=1798877953;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0ao1hV35XDY8CAoQalBFzVBMe6l1ugh3C/On1gs+oFc=;
        b=g6AyOFWx5TJ64fnjQopGf+ZI1xA3zBFFE1xM8ADF9uAaqOenP4nl400X1MqzQdXTIi
         4XEZ6ATofpnuoTLXfJpkBYhI6N99IGBBZEqPBjZ2c/Mh778Fpw+LiVtFG0zldYCTfuAh
         21mybXhsdw8FAdP51ZxYuVXf27pdjrpVgbj/NXM/oTHrtwcnOEf6A5x23Zxw/RfO4Zq1
         HXXjJXmxBHv5Gla6aJhzUroiKERUU96kqJWKlZ/OJUc0+76vzv9qFB00HS2mxDMAgkYm
         04Id7pO3svpT5LLpNOUCMRonk8bbLQO2RkdqSsXbMu6+ldRehU+lLWxifPgTVJ5CDk5p
         MmjQ==
X-Forwarded-Encrypted: i=1; AL+hErGpjBIb1niC0+laqISSLmw8J/242n2eiLOGH13aw/n8dV8OGEzs/vVyHX4Qio64NWbcbZohXUHbtZ1G@lists.linux.dev
X-Gm-Message-State: AB4q+uHd+du9Gk3pkZKGLmfwe3jC0b8GevYTpfq/97qNUJds48mt6H5H
	8Nz6doSyNfOojfzYp0jinKFbDiM67iSr98IK7RZ6k4L6Hmn6DwTtPLTA76vSotGPgak=
X-Gm-Gg: AZFdTZe3qf0ZbALkUD+PZLtNLRpj4KNpn2ERXrWNbAkiSvZrvUODVuiFzktT+3+LKlP
	7MHwz1QnFH2WEEkmC/MA21iy1+ABWBjDqys7IYe5x9FPtD1AA+szSQIg71ih9JKs+uKtVV1m3Mj
	nDQyMLk1zLn+U9zdnQDYDAzhpk750+zP5GIA0Kame15j3mqgbu4Wl6GkcW2Iv62Y9T44jnNydIj
	YyMy8Ryj5NGhEcN/+eLIF/ut77qEPZxgRmr05A/6rIuFfeGWo6R32fi6CRN3UBAzfWZyoB4lt5C
	hukjzyBaxAEOGmslUsKN3VUlKHUZipr4cXcNqTb4RL/e4L7HMvuQamy8rnEvIV+tc06A6YV+NWp
	yqEFATicnmZbHU3mq+icklRFg2pqcHDJQaDWqqCRrSoEgQnN2QGSeGWQ01dijO4LJYjJGuCY+yo
	L2q/VDcWlcvQjpsv6W7jpAwGSv4QtqNOh2dsWg00XbgI5uq4yF7OlNNYwIt3EnQ4mkzeAry3ck4
	wIjp8HornZ8SllzEhHiMiNdI4XGtky7bLrHHHGLZCyQbISuBZQfZfkGgqEaB+3bKHKfzFwWdxQe
	RGPNSjKDw5ZA8vshYMvql7ehClVxrQGkuQR5/mLxQ3+ZfX0IPQXWrq/j3ZMfY25HT+IVQkRaxon
	VaSkub1nsGma5k8ttQ+MkMX0MrBPiSjF7M/EGLzs=
X-Received: by 2002:a05:6402:11ce:b0:6d3:e9b:f3a5 with SMTP id 4fb4d7f45d1cf-6d30e9bfc30mr6266460a12.39.1798273153135;
        Sat, 26 Dec 2026 00:19:13 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:12 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:00 +0000
Subject: [PATCH 02/15] scsi: ufs: dt-bindings: add google,lga-ufs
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
Message-Id: <20261226-blazer-ufs-v1-2-b40144510d55@linaro.org>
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

Add the devicetree binding schema for the Google Tensor G5 (Laguna)
Universal Flash Storage (UFS) host controller, a Synopsys DesignWare
UFS 4.0 host controller integrated behind a Google wrapper.

As in the amd,versal2-ufs and starfive,jhb100-ufs bindings for other SoC
integrations of the DesignWare UFS IP, no generic Synopsys fallback
compatible is added.

The controller does not implement MSI-based ESI. Instead, it routes 16
dedicated interrupt lines directly from MCQ interrupt aggregation groups
0 through 15 to the GIC in addition to the main UFSHCI interrupt.

The Synopsys DesignWare M-PHY has no register block of its own: its
control bits live in the wrapper, its firmware SRAM is a separate
region, and its internal registers are only reachable through the host
controller's UniPro DME interface. Describe its reset, firmware SRAM,
and supplies directly in the host controller node rather than in a
separate PHY node.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../devicetree/bindings/ufs/google,lga-ufs.yaml    | 181 +++++++++++++++++++++
 MAINTAINERS                                        |   1 +
 2 files changed, 182 insertions(+)

diff --git a/Documentation/devicetree/bindings/ufs/google,lga-ufs.yaml b/Documentation/devicetree/bindings/ufs/google,lga-ufs.yaml
new file mode 100644
index 000000000000..6cabc2f94c03
--- /dev/null
+++ b/Documentation/devicetree/bindings/ufs/google,lga-ufs.yaml
@@ -0,0 +1,181 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/ufs/google,lga-ufs.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Google Tensor G5 (Laguna) Universal Flash Storage (UFS) Controller
+
+maintainers:
+  - André Draszik <andre.draszik@linaro.org>
+
+description:
+  The Google Tensor G5 (Laguna) UFS host controller is a Synopsys DesignWare
+  UFS 4.0 host controller integrated behind a Google wrapper whose control
+  registers are in the "top" register region. The integrated Synopsys
+  DesignWare M-PHY has its control bits in the "top" region, its firmware SRAM
+  in the "phy-sram" region, and its internal registers accessible only through
+  the host controller's UniPro DME interface.
+
+allOf:
+  - $ref: ufs-common.yaml
+
+properties:
+  compatible:
+    const: google,lga-ufs
+
+  reg:
+    items:
+      - description: UFSHCI registers including MCQ and inline crypto registers.
+      - description: Top wrapper control registers, including M-PHY control.
+      - description: M-PHY firmware SRAM.
+
+  reg-names:
+    items:
+      - const: hci
+      - const: top
+      - const: phy-sram
+
+  clocks:
+    items:
+      - description:
+          Reference clock output to the external UFS device, distinct from
+          the internal M-PHY reference clock.
+      - description: HSIO_S auxiliary clock.
+
+  clock-names:
+    items:
+      - const: ref
+      - const: aux
+
+  interrupts:
+    items:
+      - description: Main UFSHCI interrupt line.
+      - description: MCQ interrupt aggregation group 0 interrupt.
+      - description: MCQ interrupt aggregation group 1 interrupt.
+      - description: MCQ interrupt aggregation group 2 interrupt.
+      - description: MCQ interrupt aggregation group 3 interrupt.
+      - description: MCQ interrupt aggregation group 4 interrupt.
+      - description: MCQ interrupt aggregation group 5 interrupt.
+      - description: MCQ interrupt aggregation group 6 interrupt.
+      - description: MCQ interrupt aggregation group 7 interrupt.
+      - description: MCQ interrupt aggregation group 8 interrupt.
+      - description: MCQ interrupt aggregation group 9 interrupt.
+      - description: MCQ interrupt aggregation group 10 interrupt.
+      - description: MCQ interrupt aggregation group 11 interrupt.
+      - description: MCQ interrupt aggregation group 12 interrupt.
+      - description: MCQ interrupt aggregation group 13 interrupt.
+      - description: MCQ interrupt aggregation group 14 interrupt.
+      - description: MCQ interrupt aggregation group 15 interrupt.
+
+  interrupt-names:
+    items:
+      - const: hci
+      - const: mcq-iag0
+      - const: mcq-iag1
+      - const: mcq-iag2
+      - const: mcq-iag3
+      - const: mcq-iag4
+      - const: mcq-iag5
+      - const: mcq-iag6
+      - const: mcq-iag7
+      - const: mcq-iag8
+      - const: mcq-iag9
+      - const: mcq-iag10
+      - const: mcq-iag11
+      - const: mcq-iag12
+      - const: mcq-iag13
+      - const: mcq-iag14
+      - const: mcq-iag15
+
+  power-domains:
+    maxItems: 1
+
+  reset-gpios:
+    description: Device reset GPIO (active low).
+    maxItems: 1
+
+  resets:
+    items:
+      - description: M-PHY reset.
+
+  reset-names:
+    items:
+      - const: phy
+
+  vdd-mphy-supply:
+    description: M-PHY 0.75 V supply.
+
+  vddh-mphy-supply:
+    description: M-PHY 1.2 V supply.
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - interrupts
+  - interrupt-names
+  - power-domains
+  - reset-gpios
+  - resets
+  - reset-names
+  - vdd-mphy-supply
+  - vddh-mphy-supply
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        ufs@3c400000 {
+            compatible = "google,lga-ufs";
+            reg = <0x0 0x3c400000 0x0 0x10000>,
+                  <0x0 0x3c410000 0x0 0x10000>,
+                  <0x0 0x3c700000 0x0 0xa000>;
+            reg-names = "hci", "top", "phy-sram";
+            clocks = <&hsios_ufs_ref_clk>,
+                     <&hsios_ufs_aux_clk>;
+            clock-names = "ref", "aux";
+            interrupts-extended = <&hsios_multicast_aggr_6_intr 17>,
+                                  <&gic GIC_SPI 542 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 543 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 544 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 545 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 546 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 547 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 548 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 549 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 550 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 551 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 552 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 553 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 554 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 555 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 556 IRQ_TYPE_LEVEL_HIGH 0>,
+                                  <&gic GIC_SPI 557 IRQ_TYPE_LEVEL_HIGH 0>;
+            interrupt-names = "hci",
+                              "mcq-iag0", "mcq-iag1", "mcq-iag2",
+                              "mcq-iag3", "mcq-iag4", "mcq-iag5",
+                              "mcq-iag6", "mcq-iag7", "mcq-iag8",
+                              "mcq-iag9", "mcq-iag10", "mcq-iag11",
+                              "mcq-iag12", "mcq-iag13", "mcq-iag14",
+                              "mcq-iag15";
+            pinctrl-0 = <&hsios_stby_ufs_refclk>;
+            pinctrl-names = "default";
+            power-domains = <&hsios_ufs_pd>;
+            reset-gpios = <&hsios_pinctrl 0 GPIO_ACTIVE_LOW>;
+            resets = <&hsios_ufs_phy_rst>;
+            reset-names = "phy";
+            vdd-mphy-supply = <&ldo_1s_reg>;
+            vddh-mphy-supply = <&ldo_24s_reg>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 89e33ec33fda..9bc4a17418f7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11615,6 +11615,7 @@ F:	Documentation/devicetree/bindings/clock/google,gs101-clock.yaml
 F:	Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
 F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
 F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu-intr-gen.yaml
+F:	Documentation/devicetree/bindings/ufs/google,lga-ufs.yaml
 F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
 F:	arch/arm64/boot/dts/exynos/google/
 F:	arch/arm64/boot/dts/google/

-- 
2.98.0.rc2.307.g244b56dba8-goog

