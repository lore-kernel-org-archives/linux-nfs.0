Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751233;
	b=sjKcBNCUUnOh24WiCa8bILco8RWfTgKKZsPnQ1DSAcK/D/5OAe12OqcjmpesM3xEqW9f
	 g2MM+wMeDAbMbrJPqS/MJiM2U1V37y7RHpGjPxcbe6smSI8G4HdZmYMCtyzunu75phGO9
	 v/UY/6VFuuEEfdHrt7ooQquERMRWKhSvwn96jOb+s7BxgjYHltPAqxJlQDYROqhJses+1
	 GVK/p3YSvSpdow7l5xI1EYPvbE3AAyJmRsZeaeupEK0uHA0/Dj85a5DPAMzmRx/HZpIZ5
	 Xiarovm5yzjlSlgIPoT9xAFiA6M+apwbEps7UMeDwZpFzbWqxXjWvHQiLpcjlT+206Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l1EYDuTjUu9aOV53PMO4BWhaAmpF4ZhJB4wJGolG0Uw=;
	b=xs4jr6ncEZ7dxK6eNo9wHUX1yQV+IGYowxwr7veWpj05kGnKzc+kCRhDqNJqwfSQ79xW
	 nhSbUlrBm9EQ4L85dz15//tm15vbzrWYJ8m0s4EXFGIFNKcqMR2z+ihrQyyG338CIx4tI
	 aIibpiBGNVKZ+S7AzyCyjXo5039VGEYu4ZStR2ie1/zE40OfIRkjxzlRF0E8AgCuQjHHB
	 D+3QPjrpBAr3PwlkMVQcD2b4VZ+cYfRCnzvTh/+LPzG782VrU/hK11HmsTKddkWh1kUhU
	 +amhUOtVtL+Jpkc/al6wDJYBkAUkj+p1cnoLQxUKyzdNtzvdAgBe96OH2QAstmoKCmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=Vmh1HXqz;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A296A606A32D
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 17:33:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A296A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=Vmh1HXqz
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so79405f8f.0
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 09:33:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796751231; x=1797356031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l1EYDuTjUu9aOV53PMO4BWhaAmpF4ZhJB4wJGolG0Uw=;
        b=Vmh1HXqzZQPTsRIvPgUJsrSyFt9PK0gdS8aJTp3YEuzlBPxl9zItbtmvEx+MmWAiAz
         zhtEl5dqufyGSBQFUwylUvAw2leAJ0XC0YGTDI99akJD1X6OIDcPNyQX1qYI0MD+CNLR
         Ff4b+6WUtIeYdC/CghSmM5BrPW9OR+kpZP53vE43xbb0Q+S5gJaJZ3I1oDGGBYks56Te
         2hC5AHxGgRzVl1OPE2BhmlWubqBLGZ3iVDsD0uYAE1ILH7U/9Uivm7RzGVYsVhggyzlb
         tC0+7LSb6LLse7lfJKtiNwaayZevTdRPmK2iibQk6gw+aWbXo/mFLZpdBXZJWmNCFJpS
         1vGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751231; x=1797356031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l1EYDuTjUu9aOV53PMO4BWhaAmpF4ZhJB4wJGolG0Uw=;
        b=QrjV96mL3+0EML8A+u94XjCKvftRq4pMzuwIsJeOHUjjLzx9F9FmgstDyAE7ZhEbP4
         HipYwb88LDqy+4mKbokbcka7+S7bSWuQAWRDmrUt/lmO+zDTkjuT27Hbv6R7oiEa3IYp
         UiyHZaqZkgDVkYoLLYpAPbv+00r6qIkunT6Nrk5d13EsnV0DNkvfYNyfVV1s0zMJltK4
         fRLen6ussSmLAMkH1/lcRPAcG11zUmL6uWHhjKjL8NxlGkP7gXh/87KR3heRr8fVcSOf
         TiCexGOVS7HxBwazB4pVo293xqlEDtPhOThL26x01Fb3PXtGMYuiJ4GjCzgnx2eP3o5+
         CeXg==
X-Forwarded-Encrypted: i=1; AL+hErE2KxzmPp9ddfAsOf5AzNSe3iw+ikBbQDbuBnFX1lYeRk8rfoNNPFNVmawTxPkA9e0d+Ay0Uj2Nd7w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMvnCP4cE/ekHpStPiwa/lYnlccsccjaayed5XTmKhL2BlUvaF
	2ww9G3/dCTxPiAHLGDVfy9Kehgtw5VHw0xMCUNlA2b8cGqiLMRk2h4mzgxI5IcV4WVaFRngmn2Z
	2xRTchcI=
X-Gm-Gg: AZFdTZcV+qWo10aT5dAn4h0O4nbG8Hb3GA/9nV/R2Zpcpy5KMTnNBd2qtNU/HWOuNNy
	SC4uQbMdMy/iGqNRqambOBTdGPgC5TdNPqGNhtYxOu6LA0Kkb1V0JxX+/+YDitWuLYcyitqAYXa
	JfOvr7ZLFbBazWrnCYS+BgJFBm+xRWg8vzfpRVmv6gXGB83919GNDjZbbOljV+PzrNFdVcvBp9v
	OHG4/5nKom4nS1gLLvohevQVw6451yX9n3LepRUhQKKXhMp0R5ZcgxwWIo5CelGq/0ykFzF8Gwb
	RxnyxgrbvlUlVzDpn86tfVH7RyhaH2/gyYuVt4RTvitpvqp5xjIlTBq6pp+5dLFBVMJVwIkLy5X
	kogj99lj2/eifHATUQPelTtuu0wIWMI8E9SNKlO+dHL6fl8Rdn4joaVq/neq5GhkziYYD9ONcht
	S80dvYpu0S+5zUiW9f33edoLjQvCkqxkXEc8D2vNzN7+XOQ16UwTnhlGeN2pYkuFB+vsUVetkFa
	+hfMFRHRDtJqpoHqWQbqMa0vnxPNIWobZRCVvxvS/zSXIjhi8rqiSqQm0kHuAW9YsRk/OEV084q
	r983bYiDR2Crgd3+5P6IUVbAcbHYB5O1rsW1ERyMaWDVWMr0dFzlaYvOj1w=
X-Received: by 2002:a05:6000:61e:b0:4b7:70aa:4553 with SMTP id ffacd0b85a97d-4e04737be0amr110836f8f.38.1796751230961;
        Tue, 08 Dec 2026 09:33:50 -0800 (PST)
Received: from winnie.home.arpa ([62.4.45.73])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5affsm418193f8f.13.2026.12.08.09.33.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:33:50 -0800 (PST)
From: Sergei Nizovtsev <snizovtsev@cloudlinux.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Sergei Nizovtsev <snizovtsev@cloudlinux.com>,
	linux-nfs@vger.kernel.org,
	Jeuk Kim <jeuk20.kim@samsung.com>
Subject: [PATCH 2/2] NFSv4: Keep the sequence slot ops in the slot table
Date: Tue,  8 Dec 2026 18:31:34 +0100
Message-ID: <20261208173257.3220930-3-snizovtsev@cloudlinux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208173257.3220930-1-snizovtsev@cloudlinux.com>
References: <20261208173257.3220930-1-snizovtsev@cloudlinux.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Which sequence slot operations apply is a property of the slot table:
the table of a session needs the NFSv4.1 operations, the table of an
NFSv4.0 client the NFSv4.0 ones. struct nfs4_sequence_res carries a
copy in sr_slot_ops, which every request has to set from the right
client.

Store the operations in struct nfs4_slot_table when the table is
created, and call them through res->sr_slot->table. sr_slot_ops is no
longer needed.

nfs4_init_sequence() does not use its clp argument any more. Removing
it touches 34 callers and is left for a separate patch.

No functional change intended.

Assisted-by: Claude:claude-mythos-5-2
Signed-off-by: Sergei Nizovtsev <snizovtsev@cloudlinux.com>
---
Tested together with 1/2, see the cover letter.

 fs/nfs/nfs40client.c    | 1 +
 fs/nfs/nfs4proc.c       | 9 +++------
 fs/nfs/nfs4session.c    | 1 +
 fs/nfs/nfs4session.h    | 1 +
 include/linux/nfs_xdr.h | 1 -
 5 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/fs/nfs/nfs40client.c b/fs/nfs/nfs40client.c
index f44d68faea937..cc04e6e1e58ca 100644
--- a/fs/nfs/nfs40client.c
+++ b/fs/nfs/nfs40client.c
@@ -77,6 +77,7 @@ int nfs40_init_client(struct nfs_client *clp)
 		return ret;
 	}
 
+	tbl->ops = clp->cl_mvops->sequence_slot_ops;
 	clp->cl_slot_tbl = tbl;
 	return 0;
 }
diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index 4f6641c1b1203..8c64294b8befb 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -1052,21 +1052,21 @@ void nfs4_sequence_attach_slot(struct nfs4_sequence_args *args,
 static void nfs4_sequence_free_slot(struct nfs4_sequence_res *res)
 {
 	if (res->sr_slot != NULL)
-		res->sr_slot_ops->free_slot(res);
+		res->sr_slot->table->ops->free_slot(res);
 }
 
 static int nfs4_sequence_process(struct rpc_task *task, struct nfs4_sequence_res *res)
 {
 	if (res->sr_slot == NULL)
 		return 1;
-	return res->sr_slot_ops->process(task, res);
+	return res->sr_slot->table->ops->process(task, res);
 }
 
 int nfs4_sequence_done(struct rpc_task *task, struct nfs4_sequence_res *res)
 {
 	if (res->sr_slot == NULL)
 		return 1;
-	return res->sr_slot_ops->done(task, res);
+	return res->sr_slot->table->ops->done(task, res);
 }
 EXPORT_SYMBOL_GPL(nfs4_sequence_done);
 
@@ -1080,9 +1080,6 @@ int nfs4_setup_sequence(struct nfs_client *client,
 	struct nfs4_slot_table *tbl  = client->cl_slot_tbl;
 	struct nfs4_slot *slot;
 
-	/* The slot is taken from this client, also if the task sleeps for it */
-	res->sr_slot_ops = client->cl_mvops->sequence_slot_ops;
-
 	/* slot already allocated? */
 	if (res->sr_slot != NULL)
 		goto out_start;
diff --git a/fs/nfs/nfs4session.c b/fs/nfs/nfs4session.c
index 175390e5b93f9..9978723c9b092 100644
--- a/fs/nfs/nfs4session.c
+++ b/fs/nfs/nfs4session.c
@@ -564,6 +564,7 @@ struct nfs4_session *nfs4_alloc_session(struct nfs_client *clp)
 
 	nfs4_init_slot_table(&session->fc_slot_table, "ForeChannel Slot table");
 	nfs4_init_slot_table(&session->bc_slot_table, "BackChannel Slot table");
+	session->fc_slot_table.ops = clp->cl_mvops->sequence_slot_ops;
 	session->session_state = 1<<NFS4_SESSION_INITING;
 
 	session->clp = clp;
diff --git a/fs/nfs/nfs4session.h b/fs/nfs/nfs4session.h
index ee2f4baf16a17..74bd21106f9e9 100644
--- a/fs/nfs/nfs4session.h
+++ b/fs/nfs/nfs4session.h
@@ -38,6 +38,7 @@ enum nfs4_slot_tbl_state {
 #define SLOT_TABLE_SZ DIV_ROUND_UP(NFS4_MAX_SLOT_TABLE, BITS_PER_LONG)
 struct nfs4_slot_table {
 	struct nfs4_session *session;		/* Parent session */
+	const struct nfs4_sequence_slot_ops *ops; /* For this table's slots */
 	struct nfs4_slot *slots;		/* seqid per slot */
 	unsigned long   used_slots[SLOT_TABLE_SZ]; /* used/unused bitmap */
 	spinlock_t	slot_tbl_lock;
diff --git a/include/linux/nfs_xdr.h b/include/linux/nfs_xdr.h
index c0e29b4dfa626..bc81dae621fbc 100644
--- a/include/linux/nfs_xdr.h
+++ b/include/linux/nfs_xdr.h
@@ -217,7 +217,6 @@ struct nfs4_sequence_args {
 };
 
 struct nfs4_sequence_res {
-	const struct nfs4_sequence_slot_ops *sr_slot_ops;
 	struct nfs4_slot	*sr_slot;	/* slot used to send request */
 	unsigned long		sr_timestamp;
 	int			sr_status;	/* sequence operation status */
-- 
2.56.1

