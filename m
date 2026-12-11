Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796986534;
	b=SNo/KywEKj0wx72Uqn0GcVSD+pe6xsHxa4bf+pnpLKwOj3g5MO45L4fdSppsH6CBCZqL
	 Ru2CLV0FntGxjCQcTa5YLJ4tni4RT+zYCjWAmchyK2lz0dIt3tK0NvzydktCEPNiAifql
	 nbIfdfGxFD7zRWRuq86L0MHQS7j+SyA8yV5gIPlllY+nZ+cjAEMVqQC32ZR7KWmGPc5rq
	 VQvIyhKXkEldI2BifE6GXqlMpOTJC4KiP+jK4/XIkcDg6VDhG5fjDtYQdzqWDRAJ94eF1
	 IIQYIR85GVv188b3OaofRkMJXougDYJZpiojEkHQfKSo4G96A2h4jrayS/MGL2k7iRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986534;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RiBHLq1dAkUXoeM6NGUO8OlW8sstwZuFwbKbULixLbg=;
	b=KFpyNKdsZZ23Xnmu+M6Yjz5KdyLWokL8gaE0QlcgvBjvVzFaU86iNbd3WOh9i7y8gj5m
	 TLlxYQS5L8X9fUVrkiUKMVVNfasAP0YEIZETy7JFi3+C8+1WYipT8+5uWKcSMwfEmLGTf
	 IEVTiyjAwHCuxiJdpk7XRlaV6ZMKAxNHsiwmNO3/uJtCZ2ia5tg5+YRJYa7gLlyOe6ADp
	 8PEbwiKqTLp/2YcwOzGA7u0qiq9vzBtDOqfYf/iIKTSn9ILefnC4DIGukPrB8ktnvoDP/
	 h/Ws28BbEPBwzXUeo3V+kP5uBGotOXqicjk+yx4zMo7AGG9AkPOymR2jlKkqYAZHulQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N0m1g8F5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LjUcLcp8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8C6606A325
	for <google-soc@lists.linux.dev>; Fri, 11 Dec 2026 10:55:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C8C6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N0m1g8F5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LjUcLcp8
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pYY02956638
	for <google-soc@lists.linux.dev>; Fri, 11 Dec 2026 10:55:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RiBHLq1dAkUXoeM6NGUO8OlW8sstwZuFwbKbULixLbg=; b=N0m1g8F5phBc6nMp
	ajOP1/Gu+TB2FJOhPMBeerDMvr77s2tkkGJOYWLgZFqUN+393FewQElt9/TMgOp4
	NY8V4n64tOuKTAG4ckYV6lSk820Jh2pHdypc98Db4QZSP/w7+9gx5Fs9jQQoemts
	rJVtRTerVMgJqJlOAa20LVusqdZlVItv7sECDKREVvbgMkaRJED6tLJ42f1M2Hse
	KGaXg6FuWf45I2W5Wyx2fm7ejIm45K+LqGlXPI48x5tC8b1DOKwsbUS8jVaWoaMm
	wzps/NwNg/5Pco/0knnJY7EP/X3/FrIVpDEpfYTLgR3+d6nN+TEXEChUXQ7ODmwG
	duGAIA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw2nyp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <google-soc@lists.linux.dev>; Fri, 11 Dec 2026 10:55:32 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f3fd180b58so11587465ad.0
        for <google-soc@lists.linux.dev>; Fri, 11 Dec 2026 02:55:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796986531; cv=none;
        d=google.com; s=arc-20260327;
        b=eNUjuUEUEoAT8ZTrt4cBnK29yglc2QBHOb63KtlfJzAxLlXb8Zqt6HzFX1lvzE4z3F
         S284OEz+AbYXlwcOyns1LRnymuSoNMfMP6ku7vaRpJhASEtkESBuGbyVF8wnKDIaisuG
         OSC83CCjU9BimvkdR3QEHiWTXM2gFZlYBvDUuP2TQm571SICjlJ5LrKgTxF+u/AUbp4O
         EhPtmmBq1NFhB2e2wSeXCEUhKyxHBipsljs+2Mh8HHMb8RMBUi85pHeodMpoc3Sjy/9w
         6SiULp5LyjGjICREvG3NB7vyJO/WT85FGMQgLTCuwjKjWLavkaN7dZz7zHQ/PE064u4z
         +xCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RiBHLq1dAkUXoeM6NGUO8OlW8sstwZuFwbKbULixLbg=;
        fh=eEO+wcLglTN9J5tCLH3W8PrAIdd6KsGvVNHkB5dGGaQ=;
        b=i8dojrB8ZE3kYLL9E+WFLxV4rbQh/ncRtBc0dCdiN1hZdSJfHxGF7EokAXo/EtdBG7
         e/X7H5cX9b5I/+aUOcncNvYZV8ct5qaRJg70QSEuwn0D45GgHNVJNzgUyoKGQ5n3E202
         vVDVkQW6pQnMBL96BpIVFKaevFPE78UbsgDnb21hmWCytu8tj841rWtNQa8DtCchiiXm
         0RqfqTFtHA2valz4qwuKpikOU6tA/FCVTL162QFotIPveSWNNXszNP7wYJEmCaKbSJ0V
         MU6B1aX8Q+MW/mCPRoz3acZUdQysOCRTuz1/GtxDtBB9tBxff3CXcdPoJhUSJ/QEoTqP
         zkrw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986531; x=1797591331; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RiBHLq1dAkUXoeM6NGUO8OlW8sstwZuFwbKbULixLbg=;
        b=LjUcLcp8kuy9s+seD7hPYydk7vMk6wVzrE0HIre2+SBNWlIc1iOsttxKCOVPPqwdnf
         E8M7XOPUAnFHqJCg1z1uMXlnDSEJDwcfRQf5/kYXbTQHtigMp93N49HYXZ77mNZWpvF8
         0TEuFt0+dE5JMFGYuNTQT8deLfeWBV2azJsospLNOG06rzU5qWdYnF0fpEVdkmhCt2TM
         /068lqLa+x4yZ/KlsIZT9D7RdwJ0XOR+rsN8cBoEkkT8tFU3FujZElTKb0e4SBjzLlGl
         vz/XyQJwMugr9BSPp/fF6KkYF6bx6qnB9osb8VKRouS1HXgyTXjo6vmhTvkQmh/nWeXg
         OPJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986531; x=1797591331;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RiBHLq1dAkUXoeM6NGUO8OlW8sstwZuFwbKbULixLbg=;
        b=W6ZQOmHNI0LuR2hAC4R0T1wcq+f3/2L+r6QrxCLdCEs88hD98SFy5ao6oVlSFVRe84
         K+xptpKrrxPEaiZT2FteUYLg306nAdMch9gjgE+93nbQ7oIEKIX1KQmX8x+rIwX9sNtS
         cmYHp1c5c+4zRLJRqLwRVeyi8lYd4vJITx+4Jz8Ni9XC29QElO5bxLwMgR698/F+jfaD
         lcMouM2pUEfQyteSsDWBUGX8rvCGdGWAXTaf3+cELjaK35xgSTzid2Q18Q4XOv5OsPJA
         xYGgc4mcYMd1jgY3SUfgBA+liEgcIBHuGLs/aFaqQH80BUVUXHXkJLO6ox8dEResxzTE
         sBtQ==
X-Forwarded-Encrypted: i=1; AL+hErEp9v8NIhcc0zr1nk7Ju0iFFXgtKWizPqhxnl6SGnUxd9Ze3wy6/l/nN954YD439xakljxyJTmBj1hb@lists.linux.dev
X-Gm-Message-State: AB4q+uGhMmAFOl3oUsx6qCYsS4CLAfuxfqOjlpiw8om/Y3wNbrulfuof
	Fm5cYAvEQc5YpN7rw6vOst0/NL+uEjWr97XqtmDQCc6tAGpJgi1gKu/As41ma/6c9/NcPgL5bkZ
	33A5yaxOIYp50SxMXwHF1tChAVceRQNyfXnfUvIagw26/ZX684vAIb6VbAnurUEBNLcZLWuX8U+
	65zCG4qbFZaBRcnYWGzlW80rztA79L/+CD8TJZFK4=
X-Gm-Gg: AZFdTZefArMDSl6I9/fXGZaVw5hheypBEw+QKYDoptGmFfUUlyip2Ca4QCQ8Ymy2gQk
	16P1hArZ4Orxae1jj6hhNGX31gAAlj10N3RkuoteDzZiXCsaNyw+e/yodCjQ1NR/L8vao1C6NqM
	vFm8Wi+pD32Dw+NEINEJJbCqicpurVV2DLdF5Jm3e+tuuQzlD7jt7TPBIezocajAmdJ+5F
X-Received: by 2002:a17:902:d4c3:b0:2f0:9d08:7add with SMTP id d9443c01a7336-2f47bb1e15bmr25088805ad.58.1796986531193;
        Fri, 11 Dec 2026 02:55:31 -0800 (PST)
X-Received: by 2002:a17:902:d4c3:b0:2f0:9d08:7add with SMTP id
 d9443c01a7336-2f47bb1e15bmr25088395ad.58.1796986530657; Fri, 11 Dec 2026
 02:55:30 -0800 (PST)
X-Mailing-List: google-soc@lists.linux.dev
List-Id: <google-soc.lists.linux.dev>
List-Post: <mailto:google-soc@lists.linux.dev>
List-Help: <mailto:google-soc+help@lists.linux.dev>
List-Subscribe: <mailto:google-soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:google-soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:google-soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125000349.3385325-1-briannorris@chromium.org>
 <20261124160343.v2.3.I42273470eab028b2ae2e128d338783b5bdcb4e55@changeid>
 <CAPx+jO_Pjjqu3usy1XczyvMOH-Q+tgkZZF5xfTBpxFDJsAAgiA@mail.gmail.com> <axsFEJe0WMpfkRtH@google.com>
In-Reply-To: <axsFEJe0WMpfkRtH@google.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:55:19 +0100
X-Gm-Features: Aa3M54oLVNcUKyEZcbqrCIF-gI-kDrw8SdVkZltS2RlPe6WwkpsVnE2aMb_BOh8
Message-ID: <CAPx+jO_n4JfHynP982fyUNq32m=HFnzo-6biweDZtCnkPWqc8w@mail.gmail.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfXzVfqfeiEkyNo
 H5lRdPQizxMeOlb1963Q+o8XMc7dUoSMYAvFdwaYS8ypC/M0BLxmPYzaXR5SHV0lRC8vP03CbC7
 /uoYD2d5WNhSo72C0pH6bqFB98bVtwVB9Qp78wqQQ6B00692HOzLoTN0/g6lpzErTodMFhtBv5F
 nmtXQHkRo2+8+Mx6CiQAunran/L0qHHuBJkLtAOBqBPHLeJToFvRsFRYHbzU4Ol7uONwJTITEfB
 YcPN5nt0BgFT+vOljjNPlxXlvCMb3l1auMkH3Toe1qB1JTnhfYdSFhQOj7v0JeN5Dzk9m/T8ZL3
 R9SRr29Y5ynDkvpNcEktnzPnuhjGta5yO65f9Ya6PntPYo9utbfOiWEqFERBlrVacU4qc1odB4y
 Tcphz1Bv/GFCKv7AEK3qejU8AqG4e2xrrLG5842sLLPNl0lIUKsLPukjYAOS4yzMPpvPBzAcR3g
 G0Rkgg+xaZ4uMIcsOsQ==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bd6a4 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=cm27Pg_UAAAA:8 a=fzzUT357UHJ9MZPZUBsA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: Uui2rJX_iRfX5gomPaA6BiMgsKCtiExA
X-Proofpoint-GUID: Uui2rJX_iRfX5gomPaA6BiMgsKCtiExA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfXyh8zQxa4axUM
 RfYPMKAmHCa/s3wbaILVa116ArcYu8NqZvgtdEY2u7lgfsseJOOOhqAFNR4vyMb6JonOltCwnkU
 syNoBNUXjJH1CvuSFQYbocDoZAoPBAg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

On Thu, Dec 10, 2026 at 9:01=E2=80=AFPM Brian Norris <briannorris@chromium.=
org> wrote:
>
> Hi Ulf,
>
> On Thu, Dec 10, 2026 at 03:58:20PM +0100, Ulf Hansson wrote:
> > On Wed, Nov 25, 2026 at 1:07=E2=80=AFAM Brian Norris <briannorris@chrom=
ium.org> wrote:
> > >
> > > The Central Power Manager (CPM) is a co-processor on the Google Tenso=
r
> > > SoCs, as used on Pixel phones. Among other features, CPM manages most=
 of
> > > the power domains on these SoCs. We talk to the CPM over a pair of
> > > mailboxes, and we hide many of these details beneath a
> > > cpm_send_message() API.
> > >
> > > Tensor SoCs consist of various regions called Subsystem Wrappers
> > > (SSWRP). SSWRPs and their sub-domains can be powered on and off by
> > > interfacing with the Local Power and Clock Manager (LPCM) associated
> > > with each SSWRP. Thus, the power-domain mapping tends to consist of a
> > > "LPCM ID" (the SSWRP) and a "subdomain ID", although the mappings are
> > > complicated enough we simply expose a single "power domain ID" in the
> > > device tree binding, and figure out the rest of the details by per-So=
C
> > > tables.
> > >
> > > Most of the complexity in this driver is in the hardware tables, and =
the
> > > mappings between domains.
> > >
> > > Because it may be useful both for reviewers familiar with the downstr=
eam
> > > Linux support for these devices, or for future developers looking at
> > > adapting/improving/adding further features later on, it's worth notin=
g
> > > some major deviations from the downstream drivers:
> > >
> > >  * Use auxiliary_bus. The whole CPM-interface structure was reworked =
for
> > >    upstream Linux, so rather than a bunch of DT nodes and platform
> > >    devices, most/all CPM services are simply instantiated as auxiliar=
y
> > >    devices from the CPM driver, and share the same CPM DT node.
> > >
> > >  * As a corollary to the DT restructuring: we eliminate the use of
> > >    per-domain DT nodes. Downstream DTs would describe each power doma=
in
> > >    as its own node (with #power-domain-cells =3D <0>), and a variety =
of
> > >    custom DT properties ("irq-safe", "always-on"). These are all enco=
ded
> > >    in the driver's per-SoC tables instead, and devices simply use a
> > >    single cell (power domain ID) to refer to which domain they use.
> > >
> > >  * Use devm more heavily
> > >
> > >  * Drop 'no-auto-resume' feature. This was a Pixel optimization to av=
oid
> > >    excessive power-on latency during system resume. It required unsou=
nd
> > >    overrides to basic genpd functionality. I assume it should be
> > >    replaced by more aggressive use of direct-complete eventually.
> > >
> > >  * Drop CPM_LGA_LSIO_S_CLI_GPIO_IRQ_SAFE_ID,
> > >    CPM_LGA_LSIO_N_CLI_GPIO_IRQ_SAFE_ID, and
> > >    CPM_LGA_LSIO_E_CLI_GPIO_IRQ_SAFE_ID. They were not actually used
> > >    downstream.
> > >
> > >  * Drop debugfs test helpers
> > >
> > >  * Replace a downstream "GENPD_FLAG_ALWAYS_ON" (but only during syste=
m
> > >    suspend) feature with simply applying GENPD_FLAG_ACTIVE_WAKEUP to =
the
> > >    SSWRP_AOC domain. This domain is for an "Always On Compute" subsys=
tem
> > >    on the SoC, but it also can be powered off temporarily for reset o=
r
> > >    similar. Any drivers for this component should simply manage its
> > >    wakeup status properly, to ensure it stays "on" in the appropriate
> > >    system suspend states.
> > >
> > > Signed-off-by: Brian Norris <briannorris@chromium.org>
> > > ---
> > >
> > > Changes in v2:
> > >  * Move pmdomain per-SoC info from .h to .c file
> > >  * Remove custom pmdomain debugfs 'state' (get/set on/off) file
> > >  * Restructure pmdomain SoC tables for simplicity and readability
> > >  * adapt to cpm_* interface changes (devm_cpm_register_rx_callback(),
> > >    ...)
>
>
> > > diff --git a/drivers/pmdomain/google/cpm-power-lga.c b/drivers/pmdoma=
in/google/cpm-power-lga.c
> > > new file mode 100644
> >
> > [...]
> >
> > > +static const struct cpm_power_domain_desc lga_pm_domains[] =3D {
> > > +       [PD_SSWRP_AOC] =3D {
> > > +               .name =3D "sswrp-aoc-pd",
> > > +               .type =3D CPM_PD_LPB,
> > > +               .lpb_id =3D LPB_ID_AOC,
> > > +               .flags =3D GENPD_FLAG_ACTIVE_WAKEUP,
> > > +               .on_at_init =3D true,
> > > +       },
> > > +       [PD_AOC_CORE] =3D {
> > > +               .name =3D "aoc-core-pd",
> > > +               .type =3D CPM_PD_LPCM,
> > > +               .lpcm_id =3D LPCM_GENPD_SSWRP_AOC,
> > > +               .subdomain_id =3D SUB_AOC_CORE,
> > > +               .on_at_init =3D true,
> > > +               .parent_id =3D PD_SSWRP_AOC,
> >
> > I think it's better to model the PM domain hierarchy properly with
> > separate PM domains/genpds.
>
> To be clear, I think I'm already doing this? See how cpm-power.c
> registers all domains (pm_genpd_init()) and then for those with
> .parent_id, locates the proper parent and calls
> pm_genpd_add_subdomain().
>
> > Moreover, we have generic power domain DT
> > bindings to use to describe parent/childs domains, I think it would be
> > better to use them rather than hard coding them here.
>
> May I ask: why? It feels like this complicates things (see below), and
> I'm not sure where it really reduces hard coding or makes things more
> flexible -- we need fairly large tables of fixed per-SoC details in
> either case, but now we need to split them across DT and driver, and
> avoid any mismatches.
>
> Is the main advantage in utilizing shared registration code (at the
> expense of a more complex DT binding)?

By describing them in DT, we can allow fw_devlink to see them and all
that comes with it.

>
> > Please see the power-domains-child-ids DT property along with the
> > genpd of helper function of_genpd_add_child_ids().
>
> I'm not sure if I understand your full suggestion, so I'd like to map
> out what I'm interpreting, and see whether the implications make sense.
>
> For the DT: it currently looks like:
>
>         cpm: power-controller {
>                 compatible =3D "google,lga-cpm";
>                 #power-domain-cells =3D <1>;
>                 #clock-cells =3D <1>;
>                 ...
>                 // potentially future additions, where CPM may control
>                 // an external PMIC or other components:
>                 pmic {
>                         ...
>                         regulators { ... };
>                         ...
>                 };
>         };
>
> I think you're essentially requesting:
>
>         cpm: system-controller {
>                 compatible =3D "google,lga-cpm";
>                 #clock-cells =3D <1>;
>                 ...
>                 cpm_pd: power-controller {
>                         // does this need its own 'compatible' ?
>
>                         #power-domain-cells =3D <1>;
>                         power-domains =3D <&cpm_pd PD_SSWRP_AOC>, /* ~21 =
more entries */ ...;
>                         power-domains-child-ids =3D <PD_AOC_CORE>, /* ~21=
 more entries */ ...;
>                 };

No, this looks awkward. The node has a cyclic dependency to itself.

Instead, the "cpm: system-controller" is probably the correct place to
specify the parent domain with a #power-domain-cells =3D <1>.

Then for the child power domains, a child node in DT should be used.
Along the lines of:

cpm_pd_child: power-controller {
      #power-domain-cells =3D <1>;
      power-domains =3D <&cpm PD_SSWRP_AOC>, /* ~21 more entries */ ...;
      power-domains-child-ids =3D <PD_AOC_CORE>, /* ~21 more entries */ ...=
;
};

>
>                 // potentially future additions, where CPM may control
>                 // an external PMIC or other components:
>                 pmic {
>                         ...
>                 };
>         };
>
> Notably, this requires a new node because I do not want 'cpm' to have
> its own 'power-domains' property -- doing so would create ambiguity for
> the other functions within this multi-device (i.e., it would appear to
> be describing domains that should also attach to the clock controller,
> reset controller, irqchip, ...).

Not sure what the problem is with that. We have plenty of cases where
a device node represents a provider of multiple types (clks,
power-domain, reset, etc).

In many of those case, it also make sense to spin of an auxiliary
device/driver per provider type from the parent platform driver.
Except that it makes sense from high level point of view, it also
allows us to put the clock driver in the clock subsystem and the
power-domain driver in pmdomain subsystem, for example. You should
probably do that here as well, if it makes sense of course.

>
> Is this structure what you're looking for?
>
> If so:
>
> This adds a little complication to clock handling. CPM clocks have a
> dependency on power domains. This is easily expressed today, where
> clocks come from the same 'cpm' node and can simply look up their known
> firmware-ID -> PD-ID mapping directly on the same node. Now, they need
> to find the 'cpm_pd' subnode for this. Doable, but would require
> teaching multiple drivers to memorize the 'power-controller' subnode
> name or some similar scheme. Is this what you'd like to see?
>
> (Or alternatives that seem worse: expose each clock as its own node,
> solely to attach 'power-domains' properties to them.)
>
> For of_genpd_add_child_ids(): because these will be self-referential /
> intra-provider children, it requires that we expose PDs
> (of_genpd_add_provider_onecell()) before linking the parents properly
> (of_genpd_add_child_ids()). That seems dangerous, and a regression from
> the current driver proposal. (We could possibly special-case
> 'parent_args.np =3D=3D np', but this gets messy if you start assuming
> genpd_xlate_onecell()... If I'm going this route, I'll see if I can fix
> this.)
>
> Let me know your thoughts, and I can try to prep v3.

See above.

Kind regards
Uffe
