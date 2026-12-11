Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026658;
	b=re1sfQwBonT0NZSvZXofn/P9axGCG/iCxdDYN5kwL/b0T8qyWskCLa3LPX16c2TboNDX
	 Yg8VSGEtz+dW09H9amfXg+LAhrznFT3ctqzjWqs2RwVJZyfaUIpIi85m/puqR4rb+D9HP
	 HTBBYD6DQQAhBY2MXXB0Q2+2P4AsP27NUcooNITQCvVXVq5Lp77Lehf6MUCxXhX3d7+6x
	 SeZ36DY718nlLh/7WvAQCwhromr19cOQk1v1nP1IuaJUWh8Hmp+drpZ929KoKfFfWR+Yc
	 nOyrxTVf4v7CWIzORrl/+zxBJxRP2gSc0mIrcWc6PcPL3iLOP6KZtbf+rc0GqcC2JBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2Xb87ZNpWYZBhSnufqCNIel9SX8OCbsG1bK10Mv4lcE=;
	b=JRmors13yTVs01cNE4kIbVNOHkHDRLrsr5UMorquyOYvhlEL37XrryKzyW47QOUlte1M
	 nHPZIY+BzY2r9BL8fZofIfG8LTmXxcbhFZsf38dsVGwBOcOFoqESSb4Glw6Y5CRmySFnN
	 D9xuGxgVVFeh6VOzZWkxKpW8qH1SEKrl4YfszkQwdb10yVP1/6X4IDaV8YRR/ra3UdVUs
	 ktjmpLArroBg4XPUjG1csg6ak/ryrUwyp59sBRyWIfIHsI33Oe38LWNELGdMIG+Wgj5lE
	 CeuhnDg+eF9wXuNplJR+ZS/H3AQZE4ZBBumv0w66RhRJ+IUGPmlEngDcbB8FfqJGitw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoFUyJta;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 612AB606A325
	for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 22:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 612AB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoFUyJta
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f47b6d9f93so9631305ad.1
        for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 14:04:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797026658; x=1797631458; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Xb87ZNpWYZBhSnufqCNIel9SX8OCbsG1bK10Mv4lcE=;
        b=qoFUyJtaOIYg8oYBj08E1bsI3RFuiu5bwXlfvynrqfsw+PeAn7VkFaJ5grzbhuUtNN
         LjsNVmUKwUeNrbRcSOr8MI0HEtqCfk8LRvBwsV99Xx9DyQftxDgjXO+ppoVyzCPy4222
         7KhzVovfA4aksz5WOUBtBCQJ0/kqXqDuUI1sanGQz1HhelXeXxzuOAMUzy6ykS1M1556
         MLM2mIt3pFaUAwCUX+Xva7HxNd+y9WUZKpAuPyxy504QmWtVgiNYWZKj2/TBC4BlLCqm
         Bbl3RqIYbUhjon9GQlZfHw88C4jOsUpb5WDkiquTbNXoiIcWw2tgyfdhubgyhCthgvUm
         Rqbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797026658; x=1797631458;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Xb87ZNpWYZBhSnufqCNIel9SX8OCbsG1bK10Mv4lcE=;
        b=sqgQAdKfc50EicNYTTnBZWPMCRxmC+JB+bGqn6xdASguN1p8+cz3XEXaZu4YvJC59t
         DO64WR82akJ6oTdUoj1qPJNh5gC9p19guDPQ8Gmc08CH4JuhVvwAIm58q0S2+a9D94rm
         JcfWnf9EESDjeLna7pGS0rqZ+HwexBYNKn5mSD/3Fpx8ocyNCh3f1qY2sDYp2ddBaByE
         cDUbk6lZtRNF8o8XeF9fxEPquTYzWyfbBhLHjva5FMht4oCddgqTgPe+RVTDDOOWXBPP
         kPWt7vYDtdp4Y7iLZR7e+cEg+9XBv9tYQ1S7yNw8ttQxPWiYUJIpbrt9aMyQNcwNXS+8
         N0cw==
X-Forwarded-Encrypted: i=1; AL+hErGxUQt9ZUH3yWJ0Y9MHskxW/hLQeM3+thxnDciACQRhknIC8BDBY+2He12RKSw7vnbnIvVSgfYNBlM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOrqCX1eX/2752NAatIiPi4Cox4nCqOLlmU3bokjuihOPIhS1s
	F9oo9NYY6CGrtyGL3L0k08iTw1vNuqna2MSh8v3RYo+p2mu7lpcMk3XN
X-Gm-Gg: AZFdTZeDt4Kp/d/VoqH75iEqEPWQPyyJjxI+qyRvZ5Air37Jm807nnPZ1t2CowUFR1p
	QsfEM8g3GHKitjVbA9Ls/YBSEJB+dcfBrKq3D0Z1T0nyb8PY+T+B8qFCE8SW/f1NS4h23YLEb5y
	z6AqSH5TVl7+upVetccAHS1WX9Yda4i7+r/b9YjRlpmLHtHCQJtJGzGwfvmsrOU19QMq8lAixc4
	U9jZA343iaZMw2z65EfqWgHMzT8BjrBKegU4fccnSM44adFWa/cmDNGSsIwpOdI+tG0y1NrwvkI
	TLEFwQGl7yquPOtoQRx+orovueEw7jntioPxFb/d2q9DClOxlOn/FBsRAN5ZutAoMwvTAUC0d0Z
	ppPLHhaTHcLQgr+J7gO0eRAhwV9qY/Dtik1uyKDe9yj4D9zPDb+TUM5QnmrZJFnbIVs2EYiI5zO
	UdSBq8yk9DFJ5adxBGqg1SMm48SLK8Q5zSOp0MjOIs/wz+0AKPHGOPQDVZ/2X2XmpKmx/xiWlc0
	oq3xIi5214qLx9WopIMGJjbihg9m+IocMAjPiJXRbh8DjNabI1xeSodSL8RFj+ZNZZHkL61bftS
	YzfytmkdC6FO2USQubC54kW3JpBYhNyfZnyLSDZNKCKBeIieSxTSCURPoUrJM7dqf9SfAArhcTI
	BJM/0AzVd
X-Received: by 2002:a17:903:2b0e:b0:2f3:feb7:1cf8 with SMTP id d9443c01a7336-2f47ba0c5admr38535835ad.52.1797026657537;
        Fri, 11 Dec 2026 14:04:17 -0800 (PST)
Received: from nfs.example.com ([167.220.110.4])
        by smtp.googlemail.com with ESMTPSA id d9443c01a7336-2f47d9763c5sm26655865ad.22.2026.12.11.14.04.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:04:17 -0800 (PST)
From: Bharath SM <bharathsm.hsk@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Chuck Lever <cel@kernel.org>,
	linux-nfs@vger.kernel.org,
	Bharath SM <bharathsm@microsoft.com>
Subject: [PATCH] NFSv4.1: reselect session slots after migration
Date: Sat, 12 Dec 2026 03:33:45 +0530
Message-ID: <20261211220345.34826-1-bharathsm.hsk@gmail.com>
X-Mailer: git-send-email 2.48.1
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

From: Bharath SM <bharathsm@microsoft.com>

During filesystem migration, nfs4_begin_drain_session() waits for
already-allocated slots to finish, but tasks that arrive while
NFS4_SLOT_TBL_DRAINING is set sleep on the source forechannel's
slot_tbl_waitq with res->sr_slot == NULL.

After nfs4_update_server() switches the mount to the replacement
nfs_client and drops the mount's reference to the source client,
nfs4_end_drain_slot_table() calls nfs41_wake_slot_table(), which
preassigns slots from the source session to those queued waiters.
When a woken task re-enters nfs4_setup_sequence(), a non-NULL
res->sr_slot bypasses slot selection from the mount's current session
and sends SEQUENCE using the retired source session ID over the
destination transport.

The destination server responds with NFS4ERR_BADSESSION, causing
nfs41_sequence_process() -> nfs4_schedule_session_recovery() ->
nfs4_schedule_state_manager() to run against the retired source
nfs_client whose refcount has already dropped to zero:

  refcount_t: addition on 0; use-after-free.
  WARNING: lib/refcount.c:34 at refcount_warn_saturate+0x7e/0xb0
  ...
  nfs4_schedule_state_manager+0x17d/0x190 [nfsv4]
  nfs4_schedule_session_recovery+0x25/0x50 [nfsv4]
  nfs41_sequence_process+0x1c5/0x3f0 [nfsv4]

Session recovery on the torn-down client then dereferences a NULL
transport during CREATE_SESSION and panics the kernel:

  BUG: kernel NULL pointer dereference, address: 00000000000004d8
  RIP: 0010:xprt_release+0x167/0x200 [sunrpc]
  ...
  _nfs4_proc_create_session+0x1a0/0x320 [nfsv4]
  nfs4_proc_create_session+0x66/0xe0 [nfsv4]
  nfs4_reset_session+0x107/0x160 [nfsv4]
  nfs4_state_manager+0x2f3/0x980 [nfsv4]

Add a one-shot NFS4_SLOT_TBL_RESELECT flag and set it on the source
forechannel slot table in nfs4_update_server() before dropping the
source client reference. In nfs4_end_drain_slot_table(), hold
slot_tbl_lock across clearing NFS4_SLOT_TBL_DRAINING and testing
NFS4_SLOT_TBL_RESELECT; when set, wake waiters with rpc_wake_up()
without preassigning slots so each woken RPC re-runs prepare and
selects a slot from its mount's current session.

Ordinary drains preserve direct slot handoff, and mounts that remain
on the source client simply reacquire slots from the source table when
woken.

Fixes: 32e62b7c3ef0 ("NFS: Add nfs4_update_server")
Cc: stable@vger.kernel.org
Signed-off-by: Bharath SM <bharathsm@microsoft.com>
---
 fs/nfs/nfs4client.c  |  5 +++++
 fs/nfs/nfs4session.h |  1 +
 fs/nfs/nfs4state.c   | 13 ++++++++++---
 3 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/fs/nfs/nfs4client.c b/fs/nfs/nfs4client.c
index 440f8496b717..a4b697a6c5db 100644
--- a/fs/nfs/nfs4client.c
+++ b/fs/nfs/nfs4client.c
@@ -1211,6 +1211,11 @@ int nfs4_update_server(struct nfs_server *server, const char *hostname,
 		nfs_server_insert_lists(server);
 		return error;
 	}
+
+	/* Waiters for the moved mount must select its replacement session. */
+	if (clp->cl_session)
+		set_bit(NFS4_SLOT_TBL_RESELECT,
+			&clp->cl_session->fc_slot_table.slot_tbl_state);
 	nfs_put_client(clp);
 
 	if (server->nfs_client->cl_hostname == NULL) {
diff --git a/fs/nfs/nfs4session.h b/fs/nfs/nfs4session.h
index ee2f4baf16a1..8bc0e8baf1a5 100644
--- a/fs/nfs/nfs4session.h
+++ b/fs/nfs/nfs4session.h
@@ -33,6 +33,7 @@ struct nfs4_slot {
 /* Sessions */
 enum nfs4_slot_tbl_state {
 	NFS4_SLOT_TBL_DRAINING,
+	NFS4_SLOT_TBL_RESELECT,
 };
 
 #define SLOT_TABLE_SZ DIV_ROUND_UP(NFS4_MAX_SLOT_TABLE, BITS_PER_LONG)
diff --git a/fs/nfs/nfs4state.c b/fs/nfs/nfs4state.c
index 8cd178f1da4c..c8a7cbf96239 100644
--- a/fs/nfs/nfs4state.c
+++ b/fs/nfs/nfs4state.c
@@ -208,11 +208,18 @@ const struct cred *nfs4_get_renew_cred(struct nfs_client *clp)
 
 static void nfs4_end_drain_slot_table(struct nfs4_slot_table *tbl)
 {
+	if (!nfs4_slot_tbl_draining(tbl))
+		return;
+
+	spin_lock(&tbl->slot_tbl_lock);
 	if (test_and_clear_bit(NFS4_SLOT_TBL_DRAINING, &tbl->slot_tbl_state)) {
-		spin_lock(&tbl->slot_tbl_lock);
-		nfs41_wake_slot_table(tbl);
-		spin_unlock(&tbl->slot_tbl_lock);
+		if (test_and_clear_bit(NFS4_SLOT_TBL_RESELECT,
+				       &tbl->slot_tbl_state))
+			rpc_wake_up(&tbl->slot_tbl_waitq);
+		else
+			nfs41_wake_slot_table(tbl);
 	}
+	spin_unlock(&tbl->slot_tbl_lock);
 }
 
 static void nfs4_end_drain_session(struct nfs_client *clp)
-- 
2.48.1

