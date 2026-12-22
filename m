Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970839;
	b=4++eY+s5dPEBZT+NhWqwSyQnJrDlKbG9l++YWj35UR6oDFQIyEPAB4aCRXKy1hXq0JSU
	 qVRTdOx6RjHg10HXYtAwCSVjALtQkaYUCqtIZ1eaHvT5oEd9qEploIQWQK3wukE6iiGs9
	 Qtaus2ZzCg3qQI7qtCouLYHi+6DxD5DDzBCXTtvCxs+kCg0G4TAAtAxe5YIMOJOVe0ROj
	 Zmc+USAA66iQ8d9ZZqZgGgqRBP14Aei1Z+0NQbCTrd0F+PWLrvn7/6f2Dh0xSeg5VxrGc
	 ZszmoN91c0LTW1f/NFxQHAFKngV9P2VvfY5I5rGf1eMg/cCtgNxFG0/06VGw/tNUfDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970839;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=whHWcRyMIcGCOY0+hzRvYlekoPliiJhEYAVb/F6YNDQ=;
	b=QKfInZsOVMT0YmlwMSvj368gijHhaIH4Qzo5m5G+TIC+TC1JfDYJRJ2tx247KYygNs4w
	 eiU2ZP0IuR66UL0LlLYSck5/ms8hqzpTJmbphvC/skN7nC3bhCLm6WNsRUb2JlfKKRzr3
	 df6TbvWhs+p9KGcCZIIABueqqjWQFHRUvmpAXksljBjxh+L3qWiKKoj+IYNT5OvWIXWiu
	 SvVrKFIREKdL71sKWqZ/fA/Vx0jWTdZrv/z/tlzZT/8ydQs9NDNL/2uAiageqJ2rjGqw3
	 e0hiqP+zz99D6LFvzwk2vKD5gsVfYQJgclF8CEffurg/ebMDwCFzDjVXwh8DwDyhEmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BC31KYJv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30DBB606A33A
	for <google-soc@lists.linux.dev>; Tue, 22 Dec 2026 20:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BC31KYJv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A5F81F000E4;
	Tue, 22 Dec 2026 20:20:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797970838;
	bh=whHWcRyMIcGCOY0+hzRvYlekoPliiJhEYAVb/F6YNDQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BC31KYJveXpKcq4/zaL7VoZGa3B0wF9aMIKoXdGYHZhWSZv3L+pfHv7ucAZXBwMN5
	 wpq9K5c+hav8X6PQgDi779PKvuoBqrnAIRLXP9jjvrld8EsS/TZT9qwCCOFTpe0ivO
	 nfy8XLEcs7I4OjaXwU8U9W+c1Ca7uZ+HiBY2jZNCGm6gkHm5mHz+drF+FWEdC1vkxc
	 FxaRbbN7Ox2z8K+K9jvKVUcQ6hcFkhk21MrsUUWUv5+lljBuKiOGgsXvjIEOinjIcu
	 aN2n+I/QxJVnwV+fNomNidxDbpyrqIjcIJhtRO3Cgw3p+88sThMs83xhYtZ0N3YjAh
	 LMm9gFZzW43Qg==
Message-ID: <sashiko-outbox-284920@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] phy: phy-google-usb: fix runtime PM enable order
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: google-soc@lists.linux.dev, linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222-lga-usbphy-rpm-v1-3-e94f1ea817d5@linaro.org>
References: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
 <20261222-lga-usbphy-rpm-v1-3-e94f1ea817d5@linaro.org>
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
Date: Tue, 22 Dec 2026 20:20:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: phy-google-usb: probe-failure UAF/MMIO race via
  typec_switch_register()
--

commit 50d6f49bb948f2fc9d0ad81273b682c7921b0bbd
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

phy: phy-google-usb: fix runtime PM enable order

This commit moves clock/reset parsing and runtime PM activation ahead of
devm_phy_create() in google_usb_phy_probe() so the child PHYs inherit runti=
me
PM from the parent and gphy->dev starts active.

> diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
> index 102382a9bd134..c28d6f080840d 100644
> --- a/drivers/phy/phy-google-usb.c
> +++ b/drivers/phy/phy-google-usb.c
> @@ -587,6 +587,19 @@ static int google_usb_phy_probe(struct platform_devi=
ce *pdev)
>  	if (!gphy->insts)
>  		return -ENOMEM;
> =20
> +	ret =3D google_usb_phy_parse_clocks(gphy);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D google_usb_phy_parse_resets(gphy);
> +	if (ret)
> +		return ret;
> +
> +	guard(pm_runtime_noresume)(dev);
> +	ret =3D devm_pm_runtime_set_active_enabled(dev);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can activating runtime PM here open a use-after-free on gphy and an unmapped
MMIO access if google_usb_phy_probe() fails after typec_switch_register()?

With fw_devlink=3Doff or fw_devlink=3Dpermissive, a concurrently probing Ty=
pe-C
consumer can look up the switch right after typec_switch_register() and call
google_usb_set_orientation().  Because gphy->dev is now already RPM_ACTIVE,
pm_runtime_get_if_active() succeeds and the callback enters set_vbus_valid(=
).

CPU0                                CPU1
google_usb_phy_probe()
  devm_pm_runtime_set_active_enabled()
  typec_switch_register()
                                    fwnode_typec_switch_get()
                                    typec_switch_set()
                                      google_usb_set_orientation()
                                        pm_runtime_get_if_active() -> 1
  devm_of_phy_provider_register()
    -> -ENOMEM
  devres_release_all()
    typec_switch_unregister()
    iounmap(usbdp_top_base)
    kfree(gphy)
                                        set_vbus_valid(gphy)
                                          <-- use-after-free / bad MMIO

typec_switch_unregister() calls device_unregister() without waiting for
existing switch holders or in-flight callbacks, so a failure in
devm_add_action_or_reset() or devm_of_phy_provider_register() unmaps
usbdp_top_base and frees gphy while google_usb_set_orientation() is running.

A subsequent typec_switch_put() by that consumer can also dereference a NULL
parent driver pointer after probe failure clears dev->driver.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-lga-usbphy=
-rpm-v1-0-e94f1ea817d5@linaro.org?part=3D3
