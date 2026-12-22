Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970129;
	b=H/2kMuxM+TPKYDCPzIRzvzYkoLTP4LozQNYY7OAMYdVS0acUne+pSQ4RBzEmG8C6nDee
	 pbinY0ZL/E489+XuID4ZemPrn/W3FNYaNeVMXnbO+MVeP3J0Lh0WNsiLY2NuPzw5WE+ss
	 XWzO5H4HIQ2ZDpVyRbwMLcuEDIKtGIG8/sxJmaUOC0nnTl0MueVOP+zrZKKo2JnEd/A3N
	 4LJM5EYdlNlEOeSn4MXcgwtteLmfUh4jfsco7c8KguBdrKdvKACqu4E/OJuyuhjv7mr19
	 5MCsj67gm9wujmljn14efaAjeLUQYvOmrRKx1uX8gdYP7LYpvZ4iZEd8SrKBZ7D8w7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=4jdVGeBu/xR5Ds3xha2IyuuFgL+u0U1+r/ltA4tbvH8=;
	b=1Y+qVws9YmB3yH+tbEffKgSU8E83u2jPuaJg6t8/imBzFImlgCIJBX6vn9ZobKSj3F3b
	 tmD1wDKkEPMDFjPXWdY2mrYzod61eCXd0Xl7ylR6A7Tg91oK6N+TA4nN9O8Sy3PEhnrAy
	 9yS9H1ZB227gSbRifQQPUiHlxvW34zZ1HxkpcWsSIEimR9oGlaGyRabNFq3wXwIKTXjWl
	 J1FUiguYhQXgSMjd8XPFNVgEFyAtl36jm72/U+qxGyjiYGxdRVz4VulLpGm5cwtwC0XLx
	 Ypf7gzDsF/LuMyRW/y1915dAHLB1rhos/+ktODM8LelkFIJxjpV9vZZPsLQWxzQe1zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YuCSacpY;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11F90606A31A
	for <google-soc@lists.linux.dev>; Tue, 22 Dec 2026 20:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11F90606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YuCSacpY
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5990c7b0cdso181245966b.3
        for <google-soc@lists.linux.dev>; Tue, 22 Dec 2026 12:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797970127; x=1798574927; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4jdVGeBu/xR5Ds3xha2IyuuFgL+u0U1+r/ltA4tbvH8=;
        b=YuCSacpYdT4t3ZxqTSKfSf9DrcEjQ1rZ+LiF/flN0zKKldb3iyK0kXVTN0rmsbkT9s
         XPeQZVZtNEsVhQqcRdob89Ay6KSqX07hS7JhXxafjARZlIzTPeJrX3EUx8T2j/lpaydP
         8Wp1By9XvcgVMvVIojJ6qTG6lVA4jtZCuG4QzxesZ0yOGyG1Tgu6Xy6teQfxYIMKbYl3
         4lSw+4+gzSCk8jjPa6YKk1FITjRA3+30vqSqiNnhRU8S+F/x7VsEsZE4I9FcDsMPkR+D
         Nu/HQvFxMTeRuMqHCezvJaZ86OdLgj1SVvhT8Vb/rL6hFO1uUNv/3WL2YNGpX8BXM2oO
         nXQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970127; x=1798574927;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4jdVGeBu/xR5Ds3xha2IyuuFgL+u0U1+r/ltA4tbvH8=;
        b=GHQV7vC4erLcD9S9vPs82wzNgD6SgLQ1R6QE/B2TVLu5DDBTh7I6eWD6uMwjmHdO29
         JIK6k28yuUh1dcuXrbHCu/5naGXEqnfQUEjvIPQdPIyGJQALOlns05X42ugDqDUgQpud
         MllvJXY/gMxXoTNc8a+tYR+36usWWfZl1g9+lGzHfu725gQhyu6fo8kPPh90gqmh51qw
         dmoxTEHiqTWDz5sBVbECHsIIb8aVpKNAVviO8/CmPcPYcqm+VHLYyCVPbQs3OvdZPrRc
         XeeMPixat2wgPCbP3JyVW22+TskNf+pBPSJE5KP5xXcyfvhvj6dVypkAogwB5wAfTAq/
         PsgA==
X-Forwarded-Encrypted: i=1; AL+hErFLGtigAfBE5fuL3wOVl1wyhDhCuKeXJIwGDNRlbVTr2VMn/Y4y6gcyPGHQFvVmIRxp9SWxuXPEdJeK@lists.linux.dev
X-Gm-Message-State: AB4q+uGoA257gpMzSlxgvWKEtG/2MDrO11kBxXMvSJkcCI1PjHY8G1y+
	/pUwrg/pTctDyECpEqrpHTecbnynSl11FPkjL6qTHZ1mEzlnMH43fLHsy1dS5+h9bnk=
X-Gm-Gg: AZFdTZdV80HrZHYsK5bfp+Fx/RxCUcP5ATOQ+mRWGsqU5C0NBPx6z3to+AvrymdSYs6
	8k6jN6zCxIYW+HddcazaHTA2pp/wJHVs6xHxhRxy16DCuZ/Qtk6Lv6DPGY7zTjQ5LB2V0HefCeI
	l/+xQq2t3+lpGWMaNgNgOYr07k/H0euPB7bw4PcOwUc94SW7XI4pM3sfEcF/vT/idCfBZQK4rNS
	+oyjCGQ/6IWB3VQiSWeSkF5Q4wb5lxQBYGBOojvKpQFbpbJQ2Dir/k2SsvqN5kZqbNGTblnDidu
	N3YW4TmZhARiM4Gw2lPxd43FR4dauhhDJ2vVCbziXUJpUyKA+Grh3zoc+CTaJjD44t+sca+fJSB
	DxAEubIzoO0UY6pRKZORLa5uqiKRp2eHUcoR/DN21hX8G3AnYK1MmCpXNaigclAHMSmOeh6p6T4
	vnifcMmxOy/VOD6J5a0gO2/V8xXgJQFZ79q2krbzdBgzKmdODv0/7+Xt073pBWYA0/zVkgTy3/V
	HdQfn+CzYUpLD8zXUODBQiiT2ImUQecuA7mwYcXXyxrcWZEmwGtD36DKPnXWLntstROExWhsWjQ
	1eIi2+dECdUhT2SMaEAIE5/CrtqQ4D7InMBPkNio4OukgZW0SkUCSrbbzqbwl2CfDFmD0/rC/YV
	5WnNNophSi043jIOzCb6ulRCUPBsNrkhf9UfVrqk=
X-Received: by 2002:a17:907:3e99:b0:c2e:6a4f:a88b with SMTP id a640c23a62f3a-c59ea4cd657mr225601466b.0.1797970127474;
        Tue, 22 Dec 2026 12:08:47 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632b6bsm273808266b.51.2026.12.22.12.08.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:08:47 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH 0/4] phy: phy-google-usb: fix module ownership and runtime
 PM lifecycle
Date: Tue, 22 Dec 2026 20:08:42 +0000
Message-Id: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAMrYKmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMj3Zz0RN3S4qSCjErdooJcXXNLI9OUVEsjC4NEcyWgpoKi1LTMCrC
 B0bEQfnFpUlZqcgnIFKXaWgCloDzUcgAAAA==
X-Change-ID: 20261222-lga-usbphy-rpm-7925de9280a7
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

Hi,

This series fixes four lifecycle bugs in the Google Tensor USB PHY
driver:

- UAF on module unload
- UAF on PHY probe-failure
- ensure PHY runtime PM works regardless of fw_devlink settings,
  runtime PM status matches the powered-on PM domain from probe attach,
  and clocks and resets are released only after devres destroys the
  child PHYs
- ensure gphy->dev cannot runtime-suspend while the PHYs remain
  initialized

Cheers,
Andre'

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
André Draszik (4):
      phy: phy-google-usb: fix UAF on module unload
      phy: phy-google-usb: fix UAF on probe failure
      phy: phy-google-usb: fix runtime PM enable order
      phy: phy-google-usb: fix premature runtime suspend

 drivers/phy/phy-google-usb.c | 78 +++++++++++++++++++++++++++++---------------
 1 file changed, 51 insertions(+), 27 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261222-lga-usbphy-rpm-7925de9280a7

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

