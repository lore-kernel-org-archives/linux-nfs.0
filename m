Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306236;
	b=4UwL6GxoDOT5c/D5MxtCN61C7sqR8w8Te7emPtwaTSnFXwKz84bw1NJWid3DdEw/m7FX
	 +jAGYmQ9TfDAXYCMotyAvkwuyZkadnabHM09KYDNM7reXzUHTvCRLxcdC698s8YqT+fmn
	 AtBJyvSKn6eIkBZRP5iDK7+YZp3aYYlkn5tiKFIjl/bWxA3s/kk4lrBAK2F/UvlYSloDC
	 exrwKDQVWw5Y4SALGNTrpK9NMzrCnS5Qr70sxS5zq0WsOq7WZeX6B2+Qmr5TZO+mFrzoE
	 ME0no7XOg2XHK1vLEwhY6edZavhruJsXM3yvYL/ueE5Ztllg7MRN8HeOuRRmrjDBjFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tCQMq/IKnETQPx9DU5gg1M+pquBU0vBDdK57CG3Fuko=;
	b=iuOejFOzCvv+Ycw7rEYELA7Q1xwbvrvf7L7G5mkn4Gwlxx01kidQfHeYad8W7sIi0mra
	 87g/WKF6pWO66vbc/0KjnKs66c6JNawAmNJpD+n7thInnzAODyczwbtmrVvnYWekIU4I/
	 6TyxV5WrXXjRlVMWJSTkruEp0g3I9Xr+AUPYTSzz6cRAVysqyHSEn0WdvwM0GeDK52cm3
	 OhGeT5JWUK6CjBuHn8otI+710uCyPIg/AXJU7X3C8GCQStdgKIf1Aekjv8u+wjPPRsNMu
	 blOf+SgL+oHOTbcq6WaJyHH1Wa1iyx1BRfRdWB5Zob7NvCFAFsL9v2ohq+hsQpCGmsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=krHbkCYu;
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F45C606A33A
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 13:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F45C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=krHbkCYu
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-53dbe9b8d6eso903700b6e.1
        for <linux-nfs@vger.kernel.org>; Thu, 03 Dec 2026 05:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796306234; x=1796911034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tCQMq/IKnETQPx9DU5gg1M+pquBU0vBDdK57CG3Fuko=;
        b=krHbkCYuO8K8g4ntFm4jNsxC2kfbULkpgWpEFR0DHNE/ErRQsjO3HbUO5okV54hmF1
         P0Ms35lqePIP78HO2UjjU/Gwb5t13kYcOp0lx7dvYBBCVYgYWQVMnNTM8oUmNzidicBZ
         QZXjGhxWEa8bIagkqiB8qTk5+SYBQ3k7V7yk6e6iUhLrQVNUg9fEs0y+yV177AALXmgB
         46nfwsUma+afFfzCX4E7q6I+URXc6j5FbeE7Ue8q8DuFdXwIQI8MFQz8otTDAqylJsGP
         3o2+v9Hyf+CX/9pTkAzNNppLMELAV4T1B7W4BOZxPM/wYdeI1769ZFpvvVXglYRJudtY
         mlUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306234; x=1796911034;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tCQMq/IKnETQPx9DU5gg1M+pquBU0vBDdK57CG3Fuko=;
        b=D0BWpestfm79Xv8A5gBPjk6DyhnfUSYl0xH+TQ44K4tR334wUk96qzQjBcnn+45lqX
         FdTJp+0r+jBagZlsRTa3bjgiksvzelVzBcmZXH0IFEbqGpYlkErVEeiBzFx3vURXVg+p
         r6xywdImfGwK7E5b/oZQbCGqlVfsrFNB4U9yt5Pji84n7Jn8v+Sr4hi1GFBTGgZldD91
         p9kcwvqvLrAAG0RMhUSEHS0z5v4dCADNjlVb0rvfiOkSCm6fHfHe5NiJmuwzoaVz0qd+
         jWJAAYMdA9Gcqzc+pTW7PqAmkMqJhhwuAnGIsy2a3I5iX5lI8dKfm7NIlkyvQOHtbsnC
         qJHw==
X-Forwarded-Encrypted: i=1; AL+hErGXsUUXl9FiKRfQSVzbaOMo+GYJ+hdKPqWhxEG3NrcDXABDgTzo3Gohv2U4MHdLI8a8hbupYyhvLh8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yNGb2F8ShhjIRjjjVcooAB9LaPzQZOxHmo6job53vlby5o7Tx
	+4Bs2jAy73SCPWC1CzgcSmSUVkMEwFWE8o/H8gXyv/hVjWCjCalPUSbTTaiptgvhWw6LLAtopBC
	JOP70
X-Gm-Gg: AZFdTZc/oLBTYmveTBzXXnilttgzopUfWG2GMmadMXBMudpTF5JJRi73ElVGJGkmzfw
	EARHJuKt3rLlnH/SiqqFF11+kgzR47UkIzIFQyAGatUF62NszJl37SutcCLSSQH7YN6i+oy7v8+
	QXuFirvRt7CF02RWjV5NAGARxzmObCGTjGEOY5c7gOVTa1eWsl/0jMWctpe1zu8QYDMzBbZGQhb
	879tDZoBH9UO5glGh61EUEn+GemGMKEgbLxa8OTssCFCk6ds304RmaVoUjAQPUiZMr7f+go0k/H
	9yLW+6oEBrfY+u2pbY/BpcaPZrrvmPqXv7FpG7sGtRqw/AVcn8b28Lhxl8/afjTCHzppZGsqMTA
	ndXJ52k6DsCxRNcuo4Upg0xkvm4sT3oPPChtAHLvgXozdVQuYkhalaatairEJEqgjLLq5t3nHam
	E53Rdiw5WhW7Rkrxq+fSa53DIowsCUKrnH82tGho7OxekDMq2xeSLeuFyj1uosKh+jkc5TjKd/+
	MMPzCRmDX3rSG4GFUaTs+zkRnLkH4JkpoEuxzkvxQ7xvEnbiBa1PNS34l4oXVPGOASSoeBPKMxH
	2nFL+bCnttpsk1E8V83Aeuyka0nJ43VRBFwP/c9QImtI0vmHP0NniHt548zY8qK7UC4/7VIU
X-Received: by 2002:a05:6808:c138:b0:4f5:214:fb96 with SMTP id 5614622812f47-57f07dc6773mr1421487b6e.42.1796306234540;
        Thu, 03 Dec 2026 05:57:14 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a350548ffsm30973955b6e.11.2026.12.03.05.57.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:57:14 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v4 06/11] NFS: wait before resending an O_DIRECT write that was refused again
Date: Thu,  3 Dec 2026 08:57:01 -0500
Message-ID: <642efcf13bdb7118b9b84052e85d0fbed2e1799b.1796306148.git.bcodding@hammerspace.com>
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
index b355d2bbd919..efce806c2a95 100644
--- a/fs/nfs/direct.c
+++ b/fs/nfs/direct.c
@@ -633,6 +633,11 @@ static void nfs_direct_write_reschedule(struct nfs_direct_req *dreq)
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
@@ -751,6 +756,7 @@ static void nfs_direct_write_schedule_work(struct work_struct *work)
 	int flags = dreq->flags;
 
 	dreq->flags = 0;
+	dreq->work_delay = 0;
 	switch (flags) {
 		case NFS_ODIRECT_DO_COMMIT:
 			nfs_direct_commit_schedule(dreq);
@@ -769,7 +775,7 @@ static void nfs_direct_write_complete(struct nfs_direct_req *dreq)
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

