Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306235;
	b=MZHP3d2C/vDYe6Wue2ZA05h4UvliyAcKyX4vR6gYCCEF3D6HBJveT/QGF/8DvrAFo7DX
	 9IaLCbKT9/GDgvDySJ9njXDuPSjopPlWF8oNyIBQC+OwVJT9nM/H/Qmem8nTiUVjBunit
	 yzyceyMdnyVBDhzWq2K5TaPoKe5khAAkiHaWW+y3vBvycCb0MyOgAKhU2RGlNrWTrhEsW
	 5TvOUm8ryi02jecif3g3O7e3EcaDZJZytC7U+hlu3Wvp2f3eW7I5vYbl+c7R3sZQl6mGU
	 Mtry8K9gaDteI3D53nUsHgJzm8FOm1lv0ZC8Gs5lwBUzx08KKttYAdqhElvXTGWQaYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jZylw4Kn/hAxjceidfwWfbLKJAsENKWdjmRWIHrqUQQ=;
	b=lS8LnDyTuHI/leOJSQk1MPWaKLe33NvUrNoqZ1VHu2KUqK6OtKqNe8rqrn1JtpFD+j45
	 5HIIajK45mGvDQKH1zl+t+44y38+ZBMqo+svyrCsBKz98L98CW87J2ysU55aZ7/yBcrhZ
	 50Mj8Kt2yVu+Q3BycKkhC0IDLMuNMgHDCOErYB1CnzVZ+q40fwLe8wiPIb6svwhEo9uC/
	 kqL7gawszECVeWXuJf83eKKTNc51+RLHEClnQaYQPC9QKuX9GdMQVz0pf58LpdWvlLaIz
	 o0o3PlG0WnsWxj8L7NOytKQ4ABDtWh73D2PLRzjI2/QanBMHYP8hf7l+wrvfuJUzwCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=iaX7YovT;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9666606A337
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 13:57:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9666606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=iaX7YovT
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-57ed36fe509so2354604b6e.3
        for <linux-nfs@vger.kernel.org>; Thu, 03 Dec 2026 05:57:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796306234; x=1796911034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jZylw4Kn/hAxjceidfwWfbLKJAsENKWdjmRWIHrqUQQ=;
        b=iaX7YovTKpArSiWSlKnea8syvCy+1n3LAv/jkB0AU/9WYGZKelBID8M/Cfs//gBIUb
         yJq2EMf/E0RZL+AH2Ik2OU4RKlaSu48PqPF5hu7sfzXblsJiKrp5Fj1Fk35TkBPYPj85
         2kylt4swhExregbIsNz7HMOUaITnsHb1kgG6SS8c8LM4CGgskJBVzndwXcrK20Az7o5y
         2a6c5IQMZdVdZVW0J5q021be+zxxeLs0niH9FIE3vb8YQpm7KVBBh/ZXYJMIY+BDF4VE
         UnddwqokzTml3OOR+JQZafSs8YwL1UMT36D4YNHGMbOiGPjpcfaZFHRkw0xNRtjeOeBB
         9kVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306234; x=1796911034;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jZylw4Kn/hAxjceidfwWfbLKJAsENKWdjmRWIHrqUQQ=;
        b=iZIx8QszY/CfBxwlseR7E0RRelYA8YPPTbyJEXllEHmCFEeegranoRut3KBMzlH1Sb
         a3jP9pGfmMs3kUhoQIr1WXSo6GVMzyQgygI1zXFiJCWdc/RrQsBnBomWzhyPDLZYrW1b
         gz+mc00GRB8hoM+9lIE/6bJr5r1a6DtQd1NmSogbkD4ygdYDSvfYrA0NJ4VxybPKyOen
         z5ugl7GryzhCO6SEiegAwNt7doMzXGw+KHIl1xuwYpRh27L+jUmBvnENWN9FXFk/n7o2
         R17Cj9QMKBCxp+Hwke3rNjFr3vAmsx3I0+f1/DNEbTMlkL4kfV043KBI2jVdiRbBKMM0
         LAVA==
X-Forwarded-Encrypted: i=1; AL+hErEgH5CWiM5ip8hYOC0mUr2u44qvFOGNg9pwVoziW5Coj27Yszvq5QUneX2gMM5pStDhtEdxQXl0J+o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BacfNSlahfTygEHySFcUTACIfjUTjwo3kpD+w423CG52aREPi
	RSjHrrKgqoqUARKJeHtXkkYduX2tmsZAupKiodAwy+vUbSekgs8sWq0GXiiygRDp0Kk=
X-Gm-Gg: AZFdTZdp9xBJNK2pVRpp6DDNrq5f4H/9b36e/A9HMLXzMW46iRscBUeZdf+LhQF1ZeS
	rPhCcRu0PqqRWJQzWz+jJN9r3tIqRuLxOeoRVbOCJKwTNDLqoJ93jqLV1/HWf7szga5HGtnN3Xw
	6YfkG2smSmit+4Xih/jC0B+rJBtfvONB0OdDlPnMuPtqQVH5ZDBlBgLc2ER9b7YvCmah6jvaVea
	BcxNwToshiDh3w6iQDNz/ah6R7fZa+yhCLfcObYCz5F7PZ9bISRWOeO5CHTynIejATKNFb0fs+7
	C5XOP+o2MBtRw3ac3Qhox3Q2U0nGTCVj7qwuk0I6BCbX1HeUz5Yq737dVAhbCD7pBnZQ9jmvtWx
	qIm/Nxp+M3HJWlqB2MkJky7qaPvSdQDU48UjOdEkLklYonPkRWT6Tvg1VezO4hbh1cg5HDdHN25
	EtyvRBdoHOUJ/2W7ZAx/IygQxd4ttvZ0TwPRa/vkxLFNZzUN7EE9SzmUr4V53Tl5kHER4czSx2x
	yGmzgtoVmPDPSCbihqNuNgIQHiiHC9SV0HTtrncU5y91ka0DxmvCpu8BQVXY2Zv20YjbrOZjo+N
	ri9kZ6h1M2+U06ICS0L5yGEdhukBFEm5bm0imIRqYxEfj/Fg1+tOkWS5nB3dMAAI9WjSMx1k
X-Received: by 2002:a05:6808:f14:b0:4d6:92f4:d684 with SMTP id 5614622812f47-57a0ab2d472mr40832542b6e.63.1796306233616;
        Thu, 03 Dec 2026 05:57:13 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a350548ffsm30973955b6e.11.2026.12.03.05.57.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:57:13 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v4 05/11] NFS: make the O_DIRECT write work a delayed_work
Date: Thu,  3 Dec 2026 08:57:00 -0500
Message-ID: <25f0c4473cf0c583553d0506c2554029fd3d12f6.1796306148.git.bcodding@hammerspace.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796306148.git.bcodding@hammerspace.com>
References: <cover.1796306148.git.bcodding@hammerspace.com>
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

From: Benjamin Coddington <bcodding@hammerspace.com>

nfs_direct_write_complete() queues dreq->work on nfsiod_workqueue to
commit, reschedule or complete an O_DIRECT write.  Make it a
delayed_work, queued with no delay, so that a reschedule can be paced
without sleeping in the worker.

Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
---
 fs/nfs/direct.c   | 8 +++++---
 fs/nfs/internal.h | 2 +-
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/fs/nfs/direct.c b/fs/nfs/direct.c
index 4630dddeafa1..b355d2bbd919 100644
--- a/fs/nfs/direct.c
+++ b/fs/nfs/direct.c
@@ -219,7 +219,7 @@ static inline struct nfs_direct_req *nfs_direct_req_alloc(void)
 	init_completion(&dreq->completion);
 	INIT_LIST_HEAD(&dreq->mds_cinfo.list);
 	pnfs_init_ds_commit_info(&dreq->ds_cinfo);
-	INIT_WORK(&dreq->work, nfs_direct_write_schedule_work);
+	INIT_DELAYED_WORK(&dreq->work, nfs_direct_write_schedule_work);
 	spin_lock_init(&dreq->lock);
 
 	return dreq;
@@ -746,7 +746,8 @@ static void nfs_direct_write_clear_reqs(struct nfs_direct_req *dreq)
 
 static void nfs_direct_write_schedule_work(struct work_struct *work)
 {
-	struct nfs_direct_req *dreq = container_of(work, struct nfs_direct_req, work);
+	struct nfs_direct_req *dreq = container_of(to_delayed_work(work),
+						   struct nfs_direct_req, work);
 	int flags = dreq->flags;
 
 	dreq->flags = 0;
@@ -767,7 +768,8 @@ static void nfs_direct_write_schedule_work(struct work_struct *work)
 static void nfs_direct_write_complete(struct nfs_direct_req *dreq)
 {
 	trace_nfs_direct_write_complete(dreq);
-	queue_work(nfsiod_workqueue, &dreq->work); /* Calls nfs_direct_write_schedule_work */
+	/* Calls nfs_direct_write_schedule_work */
+	queue_delayed_work(nfsiod_workqueue, &dreq->work, 0);
 }
 
 static void nfs_direct_write_completion(struct nfs_pgio_header *hdr)
diff --git a/fs/nfs/internal.h b/fs/nfs/internal.h
index f3ca9be5e08a..f34da925f3d5 100644
--- a/fs/nfs/internal.h
+++ b/fs/nfs/internal.h
@@ -1036,7 +1036,7 @@ struct nfs_direct_req {
 	/* commit state */
 	struct nfs_mds_commit_info mds_cinfo;	/* Storage for cinfo */
 	struct pnfs_ds_commit_info ds_cinfo;	/* Storage for cinfo */
-	struct work_struct	work;
+	struct delayed_work	work;
 	int			flags;
 	/* for write */
 #define NFS_ODIRECT_DO_COMMIT		(1)	/* an unstable reply was received */
-- 
2.53.0

