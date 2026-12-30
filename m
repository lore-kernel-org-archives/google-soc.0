Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627399;
	b=HuXrZgSsxYnKvOrdDNjFWLJlEI6iCXbGsY6x8QnxXdO+UbfCeyMQ/X7l5Vw9Y8Kwsm2g
	 cv+FvuoSGHgIFKwkolDTV4TaCKMny7ZiJ3q+3drLfeYqbQfSxBnMyzWUiF4hoIKcJKtkc
	 hVEIDJB0pADRnvlLApuexnUf4p8IeX64DEYdNKQykI/6Ssi1EdjSK+A7F4K5qHxjtwrsB
	 n3zsNn9Z5bFLHZ00I2PuRAXACqvdmrAb7HI28EsXLGNrq8bhuyltPHC4cFrRhHZ+cVvSG
	 lS4mZhF6UzmqQJDK3lz17OilOsOeb6Vn76cja1h6Yragi/ANI+Hawhz1ZwtgU8MAT0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9zfghZ9cZoiaRsdXMn35wMmdksIKYUH7tG4PyUCun00=;
	b=K0CYQ0CLr7pmOxlMQqOPK7LHm+AHTgCvA3HiFbCO6G51rsUowXNu5RYjPRieqhJenQcg
	 FeVZBrcL1XwNMekpU748Qp4q5IeJCNl5BABNJqFCR3GOFx04gi5Qel8at8qf+xXZVVdBM
	 3DZESuzAeC65G0DuctA9qBNWActjMaYPiqO2RtC+v8M+Fl5rE9l3MvKKVx6eweqeqKC/3
	 0UeTv1FwWf6QGbbU2/94rpu7p3PEUrp6h1AWZbo/Vm2Xidnt/rNlvz8lTkAiz+IUf5IBQ
	 RLa5SXondIMIPNSE6mSAj9SsTX3w1+j4uquXyoU/vaPF7X+JhmVlBYSE19DGc1u+e/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UL9dgq23;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DDEC606A335
	for <google-soc@lists.linux.dev>; Wed, 30 Dec 2026 10:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DDEC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UL9dgq23
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c56b64846dbso1268354766b.1
        for <google-soc@lists.linux.dev>; Wed, 30 Dec 2026 02:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627398; x=1799232198; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9zfghZ9cZoiaRsdXMn35wMmdksIKYUH7tG4PyUCun00=;
        b=UL9dgq23xhszUJSdET8PJKlFoNVrhpWoUmlKdvDsrEojMKRYT9jPDjmqQUIj42F1TS
         83GrQvtqpNSZ79XnxmAjfCZEPCtABcKA6npf78yajcsXJ2roMSSjKW7PPN4eoYmeourp
         WOYmtgWCR4TaNEVw+97ZE/ZaTY+M3Tl0o0Zqb1mzcQTV85fZ5f2jSHpGSwrUf5/PIomj
         AHaFpZ/Ij2/nUxLCAq0paoHR6PQLkpq/5DwLi3rxvw5PyLcQdIFrVB1rvzKaq9gHvGyN
         ea/99IcccWwfKdMAQLBu7O5MjiELgk3n2i+HofFW/rVNuToDQABL/ZxidvmvZxBmuI1R
         9KWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627398; x=1799232198;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9zfghZ9cZoiaRsdXMn35wMmdksIKYUH7tG4PyUCun00=;
        b=Qf5W/9wuX3GExHEuCFueMqF4pfrx33frf3D9prTvSRnTk6HyExH9Kcgsnmps5Qeby4
         F3C9kdi76244V3HRxZTXTb+0krQfoTkXIctp7JZcXV1lLmcj80nlQwHY9B6nsCvpVGiz
         rrGUjkkOudklJ3PeZwyxQmJfWHFQ6j9/ScE8mxSaBI8CwSLyir4gbUIhnU0Zb38RnGkp
         BpheG3RQku2R6Y1vDtgCMwzd/qJsrq+z2Nsh5gRt1N+R3cAg9J+vhMB/9VYXSAZwMDMD
         o2plFkm9ek+66xiRX5xCPjVnVJsRUa0WXBWG8oCcmZ3v2WNbW7iEf6cGNBTK8o6v5S1P
         UAcw==
X-Forwarded-Encrypted: i=1; AL+hErEbuMpaZ1UNdyJZ0wEzRUSfY4gVQ7MtNKXlJHWtkfWDjKIlMmfmav7hS5Z4RGJd+qZxwbwCMKBxpIe3@lists.linux.dev
X-Gm-Message-State: AB4q+uFuRkWvl/UsUHpm2MFRQjd54alV0VlzFv2d5EYnmT5DGz/v0ID8
	fVhWGk6Uo5gAdKV1JM/D6+lsAlbgrylMA/hgOZVqBVF090QT9azRcgYXkxNOPdv6L9Q=
X-Gm-Gg: AZFdTZdYwls1tnCReJgjLbhAAvuBtxfxqZXdLXl4rXxtuWt0WsR9Lw8XRPP4bg2zxDB
	/dv2GUQ/a2wkHZ4hJXNoOw0+creL933tyvzfrKABdmJKZfMehmFJcyYR6J92mZzza8c1LKS7N9x
	YnZnGlR2QMvCQLkvb9U0Us8wHXBKADR/qvlVtjxFF5zod32Z31HExrFd9UPOTbt4xXvJVql+w7t
	xYJM49R2flHvVYF0EWmEOUjCNOfzaA82xb4QeZmLR8+BIc+aSjtIv3NSYqqLuMMQS5wOKFdu/cH
	WO0RrctC7AAJSghuT34cI/oQivLolk/3ivqmD2tAHE2fQXnLBJnSKMaPOsFWBT7SSoP91ZDdY7M
	RbtY2cELoRZnsVdFC/h7CqjDxhAmcHqfwkfvT+RmmRccLTYKa+rE7dK9LF5oSDwh2umuS7PWWM5
	ZMXe0kR+s4DJR6oYgL2VE+PMjqPzquovYAXgd6ziBGiw/ztDk+XT3qcYOGKwyIhD/dHc2BA8uTC
	qqUWGUW7wphat1yU/lWVcg2a0JpBdsm5GORhZ2neN55FlScR4wYJ7nPkjLAsAwaAmtUm8jPBlao
	B54WD8+kBOkyoF/qf35mv6/G8kO8SKGESs8rmrGlIaccxKY9SqFU11ObYWA9JCXDGNF+OMbwMqE
	7raaDDEZ7waqTE7CrapqOPUPYTTWr/3horXNpu5U=
X-Received: by 2002:a17:907:8694:b0:c59:e8cb:8680 with SMTP id a640c23a62f3a-c59e8cb8944mr1515874166b.7.1798627397908;
        Wed, 30 Dec 2026 02:43:17 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:17 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:11 +0000
Subject: [PATCH v2 06/15] scsi: ufs: core: add UFSHCD_QUIRK_SET_IID_TO_ONE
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
Message-Id: <20261230-blazer-ufs-v2-6-e7a333deffb9@linaro.org>
References: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
In-Reply-To: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Konstantin Vyshetsky <vkon@google.com>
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

Co-developed-by: Konstantin Vyshetsky <vkon@google.com>
Signed-off-by: Konstantin Vyshetsky <vkon@google.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd-priv.h |  5 +++++
 drivers/ufs/core/ufshcd.c      | 27 ++++++++++++++++++++++-----
 include/ufs/ufshcd.h           |  8 ++++++++
 3 files changed, 35 insertions(+), 5 deletions(-)

diff --git a/drivers/ufs/core/ufshcd-priv.h b/drivers/ufs/core/ufshcd-priv.h
index f94084f7c118..764d762a74a4 100644
--- a/drivers/ufs/core/ufshcd-priv.h
+++ b/drivers/ufs/core/ufshcd-priv.h
@@ -482,6 +482,11 @@ static inline void ufshcd_mcq_update_cq_head(struct ufs_hw_queue *q)
 	writel(q->cq_head_slot * sizeof(struct cq_entry), q->mcq_cq_head);
 }
 
+static inline u8 ufshcd_upiu_iid(const struct ufs_hba *hba)
+{
+	return hba->quirks & UFSHCD_QUIRK_SET_IID_TO_ONE ? 1 : 0;
+}
+
 static inline struct cq_entry *ufshcd_mcq_cur_cqe(struct ufs_hw_queue *q)
 {
 	struct cq_entry *cqe = q->cqe_base_addr;
diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index e228fa2f7a03..8a145c14a08e 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -2840,10 +2840,12 @@ ufshcd_prepare_req_desc_hdr(struct ufs_hba *hba, struct ufshcd_lrb *lrbp,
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
@@ -2856,6 +2858,7 @@ static void ufshcd_prepare_utp_scsi_cmd_upiu(struct scsi_cmnd *cmd,
 		.flags = upiu_flags,
 		.lun = lrbp->lun,
 		.task_tag = tag,
+		.iid = ufshcd_upiu_iid(hba),
 		.command_set_type = UPIU_COMMAND_SET_TYPE_SCSI,
 	};
 
@@ -2890,6 +2893,7 @@ static void ufshcd_prepare_utp_query_req_upiu(struct ufs_hba *hba,
 		.flags = upiu_flags,
 		.lun = lrbp->lun,
 		.task_tag = tag,
+		.iid = ufshcd_upiu_iid(hba),
 		.query_function = query->request.query_func,
 		/* Data segment length only need for WRITE_DESC */
 		.data_segment_length =
@@ -2908,7 +2912,8 @@ static void ufshcd_prepare_utp_query_req_upiu(struct ufs_hba *hba,
 		memcpy(ucd_req_ptr + 1, query->descriptor, len);
 }
 
-static inline void ufshcd_prepare_utp_nop_upiu(struct scsi_cmnd *cmd)
+static inline void ufshcd_prepare_utp_nop_upiu(struct ufs_hba *hba,
+					       struct scsi_cmnd *cmd)
 {
 	struct ufshcd_lrb *lrbp = scsi_cmd_priv(cmd);
 	struct utp_upiu_req *ucd_req_ptr = lrbp->ucd_req_ptr;
@@ -2919,6 +2924,7 @@ static inline void ufshcd_prepare_utp_nop_upiu(struct scsi_cmnd *cmd)
 	ucd_req_ptr->header = (struct utp_upiu_header){
 		.transaction_code = UPIU_TRANSACTION_NOP_OUT,
 		.task_tag = tag,
+		.iid = ufshcd_upiu_iid(hba),
 	};
 }
 
@@ -2942,7 +2948,7 @@ static int ufshcd_compose_devman_upiu(struct ufs_hba *hba,
 	if (hba->dev_cmd.type == DEV_CMD_TYPE_QUERY)
 		ufshcd_prepare_utp_query_req_upiu(hba, cmd, upiu_flags);
 	else if (hba->dev_cmd.type == DEV_CMD_TYPE_NOP)
-		ufshcd_prepare_utp_nop_upiu(cmd);
+		ufshcd_prepare_utp_nop_upiu(hba, cmd);
 	else
 		ret = -EINVAL;
 
@@ -2968,7 +2974,7 @@ static void ufshcd_comp_scsi_upiu(struct ufs_hba *hba, struct scsi_cmnd *cmd)
 				    cmd->sc_data_direction, 0);
 	if (ioprio_class == IOPRIO_CLASS_RT)
 		upiu_flags |= UPIU_CMD_FLAGS_CP;
-	ufshcd_prepare_utp_scsi_cmd_upiu(cmd, upiu_flags);
+	ufshcd_prepare_utp_scsi_cmd_upiu(hba, cmd, upiu_flags);
 }
 
 static void ufshcd_init_lrb(struct ufs_hba *hba, struct scsi_cmnd *cmd)
@@ -3014,7 +3020,7 @@ static void __ufshcd_setup_cmd(struct ufs_hba *hba, struct scsi_cmnd *cmd,
 	memset(lrbp->ucd_req_ptr, 0, sizeof(*lrbp->ucd_req_ptr));
 
 	lrbp->lun = lun;
-	lrbp->iid = 0;
+	lrbp->iid = ufshcd_upiu_iid(hba);
 	ufshcd_prepare_lrbp_crypto(ufshcd_is_scsi_cmd(cmd) ?
 				   scsi_cmd_to_rq(cmd) : NULL, lrbp);
 }
@@ -7645,6 +7651,13 @@ static int __ufshcd_issue_tm_cmd(struct ufs_hba *hba,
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
@@ -7780,6 +7793,8 @@ static int ufshcd_issue_devman_upiu_cmd(struct ufs_hba *hba,
 
 	/* update the task tag in the request upiu */
 	req_upiu->header.task_tag = tag;
+	if (!req_upiu->header.iid)
+		req_upiu->header.iid = ufshcd_upiu_iid(hba);
 	lrbp->iid = req_upiu->header.iid;
 
 	/* just copy the upiu request as it is */
@@ -7944,6 +7959,8 @@ int ufshcd_advanced_rpmb_req_handler(struct ufs_hba *hba, struct utp_upiu_req *r
 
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

