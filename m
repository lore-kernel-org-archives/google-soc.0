Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547476;
	b=h+yeRRXaGKCrXEu5RDyiU57lGplt9eW9/1BGwHA2+vnqLObMk395NhESY7+GxfkkfZX+
	 1wVLp6Z+juQDd3uWdpA+m/rhtav49Ng3eBUjY345ajpvjmGRNWsZLqHL2E1x233adOyeP
	 3IUATFOZUT1vlhSgdjbAa1J0ltNEjIPBMdplt3mA6aPRUXR2YZ8WcRCv8ZkXf0EWC3txi
	 XqIh7TYnBOur3gbeVBc1EGsUtr1rEXaydR5yW+sEisOLzJHknH/i1PAUO6fpRpRcQsnu3
	 /pSkLmfVGZH4wYUqd24n5GrfmxTVWaL6ZTaeaTWn/z3Io0SMxBMT55ZdbBSD1t6sjqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TU99r51yDV3m67o3kvp5T/Yn/K3ATEtVz0RrwVps6Y0=;
	b=1pSqReQ2Gcp0wxZy5lngsBOP45fLsjDm++F8BC8qipk+UYkneQVXbQ4bYSDZSq4fvQ+z
	 wlWhZ2jQGg3BNmqIDE/3ppl71Q7XWPmcA25hZqAZ5W0/aXwUb1s+evKkRhMXjmn55taEd
	 z+sWWSSeT+ke62ZAcFrUSSVxs/m6HNQx1DAchat7hH/n5CMjlHZn1kh8hou3veH6ic26x
	 MLhGsbYjUbaFCfj+RIbu7XEUNP9suFRhIQY3ITYSHOMnf9Q4GV6XilIPTahduQaF4zSp8
	 JV8OGDq3EwrSja3SV99D0Q9xAASYxtOKxm6fCnZ87X0bIE4FvfcFf8JY+F6AmLsexmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=i7nZ14TB;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 181B2606A32F
	for <google-soc@lists.linux.dev>; Thu, 17 Dec 2026 22:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 181B2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=i7nZ14TB
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c39d5028deso900397e87.1
        for <google-soc@lists.linux.dev>; Thu, 17 Dec 2026 14:44:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797547474; x=1798152274; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TU99r51yDV3m67o3kvp5T/Yn/K3ATEtVz0RrwVps6Y0=;
        b=i7nZ14TBiet2cKBlZpVV5MN6c4QjgJZfKHZwjCOWSCQXKDJTCvPpn7SyughI1Zmcis
         VPVxoONpIv2xK901fzhfyEbig00F1hc04xjhqMtxTTfcWWUZX7GHOnopmAaWH3NoJ75S
         mSDqnroozMxIrJV9v+VSkl1pDwRuRx2iMOe/Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797547474; x=1798152274;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TU99r51yDV3m67o3kvp5T/Yn/K3ATEtVz0RrwVps6Y0=;
        b=241TJmRqb70QtCeccnla/6u1tIQf/MDU7WfJz1wVyBpLjyZjlYFp8LhnpuLbldxDEd
         cuwfUPCySiArI/H4qRFuFEvqEdomrcYDK1m3YWPmFeTFox16aYUSomfwLh+ePFoIbSW4
         UjKUNQa0blLD9/Zq5TTEx/ePBTovVFZYu5AoSsOHqb1xBMZ6MWZEmAheCP/NS2uP5HVh
         Rzeu5TNzK98JZz8HrLgXgOTHf9mx2qE63kwUQPufWXnACLZhWakNq6PLvQj2gFMWN1dZ
         nko9N9RFGsRjXvhjD2yJjFL2sw48L+UX9ueQUveOp8VM9J4EN/XiCaGcc2yalZMwoRu6
         p2EA==
X-Forwarded-Encrypted: i=1; AL+hErH9I90BiZ+r/Tqi4ExyaG6Bga4n7D3sbJDIYOLwaScrbkcLShSTatx4v5qTR0ZnrnEZGuFHFthqKDm7@lists.linux.dev
X-Gm-Message-State: AB4q+uFgXjucj0/mNmjX3+pernxC2Xi2AoIMYHjouuhukRF6SuMyeLaZ
	WD912QLoHji/BRwpzJqBXmJKkIaLhPDeQ0kzTL4/L63x7zuiP0Sgr0GGA27Qab/JlgX5KDgr3dg
	ndS7oY2Vv
X-Gm-Gg: AZFdTZc1mwP1qLCLkqBIRA30i0hV6cjIkIvZsAN0UVaBgZJW5FKFmKi8oDGsaLBT+0Z
	CqnIEIJCh1HqJ5JpjRGKtqYEQuS5Nh9/6MYtKwcSxtFh6mZA0mX/inV7u/EtZzgaJOkUqUoLA2d
	4W0hW5doMalTflU6rQoPZbtDAfIawnErds9nfgpKOnOXw0O1CvMPLqHlPR0mN7rO4hWun5D7hta
	dYepXvRsUDvJS5pbwgRTRmOArZ3Kg+5Lq26b7ObFf7vlFXXtYrySLZvh3eBPF1+75gtDXqWySwP
	n4vjP+OKf27f9X3XvssRQOnf5tHIoAocNDEJm6KGPHwsvZ1Nm7+J8J2ZJQAy6peaUs1XFRKsvSN
	HP6upg8xM5IYyWAShHi9t5eIVLjKF2HlvQUSmbZkFbXWerO/d3LEhiW+ZFEuvxQsramBpIrBVqf
	YMNP2e9HFDFJBe4TrC1mltopAsUddSchl/xEv3FxVsO5CVWGVPdfLVJM7Ky131rZ/jYbrDbHnMY
	Vcv7bZcC9o258vAK6n/nO9VNC4p9tKXE+yEKRIHxep0RzZsnZTVDIvxIicoz5IomaMWXuFkQv2W
	XxMD5/x5Tavu3HQZqjTHloc2S4WFKF9IZFR1O1543ciUyxhuSAJN5E37xAt33NZwX6+Vrs8FeUl
	qrVaqWuy4EtrPf8HyAg==
X-Received: by 2002:a05:6512:695:b0:5c5:6ba8:62aa with SMTP id 2adb3069b0e04-5c56ba86541mr113880e87.59.1797547474243;
        Thu, 17 Dec 2026 14:44:34 -0800 (PST)
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com. [209.85.208.182])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043e108sm2026020e87.77.2026.12.17.14.44.34
        for <google-soc@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:44:34 -0800 (PST)
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b035644debso12623131fa.3
        for <google-soc@lists.linux.dev>; Thu, 17 Dec 2026 14:44:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFKGASU7zmOAJB+Z5HLm1gpELYX4V1Uocd6ENaSPY33sjHIr/2i30m93rYtQ5bnVSREtKwzGkBdQtaT@lists.linux.dev
X-Received: by 2002:a5d:5d85:0:b0:4e5:1d33:66b7 with SMTP id
 ffacd0b85a97d-4ec1d6a4e11mr5463947f8f.34.1797547047902; Thu, 17 Dec 2026
 14:37:27 -0800 (PST)
X-Mailing-List: google-soc@lists.linux.dev
List-Id: <google-soc.lists.linux.dev>
List-Post: <mailto:google-soc@lists.linux.dev>
List-Help: <mailto:google-soc+help@lists.linux.dev>
List-Subscribe: <mailto:google-soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:google-soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:google-soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216094143.440240-1-vamshigajjela@google.com> <20261216094143.440240-3-vamshigajjela@google.com>
In-Reply-To: <20261216094143.440240-3-vamshigajjela@google.com>
From: Doug Anderson <dianders@chromium.org>
Date: Thu, 17 Dec 2026 14:37:16 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WkVrrvjX75=jTzdaJ97e1vWkUA4OGmvn9zqR+ta-wBoQ@mail.gmail.com>
X-Gm-Features: Aa3M54pwS210mVn7LuxwH9GpibhCGCosc_IatCT_rGHbDfjZjIDOY6ZnPR-6GMg
Message-ID: <CAD=FV=WkVrrvjX75=jTzdaJ97e1vWkUA4OGmvn9zqR+ta-wBoQ@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] spmi: Add SmartDV SPMI controller driver
To: Vamshi Gajjela <vamshigajjela@google.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Peter Griffin <peter.griffin@linaro.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Jim Wylder <jwylder@google.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, google-soc@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Dec 16, 2026 at 1:44=E2=80=AFAM Vamshi Gajjela <vamshigajjela@googl=
e.com> wrote:
>
> +static void smartdv_spmi_read_err_status_dump(struct smartdv_spmi *sdrv)
> +{
> +       dev_dbg(sdrv->dev, "No response frame & parity error: %#x\n",
> +               smartdv_spmi_readl(sdrv, REQ_RD_STATUS));
> +       dev_dbg(sdrv->dev, "Read data frame error: %#x\n",
> +               smartdv_spmi_readl(sdrv, RD_ERR_INDEX));

It feels weird that the above two calls are dev_dbg(). Presuambly this
can't be some expected/common error since the only time it's called is
right after you've already made a dev_err() call. Should you promote
those to dev_err() to match?


> +static void smartdv_spmi_read_req_data(struct smartdv_spmi *sdrv, u8 *bu=
f, size_t bc)
> +{
> +       u32 addr =3D REQ_DATA0;
> +       size_t len;
> +       u32 reg;
> +
> +       while (bc) {
> +               len =3D min(bc, sizeof(reg));
> +               reg =3D smartdv_spmi_readl(sdrv, addr);
> +               memcpy(buf, &reg, len);
> +               buf +=3D len;
> +               bc -=3D len;
> +               addr +=3D sizeof(reg);
> +       }
> +}

Officially, the above is broken on big-endian, even if it'll probably
won't ever run on big-endian. I think it's slightly better as:

    __le32 reg;

    len =3D min(bc, sizeof(reg));
    reg =3D cpu_to_le32(smartdv_spmi_readl(sdrv, addr));
    memcpy(buf, &reg, len);


> +static void smartdv_spmi_write_req_data(struct smartdv_spmi *sdrv, const=
 u8 *buf, size_t bc)
> +{
> +       u32 addr =3D REQ_DATA0;
> +       size_t len;
> +       u32 data;
> +
> +       while (bc) {
> +               data =3D 0;
> +               len =3D min(bc, sizeof(data));
> +               memcpy(&data, buf, len);
> +               smartdv_spmi_writel(sdrv, addr, data);
> +               buf +=3D len;
> +               bc -=3D len;
> +               addr +=3D sizeof(data);
> +       }
> +}

Similar to the read function, the above is slightly better as:

    __le32 data =3D 0;

    len =3D min(bc, sizeof(data));
    memcpy(&data, buf, len);
    smartdv_spmi_writel(sdrv, addr, le32_to_cpu(data));


> +static int smartdv_spmi_build_ctrl_reg(struct device *dev,
> +                                      const struct smartdv_spmi_config *=
cfg,
> +                                      unsigned long clk_freq, u32 *ctrl_=
reg)
> +{
> +       u32 max_scl =3D cfg->max_scl_freq ?: SMARTDV_SPMI_MAX_SCL_FREQ;
> +       u32 prescaler =3D 0;
> +
> +       if (max_scl < SMARTDV_SPMI_MIN_SCL_FREQ || max_scl > SMARTDV_SPMI=
_MAX_SCL_FREQ)
> +               return dev_err_probe(dev, -EINVAL,
> +                                    "max_scl_freq %u Hz out of range\n",=
 max_scl);
> +
> +       if (clk_freq < SMARTDV_SPMI_MIN_SCL_FREQ)
> +               return dev_err_probe(dev, -EINVAL,
> +                                    "i_clk rate %lu Hz below minimum SCL=
 %lu Hz\n",
> +                                    clk_freq, SMARTDV_SPMI_MIN_SCL_FREQ)=
;
> +
> +       if (clk_freq > max_scl) {
> +               u64 div =3D DIV_ROUND_UP_ULL(clk_freq, 2U * max_scl);
> +
> +               if (div > FIELD_MAX(SPMI_CONTROL_PRESCALER_MASK))
> +                       return dev_err_probe(dev, -EINVAL,
> +                                            "i_clk rate %lu Hz too high =
for max SCL %u Hz\n",
> +                                            clk_freq, max_scl);
> +               prescaler =3D div;
> +       }
> +
> +       *ctrl_reg =3D FIELD_PREP(SPMI_CONTROL_VERSION_MASK, cfg->spmi_ver=
sion) |
> +                   FIELD_PREP(SPMI_CONTROL_PRESCALER_MASK, prescaler);

FWIW, the fact that we're jamming a "spmi_version" into the hardware
based on a "compatible" string feels really odd to me.

I did a little bit of research here, and it sounds like:
* The controller actually supports talking in both "v1" and "v2" mode,
which is why we program this.
* Whether we're talking in v1 or v2 depends on what else is sitting on
the bus. This is more of a "board-level" decision. Thus, it doesn't
_truly_ fit something decided based on compatible.
* I guess you had a property for this in v1 but you were asked to remove it=
.

Realistically, nobody will ever use "v1" here. I would say it's
slightly better to simply hardcode the "v2" protocol here and take it
out of the "smartdv_spmi_config". If someone ever comes back and has a
reason to use the "v1" protocol, we can evaluate what to do then.


Probably nothing I've said warrants a v4 spin?

I am nowhere near an SPMI expert (this is the first SPMI driver I've
ever looked at) and I haven't manually compared the driver to the
downstream driver or datasheets. However, the driver looks clean and
well-written and I can't spot anything wrong with it. I've also run
this through some amount of AI review and it is similarly happy. I'm
happy enough with:

Reviewed-by: Douglas Anderson <dianders@chromium.org>
