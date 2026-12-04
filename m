Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406133;
	b=Dl410irMDCB1BtvYpErLS8EQB7qm6rf/lqr3ugodBf7ecl5x6+Bd+tdEet1t+dn/58mZ
	 sv58nRZgH55iD7gJF0OB0So2rF/GJjIfOIoMwBVWqHeDcE4UEo2VoK1pEtIKRHhUnb+6c
	 HzOYsbXDkRaTLmRPhyYYPlDU/4JBCDHIGq2HxNNJEt2RuwIkJIJYdndGFb0aais0kqeAL
	 6fzaFvajIPYyXIjBqTjH4CrDXJJcLS5JK5v58vnklvi2ACbn1hxwLi1CJvU/PrmD89RPx
	 R6sRmLcZ5RwF99Yshn4bnJTGV/gqsLCE9Os7dpn/2qMqT6nNXHJimJdBjPLy9lUvVNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bo60jmUUval+XlQYq2GNIj38Tvv5Cb6d1EzYFLTdIWQ=;
	b=qS4Mh9vLDH5IGK/cfUlKdffg8s5jlwO1EAKZ0QAFqx6bSTtCH9rpHvQ7q7lpVEWmxli/
	 nMbhYhf6b9HtdcbwJlwzvffvchnii+OGFl/Q07sNRX+grv3cg+nb1YoATTPxKja068Vyo
	 AdR+A3BrZMni3P5bpysa9PswK40X7UzkBgOzAmCHSUJP8QN/kqO8DZ9B4GS5tlTH/Us1f
	 mSbrIro9H5yFyNGWUO2TBLhfKhzNRK9O9IWx+ISbyG8eBfFXCez091c7c/qs6zpJnuq0s
	 +cHxekc0z8ZlFN2SWK5B72bs6bKPACjqRWTpGytnTHgbP8R+L4CUsNcg3ufq4lwkiNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=U47rv1dg;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD26606A33D
	for <linux-nfs@vger.kernel.org>; Fri,  4 Dec 2026 17:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBD26606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=U47rv1dg
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-717080a2d50so841816eaf.0
        for <linux-nfs@vger.kernel.org>; Fri, 04 Dec 2026 09:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796406132; x=1797010932; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bo60jmUUval+XlQYq2GNIj38Tvv5Cb6d1EzYFLTdIWQ=;
        b=U47rv1dgBjo4O7vupp3xjiZDuvrJvWsPPDnPLxqcpWB2/tHFWkbYLu0jSwomY9dnNV
         oVvPK6O4Zz5L03Eq0JlK3I45iHIuAoduyGOIlZhRt1EcTssa8ifDXes9BM357V798Y99
         QZ/G9/xL9omD8duJfP4tqrWI8d47M9a8I3yI0TycpvcFnVYjzfIUphHGieRc8fU5Bd7X
         2nyauzzce7uLxgGVUjq1k4wGu4099Jd+f7NnnMHNyjW8qELQ0FIXXOV03fHlHF+bvJkc
         o9JoZ/Jb+nZalv1MrN8KH7ueA109LAASYa3AmmPnKaInJ/mAPNIhFPuw/gU6IcPJGqKA
         gxuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406132; x=1797010932;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bo60jmUUval+XlQYq2GNIj38Tvv5Cb6d1EzYFLTdIWQ=;
        b=pQVZmDTIcdscB2Vjn+1HyonNhgN2KjPS2UiMooT0ffGxGNGHSxM0y6C/sRR5OnSN94
         M5VX6g/nRzqNvqV10iPdo+DxlYyM25M4YW3so+jeECYlOmgA0h5W6hpaEwUZVxXGA1+D
         UeZenICWWKXmLsD8rZFGDPHDRXk1z93k9ELv8uK65ot4JL1t5kdLVMyxf7wu/RZdRgsc
         Wa/Np/h7Mfo54yvF5CJ2sp6tPsBHrUzKHGzqHldKGn4e8bTp6t/3PV9yQuTMHPdR81tj
         gou3ydV4cNIn4OtEJiyadkFY0nXo+8PmraQPpb1wqWF1ZZ3uq9+ViP/gOJJyCuMI8Loc
         iulA==
X-Forwarded-Encrypted: i=1; AL+hErGSXCKcwe8BDCZvbc8ECm0NdMJCWAD2hmnXGWrzfVlEbqVPW2s9fxZuVKwMhEVlV6o1q0/rx7vsjns=@vger.kernel.org
X-Gm-Message-State: APuU4Z95x/MCoSVYZHFePLVXmuR8eKHuZWJB4UyZim5tEhBpxaiy0a90
	1OOJbSAv6lSg8F8EOQ20uWTyovyOjCTj8THtt6eyqvuppSIgrC88T+Q3Y9WbOXbkyFI=
X-Gm-Gg: AZFdTZeZqn/h+0CFbrClqFw64ySMPVcIM7Pa9IGMq25KXtpcb7lHfjBg41nz+nnUcvM
	8/InUltc3TQGtKre1N5ZzrRTbXZVxdN6BjR7GCOMyyIl43bRntcjr3CdHbjybIPSlwOw/H24xNI
	Jfexj+eYXpyqWLzELu/u+XAAUOVR+WHUEZZI8L2Sh9v+mCLp+eKehnqcuR6ZWNWsvd71S05EW7Y
	YSbwS4ldF9LrOdw0zyhSctfzrUNYtlaLdt0021dEnxf9wlOv+qFSNEdRIRG1cPcZeD36vTsogFg
	yhc8JKMldq1Bza1TDccDnXtpd0lSNMa4kIcjmRfDLIMeFkwrq9ZOelASxt7QPtF2wW2O5hNgFRS
	0Vu7DsRHFaG4o8giyltD59AIrXWUEsXVbzz1uMT8ZL90XHlqnh6JqaeGY7+3rP8rHJN7P+2Sd4C
	x3XhoGJgW+o8m/ucTcmArh41x5aHZiZ0xsmz8oeWRrQXTfASHd5jOk69S+7bMHTYmV0JO2RNlAC
	uXOYMcuYBsbmOcU6tt5MHhwI28LWcwohQcPKjOEOlbTOZcKljozyDpEGbU75rOia4Z60vhodDcb
	Y/miKBNvHiwq3Ht3r4eLBLm7kkhyjgJhiFXnIG+iAtgfE0HW+nuQNv6GJQH9JVxp3qqXA3hwNHc
	EjJ/4ro5uDaSeiFAphA==
X-Received: by 2002:a05:6820:615:b0:71b:79a2:59cb with SMTP id 006d021491bc7-71bf20a21e9mr2322245eaf.72.1796406131667;
        Fri, 04 Dec 2026 09:42:11 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0cd34asm3035398eaf.3.2026.12.04.09.42.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:42:11 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v5 05/12] NFS: make the O_DIRECT write work a delayed_work
Date: Fri,  4 Dec 2026 12:41:56 -0500
Message-ID: <f97464d6a00264f3d08df0740f6265abce025d89.1796405840.git.bcodding@hammerspace.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796405840.git.bcodding@hammerspace.com>
References: <cover.1796405840.git.bcodding@hammerspace.com>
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
index 274ed8aabb78..2dd78fc12e2e 100644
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
@@ -748,7 +748,8 @@ static void nfs_direct_write_clear_reqs(struct nfs_direct_req *dreq)
 
 static void nfs_direct_write_schedule_work(struct work_struct *work)
 {
-	struct nfs_direct_req *dreq = container_of(work, struct nfs_direct_req, work);
+	struct nfs_direct_req *dreq = container_of(to_delayed_work(work),
+						   struct nfs_direct_req, work);
 	int flags = dreq->flags;
 
 	dreq->flags = 0;
@@ -769,7 +770,8 @@ static void nfs_direct_write_schedule_work(struct work_struct *work)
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

