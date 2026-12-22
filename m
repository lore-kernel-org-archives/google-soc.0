Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970659;
	b=fEvp59ijWZOFDQHgzR4FBf3YC+KP2jo3S/6BTgD+4CzyJc12cE18gcXDp2w1ZZQgxRs0
	 bRb1Tvcx96CSjuCXTiCWkVb/GHeyAYdMRM6OjXM+bRMqUz4ax4GQ3RMsLinLnmAPQ4SDN
	 7DUFss0t23WMP68W0gP5YnTBDMR98hRU/fZAbVA8is5wU93KBiMekoCXjkWz60WX3k7Ls
	 isXGj2zb1s0MDyirPtz75JpfhAYKXubggzCSV0kylFKdD2/v/W1v7Sc5p6GDt+mYz9wYA
	 /JLSIytJC0umlKW+btVlxsb7eVRvhgGXNTvBcyZcQWQmWeT8+tqNYu8YetxM3J4EUkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970659;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vJPx+eUCUsoAggFZ/OssDrx8i9HSdl3obmrYl96tRsY=;
	b=S5Cq9fOBdpVCubNVxQIdJBq4HyLWvtjEmFjFTJBS9Z3bIAVmbuV5n18CHs0Q9RYAEE8n
	 54+szj2hg8l4G+w1ywMvYtOsu+dMWPdjgu+i3sne0gmbvjjcwcjCkNHpXOXyxG8HuVvDe
	 C/K6SDFRnLJOg4wxvPb7eEUO1sL6DIWrYakvkAkkNXPvMKTLiC4wCJNUJ42cfXXC7PgYp
	 NHS/SYp6EZ23VxK1YnYGIefIac0ACA3xlC1ExPvVPiYzo48Q36WyPOUy/SHddAJATeMv8
	 7KvGiQ5S7AZaVqdfDwfhyqpZCZ1ciUM30zKeOzUTI0Da1kyiAf7IxlrKXKzUCVnav7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrcmeZA5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D10ED606A31A
	for <google-soc@lists.linux.dev>; Tue, 22 Dec 2026 20:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrcmeZA5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 390181F000D9;
	Tue, 22 Dec 2026 20:17:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797970659;
	bh=vJPx+eUCUsoAggFZ/OssDrx8i9HSdl3obmrYl96tRsY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TrcmeZA5nF1P+mTP0Cwrxd6plUcDv+ZPVGOvjr89w9i2t2SSXlx9MOf4rzhpOWIDo
	 trmQfB6QAO8pO6u/CyOztwQye7wEO4MWiVOTeY9nyv9z5d3xpsVhSuUQEet11SaQjC
	 YXdIWpIscEqTcPI2Ur47s8ETrZwTXKsosHJOiEOesZH0brBIL6J0rvOi2UasO2iDA3
	 xUWvSwnk8PBqf8yLONfqtDRPtJsKX8y5+Xs37DoEJxD1RNcg6yWutMnlnSE2LOjKkI
	 HTEgS6VM20i4vRHNCzKGI4JSfIShvAKhNBO7zi5nOG73F5MNk/Dp3E2ABs0txd/Rpo
	 H8mFfESjJqT8w==
Message-ID: <sashiko-outbox-284917@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] phy: phy-google-usb: fix UAF on probe failure
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: google-soc@lists.linux.dev, linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222-lga-usbphy-rpm-v1-2-e94f1ea817d5@linaro.org>
References: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
 <20261222-lga-usbphy-rpm-v1-2-e94f1ea817d5@linaro.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: google-soc@lists.linux.dev
List-Id: <google-soc.lists.linux.dev>
List-Post: <mailto:google-soc@lists.linux.dev>
List-Help: <mailto:google-soc+help@lists.linux.dev>
List-Subscribe: <mailto:google-soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:google-soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:google-soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 20:17:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: probe-failure UAF and NULL deref after moving
  typec_switch_register()
--

commit 833cf4d8a4f87e38b4691e82610b77bb86b56272
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

phy: phy-google-usb: fix UAF on probe failure

This commit moves typec_switch_register() ahead of
devm_of_phy_provider_register() in google_usb_phy_probe(), registers a devm
cleanup action for the switch, and removes google_usb_phy_remove() and
gphy->sw.

> diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
> index b820b1e34ad92..102382a9bd134 100644
> --- a/drivers/phy/phy-google-usb.c
> +++ b/drivers/phy/phy-google-usb.c

[ ... ]

> @@ -606,6 +611,20 @@ static int google_usb_phy_probe(struct platform_devi=
ce *pdev)
>  	if (ret)
>  		return ret;
> =20
> +	sw_desc.fwnode =3D dev_fwnode(dev);
> +	sw_desc.drvdata =3D gphy;
> +	sw_desc.name =3D fwnode_get_name(dev_fwnode(dev));
> +	sw_desc.set =3D google_usb_set_orientation;
> +
> +	sw =3D typec_switch_register(dev, &sw_desc);
> +	if (IS_ERR(sw))
> +		return dev_err_probe(dev, PTR_ERR(sw),
> +				     "failed to register typec switch\n");
> +
> +	ret =3D devm_add_action_or_reset(dev, google_usb_phy_typec_switch_unreg=
ister, sw);
> +	if (ret)
> +		return ret;
> +
>  	phy_provider =3D devm_of_phy_provider_register(dev, google_usb_phy_xlat=
e);
>  	if (IS_ERR(phy_provider))
>  		return dev_err_probe(dev, PTR_ERR(phy_provider),

[Severity: Medium]
Does moving typec_switch_register() ahead of devm_of_phy_provider_register()
introduce the same probe-failure use-after-free on gphy for Type-C switch
consumers?

typec_switch_register() publishes sw with drvdata set to gphy before
devm_add_action_or_reset(), devm_of_phy_provider_register(), and
devm_pm_runtime_enable() run.  On failure, typec_switch_unregister() calls
device_unregister() without waiting for existing switch consumers:

CPU0                              CPU1
google_usb_phy_probe()
  typec_switch_register()
                                  fwnode_typec_switch_get()
  devm_of_phy_provider_register()
    fails
  device_unbind_cleanup()
    devres_release_all()
      typec_switch_unregister()
      kfree(gphy)
    device_set_driver(dev, NULL)
                                  typec_switch_set()
                                    google_usb_set_orientation()
                                      gphy->dev  <-- use-after-free

Any subsequent typec_switch_set() enters google_usb_set_orientation() with
a freed gphy and a destroyed phy_mutex.

When the consumer later calls typec_switch_put(), it dereferences
sw_dev->dev.parent->driver->owner after device_unbind_cleanup() cleared
dev->driver, causing a NULL pointer dereference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-lga-usbphy=
-rpm-v1-0-e94f1ea817d5@linaro.org?part=3D2
