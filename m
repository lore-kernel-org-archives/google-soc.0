Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883400;
	b=nFUyc42surbRPP2fDEUQBCe9GdP5tRdoVNDwLfe3jRUMwuKmXD3uOQIncEHtm/xJNJMx
	 UJnMPY+OrXhljHCuxdy2pOXep4hqmMbWSAe0gOpnJSrT2le9P554CmeW63HcFcBGGhOoy
	 kctxOnkVgdH9wVQwuEq5iYX+YPrg/2RGhc3EO0WwI+hFGG9HrIQqjOh94HBMLDYppZBr9
	 tk3W14SMNDuwaBKNDtH/VjhR0Kmvzy7is+UWjOorkEnrZJYDm2rchJYk8No1f1sseTbjX
	 07/gpla6QO2sHH5hFHyQ+UoZLl/jKVnoAzY8+tZkj67py9b4BItl42CAmenCwo80/dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=kBmZdU9047OoGgRA/0T1CckJOEk4m6eEOC1ol+iS3Ng=;
	b=v49kAnBovGIizs+DBeAkPo7AYaUg6MOblglWskoIS+730qet9vw6kB1NdJdKX/0MnuWG
	 Ir61UvrJDW0i1/OzV9Y/U3eOsSmdMcZt9dp4Y/kkrqKVgP7eSCBeIZX4QzvykOQzS6owY
	 8KFZnJRNRX+rUqIpAkSjfN6Y9q/TclT+CZpsg9/lJWhmh3NPurBFntLWpjh+7i4DZfS7C
	 IePNEz4SMK24mcZ5cJaFYYU8ilEUpXxsekk9VJp5Ta7zW/SDzbTl61E65mWwtUAOSXwPH
	 PU4tH2VuxYTnpyT1gqQ4ea9/GNFyaMmAazv7ZgFQT14UbP1kcV3Cx89WfT7mFNQdRjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=gocIT2+8;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B883F606A31A
	for <google-soc@lists.linux.dev>; Mon, 21 Dec 2026 20:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B883F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=gocIT2+8
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38ab585c86aso137905eec.0
        for <google-soc@lists.linux.dev>; Mon, 21 Dec 2026 12:03:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797883399; x=1798488199; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kBmZdU9047OoGgRA/0T1CckJOEk4m6eEOC1ol+iS3Ng=;
        b=gocIT2+8bVJHjafkWPMtbV8VvYh3qfip9/ahG+lDh3ShDFIvupCZ+e0eiufNh3zhRN
         knUCWnHQfOAUDHwcghz1Ll0AyNZFLXsPYKSqNd6BfvCnT5/HOsk7AeiqIvI/ki3DM2yn
         n+PSVcnVY47EpVbpZm4STAiBkYFiCrEDj+usI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883399; x=1798488199;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kBmZdU9047OoGgRA/0T1CckJOEk4m6eEOC1ol+iS3Ng=;
        b=VxUcBUXV8a+7cI7EDEHucYak0Egcc+TPMO0A6X9etFW5YvGeKPRzJQuXMPrUgY9KOI
         Kfa5AdqPLeYNUUv0k69OnU258mz8P4dQd7PpkKxSO6QkqsyQTkp0iNGSDQFznjnmgUkG
         PfTvvuBdUJdA9ASxwrLB4AdmbB3Z8+vIFOjjz5uxK8hKycwxlW67dbxpOhdbUixqR7I8
         B73qcFBE9g6L+wQUckbaC9S0jNz45rc/G6XmsgtZqPYFwGK0ZIbBTOnbLaku6IUmoXCy
         aB0DOC0HOf/aD+JMZgmx608tf0vK/fkY6x6IWjOO0INwnndLkvcUUdVCyJwdPUCOXGpU
         UqWQ==
X-Forwarded-Encrypted: i=1; AL+hErFCn26VWrEKVX+v/+lGSiozM9O9UqEVs1ysrOuoeAcWecLJtimhABQlWYMGrShR0IWvlbARfn8WsT5/@lists.linux.dev
X-Gm-Message-State: AB4q+uFbs43aPNhPkOBVSUs3WwoHQs6w3sSV40HYvl0fTcXwFpV49zVS
	mDm0J7Nwn0SF5+ZLGBLHYt2Tlcy/DgRgFk0e0oDJytRmZiXuweokCWMUQiHNvTmeIg==
X-Gm-Gg: AZFdTZcIsCCBvNg9bfpyXI5b3I7jY8EA1xf0Zx8UVHy5+hPWlVL7pkgUbk2fVMg4S4C
	AXc1duI63aKzkGL71rJqS5uYPwFwlzXafF5ztZcAbYKuYCbciiGTc0eCUZwHxrTPfO5Luz/ygrB
	x6lxv3JsT8V2kWsjIysAEJd8tW6Nu+MOil6mAzB8jV9l7ByL5J/ZEIk+174IjwWDg4bQzFXxExl
	57Z3gQ83xmEicR3w9zTaKRUjxrZJUihrp6Ll8mrgbnKfqkM773OcusS/5dZlOC/NnL+zswgqSRk
	qrgcvyOdEHhJp6Jtt/1ajQjbC0F8ZjOFurXzPf7XImE2dAEHthbKsQHoZ4yOn2+qBaKemLQLT42
	4OsyPsD27ZqN9dlo4Q/+eWINs9ciQ4O/it588cUfcQ7554Xmhio9jWJsRzD4TD9Gzdw5y1DRQzd
	Ile/9wK4+J6frJAUONSKUJ87ZCbg3gxUsBK4+/oe//C2PP7pzV1SPchXbvpe7ejKk2YJP/loC75
	Te2Dtq0SWtgsPzSx3VKyKt1Y+329PU4xqndnwPmfJyoQGWXzD1rBSY1A5LRywVGuZ7wGje1yOut
	iHE1tgwi8osXkIr5Uxk+QcxVy2a+teEpycGOR7XFYZTcy421Cen50nj9yUBxWJjFIa/I9/vFqer
	WYvVhiwQog9EfJw==
X-Received: by 2002:a05:7301:2f8a:b0:38a:3cd6:10ee with SMTP id 5a478bee46e88-38a99fedb33mr11324403eec.4.1797883398717;
        Mon, 21 Dec 2026 12:03:18 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:9164:bb6f:9ecf:a6e8])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38a9a338226sm26947280eec.14.2026.12.21.12.03.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 12:03:18 -0800 (PST)
Date: Mon, 21 Dec 2026 12:03:16 -0800
From: Brian Norris <briannorris@chromium.org>
To: Peter Griffin <peter.griffin@linaro.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	=?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Douglas Anderson <dianders@chromium.org>,
	Juan Yescas <jyescas@google.com>, kernel-team@android.com,
	google-soc@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS: Split Google Tensor SoC entry for Exynos
 and Google silicon
Message-ID: <aymGBFZIUk5iR_0H@google.com>
References: <20261221-tensor-maintainers-split-v1-1-c54132ed14a1@linaro.org>
X-Mailing-List: google-soc@lists.linux.dev
List-Id: <google-soc.lists.linux.dev>
List-Post: <mailto:google-soc@lists.linux.dev>
List-Help: <mailto:google-soc+help@lists.linux.dev>
List-Subscribe: <mailto:google-soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:google-soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:google-soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261221-tensor-maintainers-split-v1-1-c54132ed14a1@linaro.org>

On Mon, Dec 21, 2026 at 11:53:47AM +0000, Peter Griffin wrote:
> The first four Google Tensor SoC generations (G1-G4, such as gs101) are
> derivatives of Samsung Exynos SoCs enabled via ARCH_EXYNOS, with device
> trees under arch/arm64/boot/dts/exynos/google/ and patches reviewed on
> linux-samsung-soc@vger.kernel.org.
> 
> Starting with Tensor G5 (Laguna / lga), Google Tensor SoCs are
> Google-designed under ARCH_GOOGLE with no Samsung Exynos commonality.
> Keeping both families under a single entry causes Laguna patches to be
> CC'd to linux-samsung-soc@vger.kernel.org unnecessarily.
> 
> Split the entry into two sections:
> - GOOGLE TENSOR (EXYNOS) SoC SUPPORT for gs101 and Exynos-based Tensor
>   SoCs, keeping linux-samsung-soc@vger.kernel.org, the Pixel 6 IRC
>   channel, and narrowing its keyword match to (?i:gs101).
> - GOOGLE TENSOR SoC SUPPORT for Google-designed Tensor SoCs (G5+ /
>   Laguna), routing patches to google-soc@lists.linux.dev instead of
>   linux-samsung-soc@vger.kernel.org and adding a google,lga keyword
>   match alongside [gG]oogle.?[tT]ensor.
> 
> While at it, add the previously unlisted arm/google.yaml binding to
> both entries, add nvmem/google,gs101-otp.yaml to the Exynos entry, and
> fix the C:/P: and F: entry ordering.
> 
> Signed-off-by: Peter Griffin <peter.griffin@linaro.org>
> ---
> Hi folks,
> 
> Now that we have a dedicated google-soc mailing list, split out the
> entries for Tensor SoCs into Exynos-based and Google-based. This is a
> follow up to André's patch [1].
> 
> @Krzysztof Can you take this patch via the Samsung SoC tree?

FYI, these conflicting MAINTAINERS updates are queued in the mailbox
tree.

e7608bb0de6f dt-bindings: mailbox: Add Google Laguna MailBox Array
d672166c3fc3 mailbox: goog-mba: Introduce the goog-mba mailbox driver

Not sure if you intend to resolve such things before they hit Linus.

> [1] https://lore.kernel.org/lkml/20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org/
> ---
>  MAINTAINERS | 30 ++++++++++++++++++++++--------
>  1 file changed, 22 insertions(+), 8 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 006c0f8075d1..edf82c16944c 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -11594,28 +11594,42 @@ S:	Maintained
>  F:	Documentation/networking/device_drivers/ethernet/google/gve.rst
>  F:	drivers/net/ethernet/google
>  
> -GOOGLE TENSOR SoC SUPPORT
> +GOOGLE TENSOR (EXYNOS) SoC SUPPORT
>  M:	Peter Griffin <peter.griffin@linaro.org>
>  R:	André Draszik <andre.draszik@linaro.org>
>  R:	Tudor Ambarus <tudor.ambarus@linaro.org>
>  L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
>  L:	linux-samsung-soc@vger.kernel.org

Do we want *only* linux-samsung-soc@ here? Personally, I figured
google-soc@ would be a useful target for all Tensor patches, both Exynos
and Google silicon. (I was only concerned about the converse --
polluting linux-samsung-soc@ with non-Samsung work.)

Not a blocking concern / do whatever y'all think best.

>  S:	Maintained
> -P:	Documentation/process/maintainer-soc-clean-dts.rst
>  C:	irc://irc.oftc.net/pixel6-kernel-dev
> +P:	Documentation/process/maintainer-soc-clean-dts.rst
> +F:	Documentation/devicetree/bindings/arm/google.yaml
>  F:	Documentation/devicetree/bindings/clock/google,gs101-clock.yaml
> -F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
> +F:	Documentation/devicetree/bindings/nvmem/google,gs101-otp.yaml
>  F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu-intr-gen.yaml
> -F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
>  F:	arch/arm64/boot/dts/exynos/google/
> -F:	arch/arm64/boot/dts/google/
>  F:	drivers/clk/samsung/clk-gs101.c
> -F:	drivers/phy/phy-google-usb.c
> -F:	drivers/soc/samsung/gs101-pmu.c
>  F:	drivers/phy/samsung/phy-gs101-ufs.c
> -F:	drivers/usb/dwc3/dwc3-google.c
> +F:	drivers/soc/samsung/gs101-pmu.c
>  F:	include/dt-bindings/clock/google,gs101*
> +K:	(?i:gs101)
> +
> +GOOGLE TENSOR SoC SUPPORT
> +M:	Peter Griffin <peter.griffin@linaro.org>
> +R:	André Draszik <andre.draszik@linaro.org>
> +R:	Tudor Ambarus <tudor.ambarus@linaro.org>
> +L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
> +L:	google-soc@lists.linux.dev
> +S:	Maintained
> +P:	Documentation/process/maintainer-soc-clean-dts.rst
> +F:	Documentation/devicetree/bindings/arm/google.yaml
> +F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
> +F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
> +F:	arch/arm64/boot/dts/google/
> +F:	drivers/phy/phy-google-usb.c
> +F:	drivers/usb/dwc3/dwc3-google.c
>  K:	[gG]oogle.?[tT]ensor
> +K:	google,lga

Got a T: (tree) for this?

Brian

>  
>  GPD FAN DRIVER
>  M:	Cryolitia PukNgae <cryolitia@uniontech.com>
> 
> ---
> base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
> change-id: 20261221-tensor-maintainers-split-7f58f28b0d53
> 
> Best regards,
> --  
> Peter Griffin <peter.griffin@linaro.org>
> 
