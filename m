Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972520;
	b=b7xSyUr3wWB0kfY3mVffdV/rFRc5AWRSzaQBqM4f7DrecrrmclaijV+nX39vhF8Q/OXu
	 Kq+Sv1HamfF6ghYeOuamsketTiSsQDWUZAOptJ8Kj0SEREEnK9PxyphQ90wquWsSMsZpx
	 2/8W6tAVDGoeVvIBFlhWhVz/2ljHiEARNKGRwSdjQSmY/hb4rKjEwYx7HYivhmn5CO6ZY
	 /3m3z9e14V80Ok26xFcArERJF3ufdz8bOuBOPlqvC+PfzfHzG4qxkY3NfHbE0Ldsg0HaD
	 ky0oL4edMKJn3IQa6EGiMi7ElutHX133E4GqNmHMRJoun1cJNUQ2JPe11VaAfuxixiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=BDmSoRuhoJ61wtf9/0z70R2J3wEY4KO/NEQ5nt+9ong=;
	b=JnI1USLOKQ4v6T8e73X4DKAdZV4suI/p1UYj5vVzXfSFNLCflEbQJ9OOAv9FfBlzRf9H
	 3JKdTgN2lrE9UyXo37zlPujrpFmDxrcXmDBCwTeE5hFb8CrxLTnHMnGg4FTIv5IuQRaH9
	 GO3aTs3sw0XHHYlSD42w7npsNOLdBpFbg785EUSdtF1Ak+tcPD1KUNBZKwfl+8nohMlok
	 XEMTBoGmYeV6S70O/WBFy9UWEG1DuudBdbP+MgdVoxM3avg+KqaC7NknerdBuSTUmMg4b
	 dP+S+jo5H1v4Ko5Cd9OMu2XbvqaOQUp+b65dP6FisjP8WdfWoCVocCd9fg2+MMnpERg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TrRgFIvN;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79DA3606A334
	for <google-soc@lists.linux.dev>; Tue, 22 Dec 2026 20:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79DA3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TrRgFIvN
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eff4679153so858434f8f.2
        for <google-soc@lists.linux.dev>; Tue, 22 Dec 2026 12:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797972519; x=1798577319; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BDmSoRuhoJ61wtf9/0z70R2J3wEY4KO/NEQ5nt+9ong=;
        b=TrRgFIvNWYUw3V4yrEexewWkxNJmeRfFqj+9ccAXsfFF1CvX+utHOhmLStNb0CHNtN
         phDU47QFXxSlHXS/ZNrvL4amOmYgz0PaHJlpdvFiZOKtOCocfo3Hn5wUrMZfX/I9Kg6r
         1ivct4bBENjiuJ/a2mY17Ex94nk7KFi+VmE5bwzgqcLxRpWdl8YDYk5ZoKUKFRDV3wxB
         w+r8WX+L74ZrwmeUHtjSaJo9InGz0NlqFcQyByMPYGwO9U4TP7mMqAIoOSj0PC0LUW6S
         S9UYSYnwJyYXpX4OgpIorLZuFUK65o/j7KJ8pm+PwtWduAiapbxiai5V+fIjOShA94I8
         WHNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972519; x=1798577319;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BDmSoRuhoJ61wtf9/0z70R2J3wEY4KO/NEQ5nt+9ong=;
        b=aRVO6u0dF5Y3pONMPC8cH3FWnSnx7cRBEhID34TGY+3O7hofUryUkMHpKPuu2UxYs/
         j2I8dJ90+VDQEMxW1ERnIcRJ6MDabAwZzZB1ulsMMqnwFkPfW5kCSCgvPItVYP8Tw77i
         Euumyrdnhcq5I32fitqRwg0JSBuOP/XDwNSvA8i2Me5KcWP2iuNGuTDreYlN8xad+w0+
         8OcC53cF6QzTPqGoqa8oxW9TmuUGR24yBMu1nlWgqtFQXuPleeztahUbqHxJ98JxlgmW
         JTHptNVhPIew9TPxIwXjHp2cu37Nh1jVG93g53Ed5/CAUl4QJsli4Njvl5r3wztauBAe
         GfTg==
X-Gm-Message-State: AB4q+uEgdCcRgqS7muUlqabj84qSJqWtfB3cUumzbs9y0T8Ww5FJXpOA
	McqM8VdW8DeJJYbYi799atWuA/bU7pmjHpI2+Rv/111X91mx/kI43fZ5c5hlxnqTw8s=
X-Gm-Gg: AZFdTZflH8JhgSmKXnc6HDVum5ivOooxYB08I2xrxkMhaNp3USUr7FlM+pJQv7vF6sp
	VuVBpMr/KlbDC13ZAnAZ7Wf+zFIa1AvxMK1JLC014CCExssJlbsSDrT1TTHG14YUGL9Lc3KQHhB
	9N3fvFfSu9j1gRfi1DG2fSAI7sA0vIEJq7ILO7M70tG3fz9jdRXJTlW+nJn3TcSQa0o2oNzly5k
	a7T9P7IuNMDt2TQaKRhS9zTXvzeImkbs1xnGmtz+AbzYEBxMcGBAaXJxXEH0IDMmsGK0/ng8ps8
	nNgIIq2zF4kLp1erdikqnLXfhUOkzTdwjg6bT+iopGTym9HrDLLDLMfttWmWd8KqcLgvcl3nCms
	jqT7r0bUmeCVmLbRa0j9R5m12OcbfM8vVFyINrAiORGCrFThz3uiPGG7/U4DsD5ITalFFGF+u5z
	rpHr6lnTJAocWD3ivFofMy8OCYzva7oxBAMw01Mv9HaL+MYTdYJuaoABNrKlVEsEABsSAagJ7ci
	T+854dpYi8LisK6wHww/61Fu4cpbNAoGnD23YYh7ICNbuizJdwHF7E5mqU5zIIVzCX+p0Iu6FGS
	x97HIqVATjli2HOQeXZd7HBdB+kT9KGePUkDRcrSsCrqRkfNmasReKU=
X-Received: by 2002:a05:6000:184a:b0:4eb:ef33:8fec with SMTP id ffacd0b85a97d-4effe8c3a0amr6788204f8f.15.1797972518949;
        Tue, 22 Dec 2026 12:48:38 -0800 (PST)
Received: from draszik.lan ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea1423fsm1011714f8f.0.2026.12.22.12.48.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:48:38 -0800 (PST)
Message-ID: <5287bc44fd3ae51458197a85ebcd58985b55e743.camel@linaro.org>
Subject: Re: [PATCH 2/4] phy: phy-google-usb: fix UAF on probe failure
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: sashiko-reviews@lists.linux.dev
Cc: google-soc@lists.linux.dev, linux-phy@lists.infradead.org,
 vkoul@kernel.org, 	neil.armstrong@linaro.org, olteanv@gmail.com
Date: Tue, 22 Dec 2026 20:49:25 +0000
In-Reply-To: <sashiko-outbox-284917@kernel.org>
References: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
	 <20261222-lga-usbphy-rpm-v1-2-e94f1ea817d5@linaro.org>
	 <sashiko-outbox-284917@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: google-soc@lists.linux.dev
List-Id: <google-soc.lists.linux.dev>
List-Post: <mailto:google-soc@lists.linux.dev>
List-Help: <mailto:google-soc+help@lists.linux.dev>
List-Subscribe: <mailto:google-soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:google-soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:google-soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-22 at 20:17 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does moving typec_switch_register() ahead of devm_of_phy_provider_registe=
r()
> introduce the same probe-failure use-after-free on gphy for Type-C switch
> consumers?

Hi,

Thanks for the review.

This is a known trade-off of registering two independent providers
(typec_switch and of_phy_provider) when neither phy-core nor typec/mux
drains existing consumers on unregister: whichever is registered first
remains exposed if a subsequent step fails.

With this ordering (matching other drivers such as phy-qcom-qmp-usbc.c
and phy-rockchip-usbdp.c), the remaining post-publish failure paths
(after patch 3 also moves runtime PM setup ahead of PHY creation) are
narrowed to small GFP_KERNEL allocations in devm_add_action_or_reset()
and devm_of_phy_provider_register(), whereas typec_switch_register()
can also fail in device_add() and previously left the PHY provider
exposed.

Eliminating both windows completely would require either
consumer draining/revocation in the frameworks or custom deferral logic
in the driver.

Cheers,
Andre'
