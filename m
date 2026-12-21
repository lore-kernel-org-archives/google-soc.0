Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854046;
	b=wAA/2lHFcmLt+J/+31+zsFSD/i2UT5gf+3bJPTG3HFzh6zZDAbta9sJzTlINS/nX3V0y
	 MPBKk6M/qxrGcyhVAPl9YTctKjjzot0ZKzFHZlCsOoJjgmX2VAluhxfJ7GD+v2nGrDUNN
	 P8XZNToy/8l9oXGrA7XCJA5m4/TrLqWi88BfmVEV0oOFqzRW/hp4v217bwWNjVtaOQ++5
	 7e3sytcVAH1seJvxX4qrzLP1YpCjU4ifdaeSE5ykvQA3mHGXQfMV/VL7QwLef92L0Yp/x
	 9SCXRHRUEtCREJYuOzhguSIzlKLMjZ6eg1FmQYllh2RWxIidLmkBVomS9SekmQqBQ4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=MPpwUS68WeZiVUDwcdK1oDXECjyqmPxPPOqrpe1S+xI=;
	b=5p2Nh6VAlOckuEweDD9gTLhfmRizuVnqMgxbHksLdYYeQ5pCCCPPra7HpKM+iDrZMsG1
	 LxAS+i3uNh1tWGQBzFQc+iMbCf11OUuSUZOgMJF1gO2+xgwsvCq7TayaP5a+zHiEgfnJZ
	 zRTIfnTCaMFt0wXYZoktDJ1I7sxVH7ZFrBMDiXnloG/g7f7yd5KeM9Da6ZuA6eMpS3nmf
	 w9nkNjtdJu0Rv9ByeYaoUeaImUJq0jBX2Vfeecn4YBKPMzDHwt3j0F4vx+jpXp+6wAysj
	 6qPO0a/81ylB7gfvlfxYrhAgDskHl3PaRZqjkxJoa9ul9Avkb+4Nu7zQ7p6M6hnvrnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sLrEr4iV;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94AD0606A31A
	for <google-soc@lists.linux.dev>; Mon, 21 Dec 2026 11:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94AD0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sLrEr4iV
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso4756148a12.1
        for <google-soc@lists.linux.dev>; Mon, 21 Dec 2026 03:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797854044; x=1798458844; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MPpwUS68WeZiVUDwcdK1oDXECjyqmPxPPOqrpe1S+xI=;
        b=sLrEr4iV++l0587FYkhzqwNAgY6CFb+QDa9QuFVRWE4Lgp537qzP0Vb5q5rUY9F/HP
         SktHnifoJ5ljvogpPo49N/ERD+Kcn9vXwRAHUR1iMEiav8pqNUoJqUelj/BNFA4w+5gd
         JGLwmINNw5M9e0S9jB+prAH0AUgwljv76nutG1quD15YlSBs/R3mAQm0qo24AWx2RU/n
         DrsAVRA5q9igMbGD+aeAh2nyghfreHfkCnvbXMAHt8Y8w8qnCg/j2MeNwM8/N3goopX0
         p+ULXPLYLNbqjJuxrIxn0Bog1DuPvj/0/1AJ+vTPb1KZWbEFbZlTJ8capW1hBLGBkFcD
         F3Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854044; x=1798458844;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MPpwUS68WeZiVUDwcdK1oDXECjyqmPxPPOqrpe1S+xI=;
        b=AQmBUsFHvX/8FFVJoSMVL+BleYUF3Myzhda3WsBrJ66Tg5fOq6Zsyk1dcMglf7q8Kk
         QuuxE3uIdZLh6FiWSZnVjA5vsMD7sDlPEpMLA7vskjkL3mWwNUSAKZCy7Tp6Ghb/mR3m
         3KajWk2FH4zJHEdjWjpCL7E3jaof0c1wAoxEBCpVvZOV497la3Qk9RpbwAm4/OZSt4ji
         iw0Et/4vqjULxZpfrgv3L+vKHkGYdQHzsLhQxa3DK8XyCEXxu+ukgI1ghkNoK9WWZvWO
         GqkrxOO4W4oyqGN9jOlbujP/uHfr05/x89/PNKF2nEcghs72hj5SjDMKcTNSDp+o3l6p
         1H5w==
X-Forwarded-Encrypted: i=1; AL+hErFGPfS36VRFegI6iOfTo7wmJ3iQXRks+Ijd4364wWHQtvqbVcDtd/Q2EsCma6Yd1XxjAIqoszPZEG3S@lists.linux.dev
X-Gm-Message-State: AB4q+uHi5L5z6mgRqOoxYCLCWkatThxPzY301HqbzwfHOEkSaTBUefxP
	aFpQm3Je7qU4v0a9b8H4Af5j2pVM3S67clP9WckZPWJWMA3iCHC8Mw794HUL+kt0yzg=
X-Gm-Gg: AZFdTZdsdcY66hDlAeSu2cX1irLTFA8X8dR3yqId4w0x+A3VOBGjuk44EF2BjZxWiic
	m5yrz+5I9/28WmMn4+/XJxv/ufwUGE8jo61EHAYChg7emsGFuTNSvifazwVti2o3xXW+pX5zpkG
	28OMcU/4lrXnsR5zf1+VWlaBGF6hUPsO5I1nw2Dl6xLr0Z10A7DgKOgrtBrNmJzWXG2TUy2E4Gf
	oYmVW5XPWNK5xjAtFtMcuTpNouc/K1+xbEfydbGzhQAGbe4g5e7cW0Hovbi5BIrC+wnMplqQqo/
	0M0CYFovvaZQgOFJzlrtS7+YA1jdJTCxjLCBzaJSCBHOsbCgN8ufIWGsi+2psSQu03xEtcsy1lZ
	p1Q3kbOv9BCWS4636QllYnrQdhIE6HiSfGdBi0x+YJwo9eYOceSTAvtAjS2kNt4N6XtVm1wZU1W
	G5+AlKgKWKrNO8Ebo4Bfz1DTm50y+HzzazGIJmLdrUUrT4oXf06PmrNgKUYQDVCqaHvo7VX3YRO
	XcS+ac8KAOc9VgXKvRwlYe+bZ6gfjHy9sLppsJF6yQOfPwacdzQcozXHrbmmNadOpdeFyRALrGr
	lTYRpV9atVRcR/4NzsA8McOyuxhYZpAkTlJBmDU/ZBTVW+L6I4isfEEGj4H2RaORBJUjHKzMgaz
	pwiaMCWOzJM6d8cCfT4DmLPO82M/RsIxrhvlJePI3xBLXQE+hKfKp9urI+himP78=
X-Received: by 2002:a05:6402:4613:b0:6cf:673b:a590 with SMTP id 4fb4d7f45d1cf-6cf673baa6amr2315021a12.31.1797854043886;
        Mon, 21 Dec 2026 03:54:03 -0800 (PST)
Received: from petegriffin.c.googlers.com (131.44.147.34.bc.googleusercontent.com. [34.147.44.131])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce43f60b09sm1813773a12.8.2026.12.21.03.54.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:54:03 -0800 (PST)
From: Peter Griffin <peter.griffin@linaro.org>
Date: Mon, 21 Dec 2026 11:53:47 +0000
Subject: [PATCH] MAINTAINERS: Split Google Tensor SoC entry for Exynos and
 Google silicon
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
Message-Id: <20261221-tensor-maintainers-split-v1-1-c54132ed14a1@linaro.org>
X-B4-Tracking: v=1; b=H4sIAEoTKWsC/yXMQQ6CQAyF4auQrm3C1CDEqxgXA3SkRgfSDoaEc
 HcGWbzFt3j/CsYqbHAvVlD+ickYM9ylgG7w8cUofTZQSTdH5DBxtFHx6yWmPFZDmz6SsA5VE6h
 py766Qr5PykGWf/rxPG1z++YuHT3Yth2TLUs+fAAAAA==
X-Change-ID: 20261221-tensor-maintainers-split-7f58f28b0d53
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>
Cc: Brian Norris <briannorris@chromium.org>, 
 Douglas Anderson <dianders@chromium.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, google-soc@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4145;
 i=peter.griffin@linaro.org; h=from:subject:message-id;
 bh=wyP7l0/5sI2D5HNERlTse4ymbIkPVJGcYyLyVcOQOXw=;
 b=owEBbQKS/ZANAwAKAc7ouNYCNHK6AcsmYgBrKRNax/mUWSVHF5oyYy9aFjE32zTIAjuD18Rxp
 0WSQRcM8GCJAjMEAAEKAB0WIQQO/I5vVXh1DVa1SfzO6LjWAjRyugUCaykTWgAKCRDO6LjWAjRy
 ulNbEACSTeupmzE+yZ1MADTbEvBEhCrNK7Uhf6vrYwKt7iLF6COec972CrZ+y9KsrMX1qzKm055
 wuVffYUfHwkTBp3bMXUOPlODuhxZn3b+P07DHbnmNgNTdPyBpiLfvtNtrmX8jBoMgL9F7u9fxq/
 bO8geqE+z40eN6T9ikCjAA4FTRnMU/AFUdc0561cxvzd0DN7I/51Y/41ZK92xO4XPaBc6jmIlmk
 EwPM1rtCLTrzc96tk4vGjnwh2nkzyFNbojejbw5bjkDzSiSKvxC61KCsULAXInNzupYwR7HARzo
 O8HFIJFdZQ0eCx+6MyrZsNd0impu8GuLF6dZNVPYlAURhATTjVUjnn4Gb1oSMBOyT20KfYkdRSg
 BkbHXgotiW3qqn4kSkZ5qUzC7/pAV5qrQJcYXG/RWsskQnYkGjpKx2dNz2hkxdmHibGAvBh/Zi1
 NWYz2cqtSjbZXhLUHI62Lv/vvzCILJOasQsKNHIMVgCT1VRh1u0Nr8Cu49FZx6RxlNu2pw9w97c
 m4owjpH7FQCd7F88hEAzW4y9H6DGL6MkmST7PztI5p6V1n/53IDdxGHLzaoybC8Y6lBKcz4nr4I
 IHwMkAu78qRxqOikrIraBPYm+sTa5Lxl6faubo3XnWMcUgywnYvkm1lH8OlwWvzu5jsE2jXGJRN
 JLFES4BW1Pi4Udw==
X-Developer-Key: i=peter.griffin@linaro.org; a=openpgp;
 fpr=0EFC8E6F5578750D56B549FCCEE8B8D6023472BA

The first four Google Tensor SoC generations (G1-G4, such as gs101) are
derivatives of Samsung Exynos SoCs enabled via ARCH_EXYNOS, with device
trees under arch/arm64/boot/dts/exynos/google/ and patches reviewed on
linux-samsung-soc@vger.kernel.org.

Starting with Tensor G5 (Laguna / lga), Google Tensor SoCs are
Google-designed under ARCH_GOOGLE with no Samsung Exynos commonality.
Keeping both families under a single entry causes Laguna patches to be
CC'd to linux-samsung-soc@vger.kernel.org unnecessarily.

Split the entry into two sections:
- GOOGLE TENSOR (EXYNOS) SoC SUPPORT for gs101 and Exynos-based Tensor
  SoCs, keeping linux-samsung-soc@vger.kernel.org, the Pixel 6 IRC
  channel, and narrowing its keyword match to (?i:gs101).
- GOOGLE TENSOR SoC SUPPORT for Google-designed Tensor SoCs (G5+ /
  Laguna), routing patches to google-soc@lists.linux.dev instead of
  linux-samsung-soc@vger.kernel.org and adding a google,lga keyword
  match alongside [gG]oogle.?[tT]ensor.

While at it, add the previously unlisted arm/google.yaml binding to
both entries, add nvmem/google,gs101-otp.yaml to the Exynos entry, and
fix the C:/P: and F: entry ordering.

Signed-off-by: Peter Griffin <peter.griffin@linaro.org>
---
Hi folks,

Now that we have a dedicated google-soc mailing list, split out the
entries for Tensor SoCs into Exynos-based and Google-based. This is a
follow up to André's patch [1].

@Krzysztof Can you take this patch via the Samsung SoC tree?

[1] https://lore.kernel.org/lkml/20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org/
---
 MAINTAINERS | 30 ++++++++++++++++++++++--------
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 006c0f8075d1..edf82c16944c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11594,28 +11594,42 @@ S:	Maintained
 F:	Documentation/networking/device_drivers/ethernet/google/gve.rst
 F:	drivers/net/ethernet/google
 
-GOOGLE TENSOR SoC SUPPORT
+GOOGLE TENSOR (EXYNOS) SoC SUPPORT
 M:	Peter Griffin <peter.griffin@linaro.org>
 R:	André Draszik <andre.draszik@linaro.org>
 R:	Tudor Ambarus <tudor.ambarus@linaro.org>
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 L:	linux-samsung-soc@vger.kernel.org
 S:	Maintained
-P:	Documentation/process/maintainer-soc-clean-dts.rst
 C:	irc://irc.oftc.net/pixel6-kernel-dev
+P:	Documentation/process/maintainer-soc-clean-dts.rst
+F:	Documentation/devicetree/bindings/arm/google.yaml
 F:	Documentation/devicetree/bindings/clock/google,gs101-clock.yaml
-F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
+F:	Documentation/devicetree/bindings/nvmem/google,gs101-otp.yaml
 F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu-intr-gen.yaml
-F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
 F:	arch/arm64/boot/dts/exynos/google/
-F:	arch/arm64/boot/dts/google/
 F:	drivers/clk/samsung/clk-gs101.c
-F:	drivers/phy/phy-google-usb.c
-F:	drivers/soc/samsung/gs101-pmu.c
 F:	drivers/phy/samsung/phy-gs101-ufs.c
-F:	drivers/usb/dwc3/dwc3-google.c
+F:	drivers/soc/samsung/gs101-pmu.c
 F:	include/dt-bindings/clock/google,gs101*
+K:	(?i:gs101)
+
+GOOGLE TENSOR SoC SUPPORT
+M:	Peter Griffin <peter.griffin@linaro.org>
+R:	André Draszik <andre.draszik@linaro.org>
+R:	Tudor Ambarus <tudor.ambarus@linaro.org>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+L:	google-soc@lists.linux.dev
+S:	Maintained
+P:	Documentation/process/maintainer-soc-clean-dts.rst
+F:	Documentation/devicetree/bindings/arm/google.yaml
+F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
+F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
+F:	arch/arm64/boot/dts/google/
+F:	drivers/phy/phy-google-usb.c
+F:	drivers/usb/dwc3/dwc3-google.c
 K:	[gG]oogle.?[tT]ensor
+K:	google,lga
 
 GPD FAN DRIVER
 M:	Cryolitia PukNgae <cryolitia@uniontech.com>

---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261221-tensor-maintainers-split-7f58f28b0d53

Best regards,
--  
Peter Griffin <peter.griffin@linaro.org>

