Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734715;
	b=RtglhOdGOQjH9Ut+3IGIpQzls+RAELwV9mvDW5A8cdJfrlo+K8D2K/ggAKqHBABwMcvv
	 BYCAxQsMauTUYhPVZfHHlLJpZLfIRcdAmpYWiVALCMxy0W5Ziv1Rpa6S7oA8A+62z+M8X
	 3hVb2VHGM1uC+vVwMDUGuAcY4VfSeuOPAnJ4rKZde3IWqGeyOvx2WBhpY/UTUFiWAdpy/
	 irKSX2jYb8aYhY3AokzFlB1jcK1YPN/Z/niWW+4OxTI/X6BiwCimJ3t9C+QmpqiNF9Zsy
	 +DTGgyL9qy7+/4WEXzAwo1AqDeeYDktgcZ5YMNB1FH57Q+eXe1b4fSJGUKrJVO+Llgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nwl0N0c8qE4YEPpXGsD15ejZlIJFcpDDkUB91pujsQM=;
	b=EPQjZ3aa3FjbDFnGtaorNKG+NyEoB9+lBr0ZaE9Hf3BPj46AeZKxFBHWLgj3FmLv4pV1
	 bL3i915ryv+beaG1ewkgd56UtCZy5T/WcjdaLvzA3zpfiC7LBnOQOR28XfRcxjh5gQNZT
	 2t93ZSHKqf31PvWhP/Sezjt3Dt7BDJCypD1CWtul074d+R/8evqPMp20RPpfNouqxdYaM
	 yTQ30M/WMOEJZ4c8kJGQ3mY+s+cqWaGled8RA3Hj0bNP+ZJfDlQhxP8RApy8u4PYULjTv
	 4hOd4zklomqf3WRoDXBzFWMnKz5s6ykMCPBW822Nb558smY4uLRXB2VVPWsC4fMmKhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=knlU8AFf;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37009606A686
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 12:58:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37009606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=knlU8AFf
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8629c7cc36eso2704491a34.3
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 04:58:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796734714; x=1797339514; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nwl0N0c8qE4YEPpXGsD15ejZlIJFcpDDkUB91pujsQM=;
        b=knlU8AFfwbzx7tTYtogrpn48wm2SZ50kYl3ZbdDZebZW75NlWXyvh0Fj1PkoM2NylK
         lZqFbW9vADkxijPCxD2kA9B1PidqSiQaqYJ80xXdCeIHWfwhXBsxiIidcpeZizkC1qV+
         TJXEwBEt9ikDqm7Vo8w+0JGQncvTD+YkL7Jgu8Ycty5AN5Wbi3KPB5HEOqg6SkZ+4NVO
         vEFOl41Jg8zR85CMgdzz6dbx7IRqAdNP0s8BF8M14zR0nG7+N8Fm/6ZtEI46g4Zb/5mQ
         W71nYq2klSKgeRTxmIEaO4lFsIprsLfYZgrrkGurqJMvJhtObUBmLCYr7XKHaRjK9iQG
         v2nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734714; x=1797339514;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nwl0N0c8qE4YEPpXGsD15ejZlIJFcpDDkUB91pujsQM=;
        b=nRueokO/wTv4uNFbnIYEeCJil+gWvrjbtzL0AkuR5eyXYvsqATbvks7nA3nwenv6Qk
         /dc9aRsqBdDeRAJM+E6NeSa0eHsBbKUPu2FxEfEV6imcnH0F26j5z4tKF2aZ1z/kCPTO
         VE5QASgOrx0Bi5lGVSuS7tTGpCMxG/IR2VFj7VOdm/MdQN4TyBjR8hYw9kHeIEpqfe3/
         rh+iRvBCinp4uO/o1AzlHYT1fUZA5D2fw69qsTb6PJboZl35vHeEPJ97k6UdDvwJRs1x
         T2EENAKB5Uprd6lm50qErXYFUEj5KObS5kBWjdNFstifhcSohVj7T5JgJa+khqqXYxex
         16tQ==
X-Forwarded-Encrypted: i=1; AL+hErEjcS7lE/mutiC4A4Rj2eXIzE7ixAYv01cFBVnwVp2f0yUsOY06vPpipKGC2Wy+H1qxHpr0e9K3bmA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rocXKkbHWYN8QAA9CmbkJQYq0WnYKbm4WMjQggePuEy68RfVX
	q7eORux+JduqAeEXaJa6RXAJXy4UZVjAdJP1MzlhTkz6Mdpbq6Nezi/PYY3iH4nqQWs=
X-Gm-Gg: AZFdTZfMjtBZwQw9QlNulgrr5z+81JRMeCUE/BPzN8Xh8fS/yW0x3Wyu0H3RFrodfUr
	oRtysx0toGMU5++ih65BGnVhAYRo8O9ovorny34zK3zrlv0DRiZvYFjV+qa8ftcEEtFGknM+Yc4
	ijJA3+1TaOnuPbPSrIe/OkofwKWDj+1jL+ya0X5zaVQECmCEGKc5OIOth5PWKrcPLQSewkuRsGL
	mtDGwxkga/zxI4+C2mAorbO20y1FUjjjyFQ7zTAdcxC32sja6bDXE3ZHVRBEe9A5dG3PZVwreob
	eaTzWcYemduWJy98ls2lbWf7XhmF8X7gnPGwFs813zgo3zDMfCJ42G6cHC+1eEFAjwsjEXGREYJ
	csK4VUmC6fpOUexVLb8LEBQJOM06cgEdIHBWiVRsuwRFMScRIl/KKA5Atxx/dgOuRvOqDfMxZzN
	DGLfA/h+hJQl9rtUqV0MHvpq36mVgv32tbc3Txe7z/AzfeQDj+AJopd79AazAGUAHJoM3sbyKbo
	ogzQTPViRgXOjy1evIHUgt9yEUrcIa8ePYmPN0tVAjeA1rlAWf/la63TZJlFbg/ykCmwRQaqh7n
	kvhWpQRF3osjL5ON9ysS2LVyXdziVIbA3Awc8dRVLxczvRgQlTXZMCpt7AlRUiQiZ+SeshyObxP
	CtWcr9VXLvgZrMdG3xQ==
X-Received: by 2002:a05:6830:4ac6:b0:862:9f06:8663 with SMTP id 46e09a7af769-863f89cffbbmr12798918a34.10.1796734714028;
        Tue, 08 Dec 2026 04:58:34 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f82f1efcsm14239908a34.13.2026.12.08.04.58.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:58:33 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v6 08/14] NFS: wait before resending an O_DIRECT write that was refused again
Date: Tue,  8 Dec 2026 07:58:16 -0500
Message-ID: <46dba3aeb878e3bedc30d1b24e8f9a09068c2df9.1796732784.git.bcodding@hammerspace.com>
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

nfs_direct_write_reschedule() resends the requests of an O_DIRECT write
from nfsiod.  When the resend itself gets -EAGAIN, for example because
the layout driver has no layout segment to write with yet, the requests
go back on the commit list and the work is queued again at once.  The
worker then resends in a loop until a layout is available.

Queue the work a second later when a resend ends with -EAGAIN.  The first
resend of a write is still immediate.

Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
---
 fs/nfs/direct.c   | 8 +++++++-
 fs/nfs/internal.h | 1 +
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/nfs/direct.c b/fs/nfs/direct.c
index 309eaaf51d22..7889e76c53c7 100644
--- a/fs/nfs/direct.c
+++ b/fs/nfs/direct.c
@@ -635,6 +635,11 @@ static void nfs_direct_write_reschedule(struct nfs_direct_req *dreq)
 		}
 	}
 
+	spin_lock(&dreq->lock);
+	if (desc.pg_error == -EAGAIN &&
+	    dreq->flags == NFS_ODIRECT_RESCHED_WRITES)
+		dreq->work_delay = HZ;
+	spin_unlock(&dreq->lock);
 	if (put_dreq(dreq))
 		nfs_direct_write_complete(dreq);
 }
@@ -753,6 +758,7 @@ static void nfs_direct_write_schedule_work(struct work_struct *work)
 	int flags = dreq->flags;
 
 	dreq->flags = 0;
+	dreq->work_delay = 0;
 	switch (flags) {
 		case NFS_ODIRECT_DO_COMMIT:
 			nfs_direct_commit_schedule(dreq);
@@ -771,7 +777,7 @@ static void nfs_direct_write_complete(struct nfs_direct_req *dreq)
 {
 	trace_nfs_direct_write_complete(dreq);
 	/* Calls nfs_direct_write_schedule_work */
-	queue_delayed_work(nfsiod_workqueue, &dreq->work, 0);
+	queue_delayed_work(nfsiod_workqueue, &dreq->work, dreq->work_delay);
 }
 
 static void nfs_direct_write_completion(struct nfs_pgio_header *hdr)
diff --git a/fs/nfs/internal.h b/fs/nfs/internal.h
index f34da925f3d5..5a5c1b960546 100644
--- a/fs/nfs/internal.h
+++ b/fs/nfs/internal.h
@@ -1037,6 +1037,7 @@ struct nfs_direct_req {
 	struct nfs_mds_commit_info mds_cinfo;	/* Storage for cinfo */
 	struct pnfs_ds_commit_info ds_cinfo;	/* Storage for cinfo */
 	struct delayed_work	work;
+	unsigned long		work_delay;	/* jiffies */
 	int			flags;
 	/* for write */
 #define NFS_ODIRECT_DO_COMMIT		(1)	/* an unstable reply was received */
-- 
2.53.0

