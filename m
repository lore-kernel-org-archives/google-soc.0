Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273152;
	b=VBJyWQRKyShe29H0sXx6hdDtCZ4jnA2He+Yv+VjckSTsSi7s5KH60pc3TUI24HBopOyC
	 wUuRAw0izBC+0aFV9yhglLP6hx5eRJSfV7W3j7kQfoEiuJ9xTI4ssh8qPH9dqbXxImDrb
	 WSK2JsLd1xSI+5DWKhH0sfF0nstNN8G7SSYs6NRO/Xtn/REbrrFn+aWAuN7z8mY9SVyrx
	 yb3c+N6F9VMfoFsAwltYDFkNlBa/AoAT0V2aSafkYmS0SWKjXwh/pPTLcMS3NPL0UnLdK
	 9a0BouXpFRk1roc4RZMRdvQtp3CSsWWEMoEto6kl9mOoA6Zznzm4guQAaeks2t6PD/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=l8Zs3tCtFwE3nJhiQhELXzc83EPx8Y7HjMQCv7eQBvE=;
	b=WRT1T5jnApvxAeJ6N1JqDSYegcGJS/fnTxEV9TOoOXDV61CV1aMU9CJDgtTDtSCivEIO
	 BHp6qPskJxmiBbJzrLoj/iqeg6zA9hSYIBbdtavHFYUuug1XqAJbs933RDgmUx9mAbYqJ
	 Fk0q6wZOmFXzbi42hIvjAjYQnBHTWqxtokuryht7m0RME/heTdt0XXZqus0oKhVLLEMgd
	 ZU47ECwPXpfdbdRTBkFX4fM25C/GND1AzVyOd9yF3tMjryPLJjYpH1kO8Z7GFVqDjR5/v
	 iNQfqwiMnscxhjYsqd605rin4HKJjIemhqlUj9RW6fM2IMtwZNRtP9Z//MyQPlB5tsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zmdiAbMO;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42AC2606A327
	for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 08:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42AC2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zmdiAbMO
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso4230907a12.1
        for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 00:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273150; x=1798877950; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=l8Zs3tCtFwE3nJhiQhELXzc83EPx8Y7HjMQCv7eQBvE=;
        b=zmdiAbMOpJeDgBtIg/dveYXZvMVDEErKdMUsfzqNSK1M94gMmg2VmJ5bAUu5lwKmwx
         p6QYZW4SZUUM5JpDAX7rB6CK33wN3xOSopWZ72WojDWKDqm8wkygto2phoEiZIvgv1uF
         9flrYyaUNjlrZO8JglNIo+oryWeso92c4HXcH9lfvWNX17QbP7yLXcPtwePoFmKesMtz
         xQLCau/AoD/FKrmTIfS07IGeiccHQMvKyrRM+zlCm4PjiT1WFwSIX7dvQfqGclu+H3su
         wFzROhl1g5KgUrCb6kvx8R7fYuOhzQ8MRjlO/ERjaQO0oCrGJ574uqOjZNLyY1//OEyP
         ce9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273150; x=1798877950;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l8Zs3tCtFwE3nJhiQhELXzc83EPx8Y7HjMQCv7eQBvE=;
        b=NCttBlrdld96rAownR1kWWjNQiVsDLD/UXTzFWIkClXZbGBpR5yXXVsL9LSvVmDme/
         H7yJ0tAjey3AqCqlrYsEapbs+R5cnpmMqMxesccL0PUqUdnQQLBFaAp5VNQJrmdAbRlN
         0elsgtmFhz47l78c3B+Q2hzs0+ergtLmFE5tnsfgJLm4Ksm6pf0tBYIu8zV+MOOlasqn
         v7x4Vz56XtIp6n+Yc/XiK1j9hOk9vLT+aZlhg2Otxiv2aZZHapJeejMqFDCMV7LNYGUR
         BqIW1pWfmqjtYB7LVKaxRANrXRLHvE6AJt7TAtFW7w/kxV2l5ctmNhWi3Quoaz7mHmpC
         wczQ==
X-Forwarded-Encrypted: i=1; AL+hErE6J2h+jp5Dcsww2fB0x4Hw4RlQ8aLWpzLDLSlADQ6jwjUVU4/7ZnA9S6lvClVxONG9FJD44HcYC4qM@lists.linux.dev
X-Gm-Message-State: AB4q+uGJor4ocTGrH1y25ElOeuHgOddBarcf5WQwjRwJYmDMkny97GiG
	xZEhW4ph6UxDRh++blFUxQR2m3o2FZu3xIrl6/WXuwAwoWf3DsxtZ3YrKJySvEJjnyY=
X-Gm-Gg: AZFdTZct9j4QbqDEIBnKAAvAjmq68lAdFgl57CXSJn/EAHZmd18bDMW0ZdoOsufEP3S
	LL8YepPI01wMU3dwFVua7hdjWYhtBM44+uHxXwRDzlu0oevpVjU0zWuI4SO3ku14i1HEzvHmPG6
	hevMNUFzjCNc5LkD4AogQxZeOaIZmKB70UORfckUAiJ/XJx6lsiRlnqpTpO9/JO0YwtO0X5Bs7w
	Nllr27VpZhRE+qAGxffLDPxNYVx430bZeXcLjQvVLpfwG6Oox10h/MDvnEtdiF8MXvQYDRhN2vx
	lEdQ38rb2Vaa4tvYtBaXbkDK56o7bZX9d+5nrK9VTvFy/Ay9GBVfPaog3wqGCMPe1/tV/UFUsvF
	RAkiYCPiQbbNc4wJH38y/IJ4dvpMXu1Aien7zXv1XtkzUveM74IJ2QsyG/waQoNJAtNTBFWeszt
	HFfE0GhVF+T7u9w2HV2hpxwDXzj7cZlG5wOeh5XcUtfhcxw7ikxF9QrVsOgHaplMVsJEu52wdV/
	ZaybYzpBl2WeQsgKD3KQ3NJhHWHWJpEWksEInbB7rGdOpK9XJpAWEeeSmSQUslRKefRRO4j4+1V
	0eDmcy42g2n4Zk0GGRZmCmTbexrlTplaGfKp/lwiCgupo3iqkAIvVG2E9K3QTmHB9KpsOiFyZjO
	l73Hlx0kLrNJLPFL5fMtS8uTBH2s5hLTJHTW75XCs
X-Received: by 2002:a05:6402:1d49:b0:6d2:5ae6:fad2 with SMTP id 4fb4d7f45d1cf-6d300745bd1mr6848786a12.35.1798273149240;
        Sat, 26 Dec 2026 00:19:09 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:08 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH 00/15] scsi: ufs: add Tensor G5 (Laguna) UFS support
Date: Sat, 26 Dec 2026 08:18:58 +0000
Message-Id: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAHN4L2sC/02OSwqDMBBArxJm3UB+GutViot8Jm2gapuolIp3b
 zCbbgbewLx5O2RMETP0ZIeEW8xxngrwCwH3MNMdafSFQTDR8jKofZovJrqGTJ0I0knJuJcCysE
 rYYifU3YbKid8r8W51CVYk5G6eRzj0hOthHWNDdxx4ZUzXetRetWE4lRad1xK4X2j4L+lJ7VES
 GpVrZgT0vMvvaqgGGrPWdD9xmE4jh/uU54s4QAAAA==
X-Change-ID: 20261202-blazer-ufs-c2f3c3301d32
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
 Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.15.2

Add DT bindings, UFS core quirks and MCQ helpers, and a DesignWare UFS
glue driver for the UFS 4.0 host controller on Google Tensor G5 (Laguna
/ Pixel 10 family).

Overview:
- Patches 1-2: extend ufs-common.yaml for per-queue interrupts and add
  the google,lga-ufs binding.
- Patch 3: fix UFSHCD_QUIRK_MCQ_BROKEN_INTR to also mask IAGES on the
  main interrupt line.
- Patches 4-9: export MCQ IAG helpers, widen hba->quirks to 64 bits, add
  quirks for IID=1, AH8/DME serialization, and AH8/SQ-abort, and add an
  mcq_set_irq_state() variant op for host-managed MCQ IRQ teardown.
- Patch 10: export and parameterize ufshcd_dwc_connection_setup().
- Patches 11-15: add the ufs-dwc-google glue driver, Auto-Hibern8,
  runtime PM, 16 per-queue wired MCQ IAG interrupts, and AH8 controller
  power gating (with M-PHY power gating left disabled).

The companion arm64 DTS patches (lga.dtsi and lga-pixel-common.dtsi) are
split into a separate series because they depend on unsubmitted Tensor
G5 platform patches (power domains, clocks, interrupt aggregators,
pinctrl, and PMIC).

Prerequisites:
- "scsi: ufs: core: fix four concurrency, clock, and MCQ abort bugs"
  https://patch.msgid.link/20261226-b4-ufs-core-fixes-v1-0-489c59519a1e@linaro.org
  (change-id: 20261223-b4-ufs-core-fixes-94f40e7d10f7:v1). This series
  is stacked on it to avoid merge conflicts in
  ufshcd_dispatch_uic_cmd() and ufshcd_mcq_sqe_search() and because
  Patch 6 (UFSHCD_QUIRK_SET_IID_TO_ONE) builds on and functionally
  needs Patch 4 (lrbp->iid in REG_SQCTI) on the abort path.

Testing:
- Boot-tested on Pixel 10 (Frankel) and Pixel 10 Pro (Blazer) with the
  companion DTS patches.
- Verified with checkpatch.pl --strict, W=1 builds, C=2 sparse, and
  dt_binding_check.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
André Draszik (15):
      scsi: ufs: dt-bindings: allow multiple interrupts
      scsi: ufs: dt-bindings: add google,lga-ufs
      scsi: ufs: core: mask MCQ IAG interrupt with quirk
      scsi: ufs: core: export MCQ IAG register helpers
      scsi: ufs: core: allow more host quirks
      scsi: ufs: core: add UFSHCD_QUIRK_SET_IID_TO_ONE
      scsi: ufs: core: add UFSHCD_QUIRK_AH8_BREAKS_DME
      scsi: ufs: core: add UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT
      scsi: ufs: core: add mcq_set_irq_state variant op
      scsi: ufs: dwc: export CPort connection setup
      scsi: ufs: dwc-google: add Tensor G5 glue driver
      scsi: ufs: dwc-google: enable Auto-Hibern8
      scsi: ufs: dwc-google: enable runtime PM
      scsi: ufs: dwc-google: enable per-queue MCQ IRQs
      scsi: ufs: dwc-google: enable AH8 controller power gating

 .../devicetree/bindings/ufs/amd,versal2-ufs.yaml   |   3 +
 .../devicetree/bindings/ufs/cdns,ufshc.yaml        |   3 +
 .../devicetree/bindings/ufs/google,lga-ufs.yaml    | 181 ++++
 .../devicetree/bindings/ufs/hisilicon,ufs.yaml     |   3 +
 .../devicetree/bindings/ufs/mediatek,ufs.yaml      |   3 +
 .../devicetree/bindings/ufs/qcom,ufs-common.yaml   |   3 +
 .../devicetree/bindings/ufs/renesas,ufs.yaml       |   3 +
 .../bindings/ufs/rockchip,rk3576-ufshc.yaml        |   3 +
 .../bindings/ufs/samsung,exynos-ufs.yaml           |   3 +
 .../devicetree/bindings/ufs/snps,tc-dwc-g210.yaml  |   3 +
 .../devicetree/bindings/ufs/sprd,ums9620-ufs.yaml  |   3 +
 .../devicetree/bindings/ufs/ufs-common.yaml        |   6 +-
 MAINTAINERS                                        |   2 +
 drivers/ufs/core/ufs-mcq.c                         |  83 +-
 drivers/ufs/core/ufshcd-priv.h                     |  14 +-
 drivers/ufs/core/ufshcd.c                          |  94 ++-
 drivers/ufs/host/Kconfig                           |  12 +
 drivers/ufs/host/Makefile                          |   1 +
 drivers/ufs/host/ufs-dwc-google.c                  | 916 +++++++++++++++++++++
 drivers/ufs/host/ufs-exynos.h                      |   2 +-
 drivers/ufs/host/ufs-qcom.h                        |   2 +-
 drivers/ufs/host/ufshcd-dwc.c                      |  54 +-
 drivers/ufs/host/ufshcd-dwc.h                      |   1 +
 drivers/ufs/host/ufshci-dwc.h                      |   5 +
 include/ufs/ufshcd.h                               | 112 ++-
 include/ufs/ufshci.h                               |   6 +
 26 files changed, 1434 insertions(+), 87 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261202-blazer-ufs-c2f3c3301d32
prerequisite-change-id: 20261223-b4-ufs-core-fixes-94f40e7d10f7:v1
prerequisite-patch-id: ef6fe4753d1b2fa3504d1ff5e25497b131c89987
prerequisite-patch-id: cad50be1b524e5b6f5c3c198529da03e76d0522d
prerequisite-patch-id: 40da0557ad83802621a48b9ecf683f6129df452a
prerequisite-patch-id: 4e0db8b7d6acbc9c9d50cb3682d2b226f3c23657

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

