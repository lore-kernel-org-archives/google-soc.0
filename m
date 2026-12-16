Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414238;
	b=fZcX4xlhxszoVDnB4ZEDd6vKMjZ7OpCUQV1qPHNj+Nn40nzt7RIHZhnu9vyi75aLuuhG
	 GVe7ugj/f0pynOZC4yzgLKXTRnLlS4UOlH8Hum7dVhol59IiAf55TZAOHhFm8nUNK1JhY
	 7i8m9KFakNUULuQnEkpmHqasygo3jXAYFn+jaCAGO+y38lIC4yilia7Hwtu82O1qbr/xR
	 fvDmlFuRHQ2TzQRQjkbkLg+2iWNy7j5ZvvzVXbrEAc7bgdq7Gp8T/CID4IXFqh5JTTpd/
	 gYngwRQcpG1G47PAI0KIDrzOcltrNdkjyH/I8mq/4y+4k2D4ImVmZ5GaTZls22fWk7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=w83MKPg0A/CKPbOuOfdFAmMIx3UrF8xXhrhiyiSpak8=;
	b=uuNSod55gBdL55BaEibO7r9cdVbCVLJf+Ysngto6k4KIAcMNvkQWJybfHoH5rrrsisYc
	 IJh79Vld8DP2XF6KM4tnzaypM7MRYu1cVb/m2gPEzjraUb/StbCFIYInGFq3LzEYklNBQ
	 W/J9NzF6FzEjb6exvDcpWwRLY+JHh/awmaCQtL9RVL6hdJ7XtgBSxH9keDp7vMbh9gxfh
	 9ybcG8cQnOciizDN23sIfstXpa8WtJWLwBUz4p8rTS3/Wa40Iq0qTJg9IOlsfirnUFlZX
	 0WD8kb3EVsrdHBjJn3nCB44NjLaRztabyxBpcbRvZMSwJkPLyq9BQhvE/IAwPGiBG0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vamshigajjela.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VnjcWhr2;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4BB606A31F
	for <google-soc@lists.linux.dev>; Wed, 16 Dec 2026 09:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C4BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vamshigajjela.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VnjcWhr2
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8520e83f715so1914669a34.2
        for <google-soc@lists.linux.dev>; Wed, 16 Dec 2026 01:43:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797414236; x=1798019036; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w83MKPg0A/CKPbOuOfdFAmMIx3UrF8xXhrhiyiSpak8=;
        b=VnjcWhr2OmKCs9BptJlzt980YQQ4mMxoy3fYX0z+F3W6vhZVquiZYqbmcsBahqNX98
         oXOwOH+F1g6fFPVPqqSG1v6O9bU6h1Kbp2cRz91Mz6xEipDoSMZWg5sGVuLcAzEM/cEt
         ooFzFT0SYlQgoMMiKK8yKSKm1OYfGr77BX+ZDAc/b5/4s3A4jhdn7pYsMy6Xu60n24AG
         3J1G1ytqHnp7b7e/kBZJyLw9j/pgr73DplsM+wt6G8jhb2hoUmJ3D7yLqSADJmoG3KWK
         hqR1gIWwwXj7+SNi5lfTastWUm41spG7S2eqQi6VUkB/AfUX2afS8FJodo9FdbO+mnM+
         hTiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414236; x=1798019036;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w83MKPg0A/CKPbOuOfdFAmMIx3UrF8xXhrhiyiSpak8=;
        b=f2QL01g7eOY9DuV1XOoywmtH919PwRJ67N0KQhoPN+EkMCkXTD49i2XKWbEFqJITVl
         U/9QjhglnLPOyAGhf9rCzvUmxpParp6F7Reofze/t7zCa49RXuiMy1uLRuK0/bOrB9N3
         4rtEef75h4B+V48dtCS/05s0zYAzpzn9eJRwvqaOk3Vral7kUHryKWSaqCivhd1kLMsS
         c9yI2+q/ShYELRNoSfUFjvaETMzqOavEqQ9Zle+PjAsTvt4KF5ClN4VT1w0SOmyeg6rB
         SCQ1BEmWUg2gyDX2x0Lthg3vRt9OD7hC5N3eWBBhVrDs8U3jw3fGOVlMRuQfjCIpCTUg
         nuGw==
X-Forwarded-Encrypted: i=1; AL+hErEGgsUxVxAoofaocp7VosBaGTc8TFQdMF/9BOnNsS3qzpOd5MLLxuPAwRRx+ABwSDYADNbk1X3W2qQO@lists.linux.dev
X-Gm-Message-State: AB4q+uHYM2BXMKnl7Ing50GcNvVVgRWqAlb+w7yJpCkeV34CxpyHWEJd
	QeJC1cMmIUEEt3XN9+FoWK11vCg1vabQ9hX1s/gvRbM79U88//WvzrDnSnlpV7O50QKwYfSAb5p
	mVTdzIm81PdoILOjx3x6Zto/E4V/7qSSySA==
X-Received: from jagi13-n2.prod.google.com ([2002:a05:6639:4d:20b0:624:42b6:ddc4])
 (user=vamshigajjela job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1e8c:b0:71a:fb0f:810b with SMTP id 006d021491bc7-71ff0dcef59mr964801eaf.29.1797414236313;
 Wed, 16 Dec 2026 01:43:56 -0800 (PST)
Date: Wed, 16 Dec 2026 15:11:41 +0530
X-Mailing-List: google-soc@lists.linux.dev
List-Id: <google-soc.lists.linux.dev>
List-Post: <mailto:google-soc@lists.linux.dev>
List-Help: <mailto:google-soc+help@lists.linux.dev>
List-Subscribe: <mailto:google-soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:google-soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:google-soc+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216094143.440240-1-vamshigajjela@google.com>
Subject: [PATCH v3 0/2] spmi: Add SmartDV SPMI controller driver and bindings
From: Vamshi Gajjela <vamshigajjela@google.com>
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Doug Anderson <dianders@chromium.org>, 
	"=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?=" <u.kleine-koenig@baylibre.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Peter Griffin <peter.griffin@linaro.org>, 
	"=?UTF-8?q?Andr=C3=A9=20Draszik?=" <andre.draszik@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Jim Wylder <jwylder@google.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	google-soc@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Vamshi Gajjela <vamshigajjela@google.com>
Content-Type: text/plain; charset="UTF-8"

This series adds Device Tree bindings and a controller driver for the
SmartDV Technologies MIPI System Power Management Interface (SPMI) master
controller.

This IP is integrated in Google Tensor SoCs starting with the G5
generation (codename: laguna, canonically written as "lga",
"google,lga-spmi") to communicate with on-board Power Management ICs
(PMICs).

The controller supports MIPI SPMI v1.0 and v2.0 non-data bus commands
(RESET, SLEEP, SHUTDOWN, WAKEUP), register read/write, extended register
read/write, and extended register read/write long transfers up to 16 bytes.

Patch 1/2 documents the Device Tree bindings for the Google LGA SmartDV
SPMI controller ("google,lga-spmi").
Patch 2/2 adds the spmi-smartdv controller driver.

Changes in v3:
- Binding (google,lga-spmi.yaml & MAINTAINERS; dropped Krzysztof's
  Reviewed-by due to schema changes for re-review):
  - Relaxed "resets" from required to optional (Tensor G5 has two
    instances of this controller IP: one exposes a reset line to the AP,
    while the other has its reset managed internally by firmware; in v2
    only the AP-reset-exposed instance was considered when marking it
    required) (Doug Anderson).
  - Added optional "interrupts" (maxItems: 1) and "power-domains"
    (maxItems: 1) properties (Doug Anderson).
  - Updated example node to an actual Tensor G5 controller address
    (spmi@3a1b0000, reg = <0x3a1b0000 0x200>) and exercised interrupts,
    clocks, resets, and power-domains in the example (Doug Anderson).
  - Added google,lga-spmi.yaml under "GOOGLE TENSOR SoC SUPPORT" in
    MAINTAINERS while keeping "SMARTDV SPMI CONTROLLER DRIVER" for this
    third-party IP (Doug Anderson).
- Driver (spmi-smartdv.c & Kconfig):
  - Scoped Kconfig with "depends on ARCH_GOOGLE || COMPILE_TEST"
    (Doug Anderson).
  - Switched reset acquisition to
    devm_reset_control_get_optional_exclusive_deasserted() (Doug Anderson).
  - Replaced hardcoded prescaler in smartdv_spmi_config with max_scl_freq
    (2.4 MHz for google,lga-spmi, defaulting to the 26 MHz controller/MIPI
    SPMI limit) and compute prescaler dynamically from clk_get_rate()
    (Doug Anderson).
  - Lowered busy-poll timeout (REQ_COMMAND_TIMEOUT_MS) from 100 ms to
    10 ms (Doug Anderson).
  - Cleared stale command/error RW1C bits in IRQ_STATUS in probe() and
    after disabling MASTER_EN on transfer timeout (Doug Anderson).
  - Added defensive transfer length bounds checks (1..16 bytes), cleared
    RD_ERR_INDEX before reads, renamed __buf to buf, used
    guard(spinlock_irqsave)(), and aligned invalid-command log messages in
    read/write/cmd paths (Doug Anderson).
  - Logged sid, opc, saddr, bc, and irq_status on timeout and dropped
    trailing period (Doug Anderson).
  - Trimmed probe-only fields from struct smartdv_spmi and dropped unused
    platform_set_drvdata() (Doug Anderson).
  - Dropped "_MASK" suffix from single-bit BIT() register field macros
    (Doug Anderson).

Changes in v2:
- Dropped v1 patch 1/3 (vendor-prefixes.yaml) since no "smartdv,*"
  compatibles or properties remain in Device Tree.
- Dropped standalone and fallback "smartdv,spmi" compatible; use only the
  SoC-specific "google,lga-spmi" compatible and renamed the binding to
  google,lga-spmi.yaml (Conor Dooley).
- Dropped all seven "smartdv,*" DT properties and moved the per-SoC
  CONTROL register parameters into of_device_id match data
  (struct smartdv_spmi_config) in spmi-smartdv.c (Conor Dooley,
  Krzysztof Kozlowski).
- Dropped "clock-frequency" and free-form clock text; made "clocks" and
  "resets" required alongside "compatible" and "reg", and switched the
  driver to devm_clk_get_enabled() and
  devm_reset_control_get_exclusive_deasserted() (Conor Dooley,
  Krzysztof Kozlowski).
- Updated company name in descriptions/Kconfig to "SmartDV Technologies"
  (Krzysztof Kozlowski).
- Removed <linux/mod_devicetable.h> include and changed sentinel to "{ }"
  in smartdv_spmi_of_match[] (Uwe Kleine-Koenig).

Link: https://lore.kernel.org/lkml/20261115180147.1208082-1-vamshigajjela@google.com/

Vamshi Gajjela (2):
  dt-bindings: spmi: Add Google LGA SPMI controller
  spmi: Add SmartDV SPMI controller driver

 .../bindings/spmi/google,lga-spmi.yaml        |  68 +++
 MAINTAINERS                                   |   8 +
 drivers/spmi/Kconfig                          |  11 +
 drivers/spmi/Makefile                         |   1 +
 drivers/spmi/spmi-smartdv.c                   | 517 ++++++++++++++++++
 5 files changed, 605 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml
 create mode 100644 drivers/spmi/spmi-smartdv.c

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog
