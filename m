Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273162;
	b=NOb4KRHRLUC6wBmzc9HaKApjc7/xEL2WglMDybZKR0KWvN996lq7kVhnb8tPn85F90je
	 ibagNSh1KZwEsNejnGbP4gRS4Hn2mlOEMkDQ9dYfUFoUivVdK08BoeuOGbMAzxtBGRReK
	 Si4EyfuxuvujGtO3MxIXxki3XdN734rlJbsamC/jC2MWsN9BnY9OyVK7liAOvaBq3UF6u
	 pYuBs/pRolNb7BBRtyIrEK8kN+GhUWejXbAeSH8l5nypR+d64+aKTSvh6TUPmOsbUnuas
	 SLa1ZoioLzNlfuNkmFcj0xxAaqt99MlM4f3OVOF0VcreCIV7YssENjZXqW66f89ZedQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=BCWPl49qFYcW0Md2E1C99ScZMMqlVL0gkw4NJkfFkng=;
	b=zcKhjL0HzWye2mFMSn6klIIQwDhXe4xE96T9hyhwTnIspacKdUxBE5tQmN7OgPVIlIk7
	 FKF5rVlRgixDdiW4hR6TbXNx3wuLSEXo+qbnKCmkhUGpnzRF5Jp05yyw3XFAMXm1CU8Jj
	 mAbn7TQO1ZtwOOLgTa6XsgoDuT5TPjSWz4y0vcyD6XktRbCACZ2YmcBjuToO5AW/mzZDl
	 fn3etSbx/lN5pzWU4nbnWsWbXUe0zEwVrVQ5HuivVj8PsTzzGVfnIC+BR2NdUZKEcjuzG
	 lL//PjWYo855BRBrs3NSN1/Q1gWMAy8wxdoZ8mOyFxFwrACZPekCvntmodrtLi4D3JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EQG3yY3e;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCB27606A32D
	for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 08:19:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCB27606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EQG3yY3e
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so4920751a12.0
        for <google-soc@lists.linux.dev>; Sat, 26 Dec 2026 00:19:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273160; x=1798877960; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BCWPl49qFYcW0Md2E1C99ScZMMqlVL0gkw4NJkfFkng=;
        b=EQG3yY3eH89gRU6E4q7MkVe5/ImDSWZC8Wo0LhGzHoGfWPMzRK1+SQ4kL1xU5BlozF
         l5wI9mAoTVySDOLmbJI4eYoqzlIc3Qv0nIGuy4L2PRqzga6iir2yGCmajM1iBLjmfOTZ
         QuGA7kX02KnDeOcl0zDov3qU+1X7jZbc7+hX2cFZtD8e8S1nNZ4K9dnWxPx05x8Jjj+Y
         tnykNNcEszNW241/ljJ+q+keZtZ5icDmqZAy1wTX5jiD2WDUyzFwkW5hrfdW97U0S+0g
         k38D2Uw2ZQpK+qyt117ovfId6XhiwO1fBenFRW0jFteiK6Gwau4OzJpu5OtQNaYqclB/
         ACcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273160; x=1798877960;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BCWPl49qFYcW0Md2E1C99ScZMMqlVL0gkw4NJkfFkng=;
        b=B3na4N15oDZqfcx3kf0HHO4SIlJ8yhzV2JAmB1OroBVVvaaYxp4wWasxkWgFVQN489
         XawGnFBKgvOa33Jxt9pqPGcyJBDqTZbyjECyvV83r+LspH91hsq8TBS6giUmDuTr2x6B
         a1bJlQSIuETuqitHGlNdO6ROgWqq4h7c6Uj+A9ijzkLOS2DGXXZ75SJFiBN6asyY4y0Y
         JFMxp9E/NSzGik17rCkZU/Mb8/w/KMmXc8l6nmdh64OpZxVuAN4NN4NyZWyKFpa7omTz
         J8+hBLngctk4spNfotU5Mo5GH1D3Ol/MvXTWzlS35ovXCd8wD9R7kwza67o9uubdVZst
         E5Vw==
X-Forwarded-Encrypted: i=1; AL+hErH+A1vPulEOOF1gtTtVm7kTL3WAT+8xHnyT1OYRXGJT1q37T2xGLF4kvfzJYyN5UruapY26pkep1Uqg@lists.linux.dev
X-Gm-Message-State: AB4q+uGVUyngspru/t4ecJKX1J7VOonSim+r9/Ubpbp11KF+kJq+Eq+u
	Qf4WRU3lga9I4693LSUN8hbqa5i1OimQpKk0prgYbGPcsOGsHhFXGCXvlIKyk7Bkth0=
X-Gm-Gg: AZFdTZf4Mdz2fUWuOR4kdViyBUOK9m1moaAqBBOpBFz4jezGW6awnYbYX3+ef5MNF7s
	Bmj3ZO8Dun7Z8/W2PmbvdkIm+2AhGOh2sheJKRK/Z1d661sPJC7I10ecpLJz8gN5QHhBsXKIlih
	L1x0pNX+dda1Seb1c55AxnrbWPBrRNTCp/OSiy0CJl+JOwJu64VoXAS4XcHizA7u4a8oK2p8PxJ
	YJ/Vp2IPq0AhzLVC50qddMjEpbSI3F7QGMddPsRAKdm1IGgiTDVSN+7nfUqG4eYZlm/Cx+EI1i0
	NIoJqO7HZv8ymuAdfWADJHzTW9G0ggovclsvR0NSXIZbxdE6XasaHr+4GF+S3Oig5nmSNJLrH/t
	6vLQfB9ZF6Yjtu58616woN1zamdpXSkO1Xt0/sCXzmIgI/Bk57IBaRh+G+UZPKlEgUdppogU3jq
	MRakG+G4AMHm1bkS9zyn3wllqEUb+PSfJH77nUg56irz0u26EQJ5jiApRdGwhGKSrzO4ljbT1mf
	9IWNhfuN3jOmf9LhmSUz7Dty/I3LWCV7rn/XKl1Dki1RvLYhGdLgpHo1CDiQ482XvgYgS8KWRKr
	c8DuwlWevprnNAznpzEboeKOrWiMIzzgR/KAP/YrWGgZzmNOW9fYryPMvUx0lgqmuHilzXcSjQ6
	FJlhZwp65q2f20WnMIHItjalq59ETSApJPFRp1fw=
X-Received: by 2002:a05:6402:5106:b0:6b7:8ace:4be0 with SMTP id 4fb4d7f45d1cf-6d2fed37720mr7088956a12.15.1798273160331;
        Sat, 26 Dec 2026 00:19:20 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:19 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:04 +0000
Subject: [PATCH 06/15] scsi: ufs: core: add UFSHCD_QUIRK_SET_IID_TO_ONE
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
Message-Id: <20261226-blazer-ufs-v1-6-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
In-Reply-To: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Some UFS host controllers mishandle requests whose UPIU has task tag,
LUN, and initiator ID all zero. In MCQ mode, the initial NOP OUT on
reserved tag 0 with LUN 0 hits this combination.

Add UFSHCD_QUIRK_SET_IID_TO_ONE so SCSI, query, NOP OUT, and task
management UPIUs built by the core use initiator ID 1 instead of 0. On
task management request UPIUs, update input_param3 alongside the basic
header IID field when both are zero, as JESD220 requires both fields to
indicate the same initiator ID and matches tasks by IID for QUERY TASK
and ABORT TASK.

Also replace a zero initiator ID with 1 on raw BSG and RPMB UPIUs, and
store the effective initiator ID in lrbp->iid so ufshcd_mcq_sq_cleanup()
programs the matching IID into REG_SQCTI.

Hosts that do not set the quirk continue using initiator ID 0 with no
functional change.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd-priv.h |  5 +++++
 drivers/ufs/core/ufshcd.c      | 27 ++++++++++++++++++++++-----
 include/ufs/ufshcd.h           |  8 ++++++++
 3 files changed, 35 insertions(+), 5 deletions(-)

diff --git a/drivers/ufs/core/ufshcd-priv.h b/drivers/ufs/core/ufshcd-priv.h
index f94084f7c118..8352c0dbda2e 100644
--- a/drivers/ufs/core/ufshcd-priv.h
+++ b/drivers/ufs/core/ufshcd-priv.h
@@ -482,6 +482,11 @@ static inline void ufshcd_mcq_update_cq_head(struct ufs_hw_queue *q)
 	writel(q->cq_head_slot * sizeof(struct cq_entry), q->mcq_cq_head);
 }
 
+static inline u8 ufshcd_upiu_iid(const struct ufs_hba *hba)
+{
+	return (hba->quirks & UFSHCD_QUIRK_SET_IID_TO_ONE) ? 1 : 0;
+}
+
 static inline struct cq_entry *ufshcd_mcq_cur_cqe(struct ufs_hw_queue *q)
 {
 	struct cq_entry *cqe = q->cqe_base_addr;
diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 81bdc7f66f57..0278d1f4de5a 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -2843,10 +2843,12 @@ ufshcd_prepare_req_desc_hdr(struct ufs_hba *hba, struct ufshcd_lrb *lrbp,
 /**
  * ufshcd_prepare_utp_scsi_cmd_upiu() - fills the utp_transfer_req_desc,
  * for scsi commands
+ * @hba: per adapter instance
  * @cmd: SCSI command
  * @upiu_flags: flags
  */
-static void ufshcd_prepare_utp_scsi_cmd_upiu(struct scsi_cmnd *cmd,
+static void ufshcd_prepare_utp_scsi_cmd_upiu(struct ufs_hba *hba,
+					     struct scsi_cmnd *cmd,
 					     u8 upiu_flags)
 {
 	struct ufshcd_lrb *lrbp = scsi_cmd_priv(cmd);
@@ -2859,6 +2861,7 @@ static void ufshcd_prepare_utp_scsi_cmd_upiu(struct scsi_cmnd *cmd,
 		.flags = upiu_flags,
 		.lun = lrbp->lun,
 		.task_tag = tag,
+		.iid = ufshcd_upiu_iid(hba),
 		.command_set_type = UPIU_COMMAND_SET_TYPE_SCSI,
 	};
 
@@ -2893,6 +2896,7 @@ static void ufshcd_prepare_utp_query_req_upiu(struct ufs_hba *hba,
 		.flags = upiu_flags,
 		.lun = lrbp->lun,
 		.task_tag = tag,
+		.iid = ufshcd_upiu_iid(hba),
 		.query_function = query->request.query_func,
 		/* Data segment length only need for WRITE_DESC */
 		.data_segment_length =
@@ -2911,7 +2915,8 @@ static void ufshcd_prepare_utp_query_req_upiu(struct ufs_hba *hba,
 		memcpy(ucd_req_ptr + 1, query->descriptor, len);
 }
 
-static inline void ufshcd_prepare_utp_nop_upiu(struct scsi_cmnd *cmd)
+static inline void ufshcd_prepare_utp_nop_upiu(struct ufs_hba *hba,
+					       struct scsi_cmnd *cmd)
 {
 	struct ufshcd_lrb *lrbp = scsi_cmd_priv(cmd);
 	struct utp_upiu_req *ucd_req_ptr = lrbp->ucd_req_ptr;
@@ -2922,6 +2927,7 @@ static inline void ufshcd_prepare_utp_nop_upiu(struct scsi_cmnd *cmd)
 	ucd_req_ptr->header = (struct utp_upiu_header){
 		.transaction_code = UPIU_TRANSACTION_NOP_OUT,
 		.task_tag = tag,
+		.iid = ufshcd_upiu_iid(hba),
 	};
 }
 
@@ -2945,7 +2951,7 @@ static int ufshcd_compose_devman_upiu(struct ufs_hba *hba,
 	if (hba->dev_cmd.type == DEV_CMD_TYPE_QUERY)
 		ufshcd_prepare_utp_query_req_upiu(hba, cmd, upiu_flags);
 	else if (hba->dev_cmd.type == DEV_CMD_TYPE_NOP)
-		ufshcd_prepare_utp_nop_upiu(cmd);
+		ufshcd_prepare_utp_nop_upiu(hba, cmd);
 	else
 		ret = -EINVAL;
 
@@ -2971,7 +2977,7 @@ static void ufshcd_comp_scsi_upiu(struct ufs_hba *hba, struct scsi_cmnd *cmd)
 				    cmd->sc_data_direction, 0);
 	if (ioprio_class == IOPRIO_CLASS_RT)
 		upiu_flags |= UPIU_CMD_FLAGS_CP;
-	ufshcd_prepare_utp_scsi_cmd_upiu(cmd, upiu_flags);
+	ufshcd_prepare_utp_scsi_cmd_upiu(hba, cmd, upiu_flags);
 }
 
 static void ufshcd_init_lrb(struct ufs_hba *hba, struct scsi_cmnd *cmd)
@@ -3017,7 +3023,7 @@ static void __ufshcd_setup_cmd(struct ufs_hba *hba, struct scsi_cmnd *cmd,
 	memset(lrbp->ucd_req_ptr, 0, sizeof(*lrbp->ucd_req_ptr));
 
 	lrbp->lun = lun;
-	lrbp->iid = 0;
+	lrbp->iid = ufshcd_upiu_iid(hba);
 	ufshcd_prepare_lrbp_crypto(ufshcd_is_scsi_cmd(cmd) ?
 				   scsi_cmd_to_rq(cmd) : NULL, lrbp);
 }
@@ -7646,6 +7652,13 @@ static int __ufshcd_issue_tm_cmd(struct ufs_hba *hba,
 	task_tag = req->tag;
 	hba->tmf_rqs[req->tag] = req;
 	treq->upiu_req.req_header.task_tag = task_tag;
+	if (!treq->upiu_req.req_header.iid) {
+		u8 iid = ufshcd_upiu_iid(hba);
+
+		treq->upiu_req.req_header.iid = iid;
+		if (!treq->upiu_req.input_param3)
+			treq->upiu_req.input_param3 = cpu_to_be32(iid);
+	}
 
 	memcpy(hba->utmrdl_base_addr + task_tag, treq, sizeof(*treq));
 	ufshcd_vops_setup_task_mgmt(hba, task_tag, tm_function);
@@ -7781,6 +7794,8 @@ static int ufshcd_issue_devman_upiu_cmd(struct ufs_hba *hba,
 
 	/* update the task tag in the request upiu */
 	req_upiu->header.task_tag = tag;
+	if (!req_upiu->header.iid)
+		req_upiu->header.iid = ufshcd_upiu_iid(hba);
 	lrbp->iid = req_upiu->header.iid;
 
 	/* just copy the upiu request as it is */
@@ -7945,6 +7960,8 @@ int ufshcd_advanced_rpmb_req_handler(struct ufs_hba *hba, struct utp_upiu_req *r
 
 	/* update the task tag */
 	req_upiu->header.task_tag = tag;
+	if (!req_upiu->header.iid)
+		req_upiu->header.iid = ufshcd_upiu_iid(hba);
 	lrbp->iid = req_upiu->header.iid;
 
 	/* copy the UPIU(contains CDB) request as it is */
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index b5327dc1d021..63b79ebd1ea1 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -828,6 +828,14 @@ enum ufshcd_quirks {
 	 * allowed by M-PHY spec ver 6.0.
 	 */
 	UFSHCD_QUIRK_EXTENDED_TX_EQTR_ADAPT_LENGTH_L0L1L2L3	= BIT_ULL(28),
+
+	/*
+	 * This quirk indicates that the host controller mishandles requests
+	 * whose UPIU has task tag, LUN, and initiator ID all zero, so
+	 * initiator ID 1 is used when the UPIU initiator ID would otherwise
+	 * be zero.
+	 */
+	UFSHCD_QUIRK_SET_IID_TO_ONE			= BIT_ULL(29),
 };
 
 enum ufshcd_caps {

-- 
2.98.0.rc2.307.g244b56dba8-goog

