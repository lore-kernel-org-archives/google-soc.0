Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796914715;
	b=eeEbK7UvIO7wXyz0b8kujDoxfDw6mugT8WdAxrpoOKMe+QPHsTB4TL0TJpj06QIk5g+U
	 8ZTdhx/Nlsw7ZLmXBsGLqXYxWCxxtrrRqjfCf32CvkH+8etCheFmgD7W3+9wjmxiR2edA
	 MhZq2wru4SRbFqWuPvHjqNCxS9Iy1skW5FAwwjFZuQS+De+BNJ6+BLbkGVjCP/gqztZIj
	 LOCf/82V48D0EUna59hdycOhBKncYdIyp+A9FARW3iDF0RS38rUfjxrmRZYazKFFZbowb
	 0BFym1gZ0kOmT3MNgc1EML7efL8Q7aW0mo6FThW1MtlDUg1j0WcY7uZG7hku7yVT/7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914715;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nBRct1mlc4+fwABGlyZ8cjjJI+Kff3UuApaSGp27BHc=;
	b=YyBzdTawVAu4OCcOcRbS0NSEn005jqlfX+x5RuSpsM5vqOrgzUAkG+rEAy74JvM2FA0k
	 YLrWw2DEiU6keZ0j9Vw5TCUxb8jgYCsP6ZhB7t0EhVYwsD+InEJngNmuWF8pTXBf/BVYR
	 2SUift8vMcC9KZfk9mwfmKA6IkT31HCZRk7dhZtLMRJcPlbzr3jl/N1Evda3XBH/3Bo9S
	 44e7FuWqTIpFdMa8AzsKPFJUUSMhE/r4cVUWuAgQulCYkng3T9UcDzuaPtaqAZ2/sPQCy
	 SuzD/2cZOJtGM4X95Lo4/ZRpJfEoHXc1bjmLTCVfVLvFJ/o1dElEU4UsOGfjVo5VjTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ajCPhWEL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="BT9Inuh/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D4E160A260F
	for <google-soc@lists.linux.dev>; Thu, 10 Dec 2026 14:58:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D4E160A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ajCPhWEL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BT9Inuh/
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEvKeM1930520
	for <google-soc@lists.linux.dev>; Thu, 10 Dec 2026 14:58:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nBRct1mlc4+fwABGlyZ8cjjJI+Kff3UuApaSGp27BHc=; b=ajCPhWELOTQaWJyi
	AIQ+8gsBkn0llzS1H3839pJ/PZNpwG69wyJbhXdeZSGShj/OkpcB/xfC+9QYVyfy
	GqopbgtjQjGroQebPSe2s5v8Ae4XChRI9+piZTYyyGErPgshOaxx0EtET58x6zEB
	0QoDZx99DVQe6qA+/VlaL7BayQr6RE55gWmm3i0F+4cbBQG2nXjaUJyLF8sce+a8
	SG0PVXdVH3qEwWfN1H9Ok+YWRcY9jyhx5XTLOeda6KOz7vkuVbv/ywN0u97GUgen
	Fq7QSn0heXUR5uXhvuqdJtvyekrH7NukUJ/aKy4fiOEhikt8UlucHoFnPcK6U5kL
	wybALw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfxa38043-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <google-soc@lists.linux.dev>; Thu, 10 Dec 2026 14:58:33 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0558afebeso2496097b3a.3
        for <google-soc@lists.linux.dev>; Thu, 10 Dec 2026 06:58:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796914712; cv=none;
        d=google.com; s=arc-20260327;
        b=JFgKS6Znh2A6UDsBI9XHH0rlr1lAGpPtm5LomKLPvauHTqVw2kOhIURXd8LaBjpmmB
         O7tmlvaJXSlbkFAxNn78kZ8xOKQNChtQkc9br2dr83bpP/SkhNWMXoD7PicXxqh8lYc3
         HGd4cA01Lz7aJltryaEyMHWmbpgnyFasz4kyT/eGtJPXBVyUVKvdNzTXacadJ3whAXYd
         dZ3Agd6LZfjKqGPD0T8czQtd2HyYWF4fv7vQ1dnmdokQZ2Y4+SA72dI3OHHoVJCcy/AF
         1cOtPUoIHa/0cNN7WO6nPl5q6Qpt3rey8SJGnUn5RxfeLd0wL3YDXOm1jhV1/L1lt41p
         86dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nBRct1mlc4+fwABGlyZ8cjjJI+Kff3UuApaSGp27BHc=;
        fh=QszxXcuxwMPAuJDxIFdMjUBR80oacXnYuhETsE8bnno=;
        b=Mspwi5zql6eQfIHXa+pn1V+vflhoXkLfi52KoCamcu4C4tw8T7Qm2VAltxbqaDMNfJ
         B04ffQBcAQ1ZmcrE7+JZu2z+BQutsHYtdcNkGBDBoPNYvzr7Wiq9+UiGPhK41ejNEFMt
         sJVXZADQEs1JQRImOd231cpLw99IHV15JtH3lYo3dRIC8CU/gkFOBytG0d+4m1C+rp/y
         MVdtVbgq24QIzJLiApo+mV1BGqrlptY36NxHP0UAfZ00uulklfWw0P2wvJK54qFVuN+t
         M5wPKqWThFvImBUvSuZiX7t63Ye1m3SJkm6mSZ3IdZr/XenUEXJwsMKOMcAqTSmz8ImP
         lwGg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796914712; x=1797519512; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nBRct1mlc4+fwABGlyZ8cjjJI+Kff3UuApaSGp27BHc=;
        b=BT9Inuh/D3gs72lSSD8G52D/b+X4p0DRzi0baqAulIMg4VaCC6+ItlfC0Sda0qcWzw
         vLOhXG0iC8c83ltB4iI6thqV3edOe5nZiqUVLg1ZN1jJqQjzwjcDx3JaiiWedhz45tVX
         ld4wz042/DQvOtF5aBWCBPVucFSlVESFqyJBtCoBqcwJjxwU5QR7QqPgxne2X+Dxy/WD
         tlqfcvDYBJ95RYePVZGOqjyy06fVe4YKD+BXvHQ875S073hdHzKwWJISSIJ+nJP9oUuN
         fcppPtj/eh9ZwPIEv+LU1/fOde5ap9174QarSuv/2/W+z4SvU6Wo9f1WKaYZY/Ufw0o0
         xOwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914712; x=1797519512;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nBRct1mlc4+fwABGlyZ8cjjJI+Kff3UuApaSGp27BHc=;
        b=D5fzCN1o0ATrR8sge9ywpaiwRfysmZ5VPqps4otudOPBGghCe7Spju2XqXGbKpuDSq
         35JyWLXtS+lyf+ZBg8dBDOYVj0XweJ0Wrh2kCz0eQA9JYzMgpjEzCAHvi75I7dWHIUBL
         2AwPozpF1K0Fc4TpbezQT0StHKvfc6Y5ijhJVYPqeV1kDd8ufXWax9Gl/xLJ0teO8ejF
         95TkJ++QZ8jLAKbcwqy42+u0KevU6Wp0wYM6WhZLbN+UPnkdZClcjU7gJtlHVXIy2f8b
         aXkUYbysDK4DbErB1mBYBns29imsNAyoU18WdmG8tMOOwk4fjumVetDPYWvAwK8hAlOv
         I2Dw==
X-Forwarded-Encrypted: i=1; AL+hErF2jnET0Td9OfkBy/EnOr2pHzcFPjEzDjg1dMb90t8gTQQDgPgniCe+dzphrrZ1eQDlybaG86Tu3T3b@lists.linux.dev
X-Gm-Message-State: AB4q+uE2ubCbTogFMU9KhsTerWpicw0bSzmbv4q0Gm1Tg54ZC8S+y6dQ
	HuDrMgNUlRBhsIKzxYJZwysyH3fr1+muIihpKO7o3Xjfd5OYoeqhbquJYy9moEZgH4O90ZUZDbr
	HNjkkqjkTKZi6lQxQjG4o6wtm1nb2rGxqs2ZR5DAkJKyEd2yYnD1xZneIABnIIcDTvxku56Ka3t
	y9+RxUkhyI4xJOIg/iK53mU37H8vsIPfGbzug8RJE=
X-Gm-Gg: AZFdTZdnf9eTbZEx8rKU85QZ7DnBKVSvEonq/+52CVAR2a5X4UtqwSi/1X9/eFkADcg
	Z4y+fmDA4LO383xvN3XS4mC2gLvuYFrmzQrk33xvL5OlHjqi7tzNpizGe8QUmbGSYwZBJfZe5u2
	KQ7zqIf8gDtTvTPb9Eq2GbA7skRw9ezXnVK3wNo1yGEp+fLaB4OIG8TCoWeA==
X-Received: by 2002:a05:6a00:2383:b0:8e1:851a:3c97 with SMTP id d2e1a72fcca58-8e5003a27fdmr6997248b3a.46.1796914712456;
        Thu, 10 Dec 2026 06:58:32 -0800 (PST)
X-Received: by 2002:a05:6a00:2383:b0:8e1:851a:3c97 with SMTP id
 d2e1a72fcca58-8e5003a27fdmr6997211b3a.46.1796914711838; Thu, 10 Dec 2026
 06:58:31 -0800 (PST)
X-Mailing-List: google-soc@lists.linux.dev
List-Id: <google-soc.lists.linux.dev>
List-Post: <mailto:google-soc@lists.linux.dev>
List-Help: <mailto:google-soc+help@lists.linux.dev>
List-Subscribe: <mailto:google-soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:google-soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:google-soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125000349.3385325-1-briannorris@chromium.org> <20261124160343.v2.3.I42273470eab028b2ae2e128d338783b5bdcb4e55@changeid>
In-Reply-To: <20261124160343.v2.3.I42273470eab028b2ae2e128d338783b5bdcb4e55@changeid>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:58:20 +0100
X-Gm-Features: Aa3M54qMXw4shmL32EhtQ8-PBYzSJcYcrtjHE-43a0XAbyAlTssH9950dh2T_JM
Message-ID: <CAPx+jO_Pjjqu3usy1XczyvMOH-Q+tgkZZF5xfTBpxFDJsAAgiA@mail.gmail.com>
Subject: Re: [PATCH v2 3/9] pmdomain: google: Add CPM power-domain driver
To: Brian Norris <briannorris@chromium.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thomas Gleixner <tglx@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Peter Griffin <peter.griffin@linaro.org>,
        Tudor Ambarus <tudor.ambarus@linaro.org>,
        =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Radu Rendec <radu@rendec.net>,
        =?UTF-8?Q?Jakub_G=C5=82owacki?= <jglow@google.com>,
        linux-clk@vger.kernel.org, Douglas Anderson <dianders@chromium.org>,
        devicetree@vger.kernel.org, linux-pm@vger.kernel.org,
        Mariano Marciello <mmarciello@google.com>, google-soc@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfX0BFmHuoTDZqg
 RKvaFQowlEmx54rePtm62gc8YUVg3eTPDxkvwUcv/+9mB6lGVDXDrr7h5LkGA2+EqEN6OTK5qKF
 kAbwEfGYHshmFBO/yqiTg4FuiA0uXVYpb0AQZA5Q7F2TiaaEVdfwT1tTs0+Gi+bU2ECT1af07RM
 Hhi91Eq426bxP6S3QMhYX63Bb6iX07twzyonkh66RMFe1Mpt7uabNnAcoRmSuJW72GgwzOjHHwL
 XT3R8pJJ9VINppfjpRMGs3WFntlGgmc2joEABnEQS/msWf7ovbcnIlNnMtqlLsdw3FMQoF1LdVS
 ZKsTO6CqRzdhxBD/v2E5LkzeyoXHANViakUopE9LplmRz7+y7W6RAIvAbbRf9gmL9YLd+usa2pW
 XluUEMA+vXfdguGF3Uq/dVcHudEfpKfO30hr5f32YQwr9smR1aCG3IegGQ6AyT11M+nK3Ik8lyX
 Y5reiJ3IgLX1D7sukXQ==
X-Proofpoint-ORIG-GUID: xLZjo8e_2m3aUq_Uhpzexz0E2OyzlAOC
X-Proofpoint-GUID: xLZjo8e_2m3aUq_Uhpzexz0E2OyzlAOC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfX9z4Ia/0Fu81V
 coelv7RCD9/nYOglGtbw+LxzRPk1VpKOhR9oEZMfhlXiN2ZTcY4NJCU+l45Is6NAy2MYUfuuqbI
 vDHJbhqpIamYhwFLXNdPZFURGz+5Drs=
X-Authority-Analysis: v=2.4 cv=XZUcX455 c=1 sm=1 tr=0 ts=6b1abe19 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=cm27Pg_UAAAA:8 a=tD_RTJTfoGpxSQ6_fQ0A:9
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1011 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100059

On Wed, Nov 25, 2026 at 1:07=E2=80=AFAM Brian Norris <briannorris@chromium.=
org> wrote:
>
> The Central Power Manager (CPM) is a co-processor on the Google Tensor
> SoCs, as used on Pixel phones. Among other features, CPM manages most of
> the power domains on these SoCs. We talk to the CPM over a pair of
> mailboxes, and we hide many of these details beneath a
> cpm_send_message() API.
>
> Tensor SoCs consist of various regions called Subsystem Wrappers
> (SSWRP). SSWRPs and their sub-domains can be powered on and off by
> interfacing with the Local Power and Clock Manager (LPCM) associated
> with each SSWRP. Thus, the power-domain mapping tends to consist of a
> "LPCM ID" (the SSWRP) and a "subdomain ID", although the mappings are
> complicated enough we simply expose a single "power domain ID" in the
> device tree binding, and figure out the rest of the details by per-SoC
> tables.
>
> Most of the complexity in this driver is in the hardware tables, and the
> mappings between domains.
>
> Because it may be useful both for reviewers familiar with the downstream
> Linux support for these devices, or for future developers looking at
> adapting/improving/adding further features later on, it's worth noting
> some major deviations from the downstream drivers:
>
>  * Use auxiliary_bus. The whole CPM-interface structure was reworked for
>    upstream Linux, so rather than a bunch of DT nodes and platform
>    devices, most/all CPM services are simply instantiated as auxiliary
>    devices from the CPM driver, and share the same CPM DT node.
>
>  * As a corollary to the DT restructuring: we eliminate the use of
>    per-domain DT nodes. Downstream DTs would describe each power domain
>    as its own node (with #power-domain-cells =3D <0>), and a variety of
>    custom DT properties ("irq-safe", "always-on"). These are all encoded
>    in the driver's per-SoC tables instead, and devices simply use a
>    single cell (power domain ID) to refer to which domain they use.
>
>  * Use devm more heavily
>
>  * Drop 'no-auto-resume' feature. This was a Pixel optimization to avoid
>    excessive power-on latency during system resume. It required unsound
>    overrides to basic genpd functionality. I assume it should be
>    replaced by more aggressive use of direct-complete eventually.
>
>  * Drop CPM_LGA_LSIO_S_CLI_GPIO_IRQ_SAFE_ID,
>    CPM_LGA_LSIO_N_CLI_GPIO_IRQ_SAFE_ID, and
>    CPM_LGA_LSIO_E_CLI_GPIO_IRQ_SAFE_ID. They were not actually used
>    downstream.
>
>  * Drop debugfs test helpers
>
>  * Replace a downstream "GENPD_FLAG_ALWAYS_ON" (but only during system
>    suspend) feature with simply applying GENPD_FLAG_ACTIVE_WAKEUP to the
>    SSWRP_AOC domain. This domain is for an "Always On Compute" subsystem
>    on the SoC, but it also can be powered off temporarily for reset or
>    similar. Any drivers for this component should simply manage its
>    wakeup status properly, to ensure it stays "on" in the appropriate
>    system suspend states.
>
> Signed-off-by: Brian Norris <briannorris@chromium.org>
> ---
>
> Changes in v2:
>  * Move pmdomain per-SoC info from .h to .c file
>  * Remove custom pmdomain debugfs 'state' (get/set on/off) file
>  * Restructure pmdomain SoC tables for simplicity and readability
>  * adapt to cpm_* interface changes (devm_cpm_register_rx_callback(),
>    ...)
>
>  drivers/pmdomain/Kconfig                  |   1 +
>  drivers/pmdomain/Makefile                 |   1 +
>  drivers/pmdomain/google/Kconfig           |  14 +
>  drivers/pmdomain/google/Makefile          |   3 +
>  drivers/pmdomain/google/cpm-power-lga.c   | 365 +++++++++++++++++
>  drivers/pmdomain/google/cpm-power-trace.h |  80 ++++
>  drivers/pmdomain/google/cpm-power.c       | 458 ++++++++++++++++++++++
>  drivers/pmdomain/google/cpm-power.h       |  42 ++
>  8 files changed, 964 insertions(+)
>  create mode 100644 drivers/pmdomain/google/Kconfig
>  create mode 100644 drivers/pmdomain/google/Makefile
>  create mode 100644 drivers/pmdomain/google/cpm-power-lga.c
>  create mode 100644 drivers/pmdomain/google/cpm-power-trace.h
>  create mode 100644 drivers/pmdomain/google/cpm-power.c
>  create mode 100644 drivers/pmdomain/google/cpm-power.h
>
> diff --git a/drivers/pmdomain/Kconfig b/drivers/pmdomain/Kconfig
> index 5341dff669be..aeda621411df 100644
> --- a/drivers/pmdomain/Kconfig
> +++ b/drivers/pmdomain/Kconfig
> @@ -6,6 +6,7 @@ source "drivers/pmdomain/amlogic/Kconfig"
>  source "drivers/pmdomain/apple/Kconfig"
>  source "drivers/pmdomain/arm/Kconfig"
>  source "drivers/pmdomain/bcm/Kconfig"
> +source "drivers/pmdomain/google/Kconfig"
>  source "drivers/pmdomain/imx/Kconfig"
>  source "drivers/pmdomain/marvell/Kconfig"
>  source "drivers/pmdomain/mediatek/Kconfig"
> diff --git a/drivers/pmdomain/Makefile b/drivers/pmdomain/Makefile
> index d7aee13ae571..608555ba5990 100644
> --- a/drivers/pmdomain/Makefile
> +++ b/drivers/pmdomain/Makefile
> @@ -4,6 +4,7 @@ obj-y                                   +=3D amlogic/
>  obj-y                                  +=3D apple/
>  obj-y                                  +=3D arm/
>  obj-y                                  +=3D bcm/
> +obj-y                                  +=3D google/
>  obj-y                                  +=3D imx/
>  obj-y                                  +=3D marvell/
>  obj-y                                  +=3D mediatek/
> diff --git a/drivers/pmdomain/google/Kconfig b/drivers/pmdomain/google/Kc=
onfig
> new file mode 100644
> index 000000000000..e2a9bf0a7c82
> --- /dev/null
> +++ b/drivers/pmdomain/google/Kconfig
> @@ -0,0 +1,14 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +
> +config GOOGLE_CPM_POWER
> +       tristate "Google Tensor CPM power controller driver"
> +       depends on ARCH_GOOGLE || COMPILE_TEST
> +       depends on GOOGLE_CPM_MBA
> +       select PM_GENERIC_DOMAINS
> +       default ARCH_GOOGLE
> +       help
> +         This driver allows clients to power on/off power domains on Goo=
gle
> +         Tensor SoCs via the generic power domain framework. It uses SMC=
 or
> +         CPM mailbox array to request toggling the power domains.
> +
> +         Say Y or M here to support CPM power domains.
> diff --git a/drivers/pmdomain/google/Makefile b/drivers/pmdomain/google/M=
akefile
> new file mode 100644
> index 000000000000..5e6a0530122d
> --- /dev/null
> +++ b/drivers/pmdomain/google/Makefile
> @@ -0,0 +1,3 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +obj-$(CONFIG_GOOGLE_CPM_POWER) +=3D google-cpm-power.o
> +google-cpm-power-y :=3D cpm-power.o cpm-power-lga.o
> diff --git a/drivers/pmdomain/google/cpm-power-lga.c b/drivers/pmdomain/g=
oogle/cpm-power-lga.c
> new file mode 100644

[...]

> +static const struct cpm_power_domain_desc lga_pm_domains[] =3D {
> +       [PD_SSWRP_AOC] =3D {
> +               .name =3D "sswrp-aoc-pd",
> +               .type =3D CPM_PD_LPB,
> +               .lpb_id =3D LPB_ID_AOC,
> +               .flags =3D GENPD_FLAG_ACTIVE_WAKEUP,
> +               .on_at_init =3D true,
> +       },
> +       [PD_AOC_CORE] =3D {
> +               .name =3D "aoc-core-pd",
> +               .type =3D CPM_PD_LPCM,
> +               .lpcm_id =3D LPCM_GENPD_SSWRP_AOC,
> +               .subdomain_id =3D SUB_AOC_CORE,
> +               .on_at_init =3D true,
> +               .parent_id =3D PD_SSWRP_AOC,

I think it's better to model the PM domain hierarchy properly with
separate PM domains/genpds. Moreover, we have generic power domain DT
bindings to use to describe parent/childs domains, I think it would be
better to use them rather than hard coding them here.

Please see the power-domains-child-ids DT property along with the
genpd of helper function of_genpd_add_child_ids().

[...]

> diff --git a/drivers/pmdomain/google/cpm-power.c b/drivers/pmdomain/googl=
e/cpm-power.c
> new file mode 100644
> index 000000000000..e93013188aa2
> --- /dev/null
> +++ b/drivers/pmdomain/google/cpm-power.c
> @@ -0,0 +1,458 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*

[...]

Kind regards
Uffe
