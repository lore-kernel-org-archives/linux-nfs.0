Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474833;
	b=SevBaYgYmq9SjoaaYCAtDWF8tDRE2gmxhw2JEe+hWNrcB1A3NTCw/9iB9Pc75HbFwd53
	 JJJS9dusPNRV0ZZYznbEtff+AjgDgT/+KO8ma4/BOi1H6cEqaOV0h4Ci8IV8rOCV6yWR6
	 Pcxks5dwkoH2UfzOqeGeKXXOiV9c/g8DXULTqbxjOSkRZgpq+emTAPnULqqgFdID5WQIi
	 wR77RjuhRveqCo+kJfptyRfXursnTb4uMkMEfA77s4nRt0PpbyZ+pOCncwdDinBWRXY6S
	 7LqQFS6UepYEIxs2nSLtD8lEF3QqIGVE2LybTwDmDAM3lRkL1lmxTzjt8Ok/KPLdcNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474833;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rgN2dzfa43axd501OrMMKAQHIMLjYuuW3siuIoxcXU8=;
	b=1WLD7L9MIbYPVU/imZYI+bPSMHCRNDq5iu3fatemYplcobZuf2TnYHT61MdsNb7dJpRJ
	 DQDH0wYEiRg7VLGb5pXQiMpdxgUWCZXdxah2j6DpmXCZjzdflc9Ds4DZD9fipEiihjYjb
	 v+5kNBrioJgg9rjaSDgFPiLpR0dOinrgTkDNcDFfkPOVeaoH4XzbY6XLDijSnpPVATL+T
	 1fgPB1Foa+8hw9Rr+pY/ZmCAjwaCV0CAYOBWnpm3wd7yaEMT6w8a3KvWQwG/mGrXfx40a
	 Pv1JPNezD4/DDXEP876WRtl2tX6vOCrh+tHDrFYfT0wnWQix1c+AECLCa0CgIJBaxXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zz3uTfRA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C13FF606A31D
	for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 02:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zz3uTfRA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25F8A1F01567;
	Thu, 17 Dec 2026 02:33:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797474833;
	bh=rgN2dzfa43axd501OrMMKAQHIMLjYuuW3siuIoxcXU8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zz3uTfRAonUe55cd/Ywzbyi8/yTZowHei2P1x4CAn8ipB+6630w/CLGbJ+fpvETbe
	 juYu5XPpPzd2tY8Kaz2EYpZAVxOAUdUFsMztDhtd7cqKrh5K+F84uj9gCilTAKO9eH
	 SVJEHlcafcaX6Y/HHn/PmmnA/mwdauNMboAJScE7K7uxVehX8TlzmgbUvGDvm2qL4l
	 REzimtBhzCSOs6p24MJzW+x+fKVtMf786cSo6XSOZrYJFyw291+EkZoCjmKbiQ9P8P
	 RxYCm5UBdYgrNXK15qc7nj8UIygumBoJygl7YChP5KHx997ZkVhYdZLI+NDaGwK8bV
	 sXMIvMlrbY2Mw==
From: Mike Snitzer <snitzer@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>
Cc: Anna Schumaker <anna@kernel.org>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH 1/2] NFS/localio: wait before a retry of an I/O that failed with DELAY
Date: Wed, 16 Dec 2026 21:33:49 -0500
Message-ID: <20261217023350.74607-2-snitzer@kernel.org>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261217023350.74607-1-snitzer@kernel.org>
References: <20261217023350.74607-1-snitzer@kernel.org>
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

LOCALIO maps a local -EAGAIN, -ETIMEDOUT, -ERESTARTSYS or -ENOMEM to
NFS4ERR_DELAY, which has the same value as NFSERR_JUKEBOX.  For this
status, the flexfiles error handlers restart the read or write.  An RPC
task waits in rpc_delay() before the restart.  LOCALIO never runs the
task, so the handlers now skip that wait, and the retry starts at once.
Also, the retry runs inline in the completion of the failed I/O.
While the local error continues, LOCALIO retries the I/O without a
pause, and each retry nests on the stack of the one before it.

When the handler restarts an I/O that failed with NFS4ERR_DELAY, retry
it from delayed work on nfslocaliod_workqueue after
NFS_JUKEBOX_RETRY_TIME.  This is the wait that the NFSv3 handler asks
for.  Other restarts, for example after a short read or write, still
run inline.

Fixes: 79025f8ef6bc ("pNFS/flexfiles: don't delay or restart an rpc_task that LOCALIO never ran")
Reported-by: Trond Myklebust <trond.myklebust@hammerspace.com>
Cc: stable@vger.kernel.org # v6.16+
Signed-off-by: Mike Snitzer <snitzer@kernel.org>
---
 fs/nfs/localio.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/fs/nfs/localio.c b/fs/nfs/localio.c
index cfda82ffdebbf..2e5ace993aaf7 100644
--- a/fs/nfs/localio.c
+++ b/fs/nfs/localio.c
@@ -39,6 +39,7 @@ struct nfs_local_kiocb {
 	struct nfs_pgio_header	*hdr;
 	struct work_struct	work;
 	void (*aio_complete_work)(struct work_struct *);
+	struct delayed_work	restart_work;
 	struct nfsd_file	*localio;
 	/* Begin mostly DIO-specific members */
 	size_t                  end_len;
@@ -692,6 +693,15 @@ static void nfs_local_pgio_restart(struct nfs_local_kiocb *iocb,
 	}
 }
 
+static void nfs_local_pgio_restart_work(struct work_struct *work)
+{
+	struct nfs_local_kiocb *iocb = container_of(to_delayed_work(work),
+						    struct nfs_local_kiocb,
+						    restart_work);
+
+	nfs_local_pgio_restart(iocb, iocb->hdr);
+}
+
 static void nfs_local_pgio_release(struct nfs_local_kiocb *iocb)
 {
 	struct nfs_pgio_header *hdr = iocb->hdr;
@@ -703,6 +713,16 @@ static void nfs_local_pgio_release(struct nfs_local_kiocb *iocb)
 	if (task->tk_action == NULL) {
 		nfs_local_iocb_release(iocb);
 		task->tk_ops->rpc_release(hdr);
+	} else if (hdr->res.op_status == NFS4ERR_DELAY) {
+		/*
+		 * The task never runs, so rpc_delay() cannot make it wait.
+		 * Wait here instead, and retry from a work item so that
+		 * each retry does not nest in the completion of the last.
+		 */
+		INIT_DELAYED_WORK(&iocb->restart_work,
+				  nfs_local_pgio_restart_work);
+		queue_delayed_work(nfslocaliod_workqueue, &iocb->restart_work,
+				   NFS_JUKEBOX_RETRY_TIME);
 	} else
 		nfs_local_pgio_restart(iocb, hdr);
 }
-- 
2.52.0

