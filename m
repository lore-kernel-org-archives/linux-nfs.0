Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734714;
	b=WoooA+mg9w0/uCgpJCx1CM5vkY7pZDt+Qt1YYlWi0HnyC0Eyb4vkW1bg+H11eozPkLzj
	 dCp4RwIYlJvH38P75qKI8RABgPUSSGyHCAS+hH/ClpzVuHY0L9xvhfWrkqRqweKVo+xe+
	 NAVfX5vx6EcgMSBGTZCLM4m1T9g0b7ZqJcwP0YrF7E6GW4zcALNy/M3dBdX5aCqP3YB66
	 biRl2JgyXxCy1jGNoXZJvI4dIW2FHp2Z11uibIYd7MudS2UheJtgsXSlrkwwNS32UfwYr
	 9czlORKIc5dQaY/pJ2Htd5cckmC9Fm98PujQqRyBPEyfz8IpV0ropOqYjhIOfIVOaTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yt2lBQECX4d12Z7nk30/076R7NYG/giT8ABogDgNUFU=;
	b=MypakXtZk76R586DGnkJcR0lowWaZ5H+SH+OWWLtrzghP2EJfFbhqESfDAgHHZw7w9wg
	 GsOgDyNcnFRzUIoZFkk444Vd/nhcjCzdNO50zO9Ub/Jsr3pfUxHn7qJS1/DP0CEsuc5kF
	 sZXRmX5nhjGHw9jivVIU1dKT/PUzH7Flhe7VDbPUng6sduHCRwcmZga9vFvdRnTSP+eDe
	 p2Q2NlQfzrPdilrXV2GWQIahC2nsWV94O14gaevVGEDBw+Dw70KsemLCphkScMqFojPqV
	 JO60MLVqZViq49+dIYJcOHxSyHqFrw/zHmE8QVoNSyxogsDB6l063c/IjB9yi1TvGvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=Cy5oSWDj;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30AFC606A686
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 12:58:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30AFC606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=Cy5oSWDj
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71ae5389c00so2757510eaf.2
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 04:58:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796734713; x=1797339513; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yt2lBQECX4d12Z7nk30/076R7NYG/giT8ABogDgNUFU=;
        b=Cy5oSWDjN8sHbu15VCGVu0ZqksaNyVBO3YuupQ14604vwqUK0Xlf8yuwwkn+EuYCRk
         8IbR1ph+p9Ot7zBp1M2FyXjuoHOcpOjn932BMic3VHWQ620TpenT2qsAXQZ31wWhap7c
         CXTcws/rtgsxUPsHAXLW+QKr+mFjijipqXKPoDx57rv+1OHFC4qj6eP2Kpl66JAa5S9K
         NUzMS6GzJjkQiE3XAWEVgOHnNX+N3sK7rkhsqG6N0SKM3uyzN5k9WElIidZ4cer/IkdL
         fg/3A9uB2F4/jeT+TV41lzFBzUbo3BdHjAtAJyiSL151nXx5E88pCIBXMibpiqi/aE8J
         t7Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734713; x=1797339513;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yt2lBQECX4d12Z7nk30/076R7NYG/giT8ABogDgNUFU=;
        b=r0hUmitXJCZf0k/T5AHEpJugYAkR96W598CZm62gbVHb1oVVZ40XmW4VVBGesieHC0
         AH1KJQKwOdlj/4ZRXcfM+F9bNbxeuJIzKamr9C4QvO+x0HC1U49WXkilobtHp2LEmfyU
         8koQ5ZJ1xQjW2jm+3bpaQka1Cs2bcLzsHOHlEQ+2g9/eD1lbt4LDK0FZm64O8JsZwcVp
         rGwCuazIH9ZSNKVQpZ6vRdoq4RfFE2/zQGm4BhbkhMYUdCCy/sWSJu6GqqnR10pm4yrQ
         XvlReObyA5WB5bpCoA4ie5sCWaZhzJFaK4CVwOhW4mWm7Ivu28rsiX2vAOfhY2x5Emob
         GN4A==
X-Forwarded-Encrypted: i=1; AL+hErFFPE1qex/Vak1+rn8kgrThgxLCmDH/UijFHXY+YuKVhdn4BHQsH77gVsKSNKC+6O0DWKgWQANYITQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Rmmko+vrTc3cb2zIatwlkWXM0vCZgyyGWFXi4PU4uXQewBNCM
	Csf1k/pkiCD2gFmsvJFk+EkuAGmgykvS5azO3g/zmZUxKwGsDhNv1NAgK/f06GWQcQ4=
X-Gm-Gg: AZFdTZdHVsvLNPtX/ViVkUwXHkiVTVKFLL6Pm4bh7kjlcbM4aunkgU+hvdLyjhN6zqt
	e1OgDXsftHVSc+u5kDzeIakO+LkLCoZHQ7e1ZqHWMqAJhRLG6KmXdUPNUczMY967orOHH1BZplM
	CirBL4zXYLHWhq3Orf5O0Oc/zn5a4g/UR544ASfOjxEPXhHWwOktrJLJDLiI2MVgcA+2mXTNtOI
	TEs9pDIS7UgQjH9GuR03Rk00HcwGY+IbGF7yfgaz92viukbMAfBU2zyMYS+FFyN04Ud3RhBY07G
	34nPXzkSO6tAAFnKj5MS4YfC5mUIFwMeNQn5In0gRy9uNlZ9Nph50vgYXh3cJjL2tbb5Rusx7gv
	Gh7g1Cc9pCX3hnXqpTldneZSs5DyTJbsAS9s2g5e32Cs0trYzy1G+6CfhZpq2c5lAhfELhVCBkm
	8V4QKJoheeNMmT3461PYXphsx9PL9+2jnx0MbQ8/Han/cLR1vJvrWU++QzU4sKBDBE8hmIteOpv
	fbm23b7hXsZARWCbMDwG8cVwhEzDY7XdZ5sdwnz+LvhKA3Kj2g3mlaqTtyQekdHctEbNbgYiTMd
	c/Lo46CBQ/chyWWHQWei3DGAgcXTYiCvapMs8tI1XYQfhAILi9Ag6kpfXT04tn0vYlFyadcDTyb
	5IdnodBDv88IllBMWDA==
X-Received: by 2002:a05:6820:f033:b0:71b:cf16:7920 with SMTP id 006d021491bc7-71bf1acf6a7mr12448289eaf.4.1796734713051;
        Tue, 08 Dec 2026 04:58:33 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f82f1efcsm14239908a34.13.2026.12.08.04.58.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:58:32 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v6 07/14] NFS: make the O_DIRECT write work a delayed_work
Date: Tue,  8 Dec 2026 07:58:15 -0500
Message-ID: <4b92fc8a6bf4808f72197b1275f074a497306315.1796732784.git.bcodding@hammerspace.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796732784.git.bcodding@hammerspace.com>
References: <cover.1796732784.git.bcodding@hammerspace.com>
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
index 1260679ba45e..309eaaf51d22 100644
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

