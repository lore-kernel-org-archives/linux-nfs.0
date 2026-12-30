Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.1.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798670849;
	b=XHOGKwYz7XXe/E8PApsBRn+Fh4a0J1kW/lTNHUGKB253qjqbbxKyYnslQy4mlR+njbxb
	 xuWRoO0Uu2XLycSJgZlGD9SYBH0xkiDzu77nnUST4kR93455vW0q5jfnq2CCKFDYgWoLn
	 V2X6cLOqHqW3fMw0n6cYm8kKn/Mia7gxC1kFYkj6ZZbFRSmK2rMgmD6B3w7ItTcyVbOvh
	 vRdiB64TI2HLTPcCIhR9ybaX35niq/C0yyxBx5gfURvctOyPf/MQ+URumAlhJGpQANMUG
	 eGMUmfwFnJNeQDVq84EVHlp7ILhSvXQ0gqG6wHR7ruvC4JfVXWHzt6ZVyv2vFBTckEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798670849;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=PrZ3g7hqLu6ejR8KmHvDgJMslH0tGQyV63+9R93Kwtc=;
	b=sr68mvHCFKpl6dRIoLo/RVUnHGv+PUo7RQRS87lTd3/KRV6FyWKwQevHoTwRZLAC3r1Q
	 m1e4Kyiu5xdKrVLCy65f6EkI1/7JiPbHnZsafMMEQP3bCphi+N2Qyeqh8XZ7Q/Yveuk9m
	 up0yoseQjRxLzdksW3dIpv1aW0Zutu85AWs0BJEYSRK+3WU5NNELmh4c2d5UKO9rNv9Bf
	 AGwwHHe1Ls+VJliWdBOOpQCZ7ZKad3bt29PxKjuGB2Jf7fe8JfFX8tMiWiqkJ96fXguQj
	 h5SfDGC8y2Zx3Ws1jcM6HN94ofJdKo3j+brLi3GMLexYtd7AvA+hYwqRJ5TrKFe5x8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=HBPNEyow;
	arc=none smtp.remote-ip=44.246.1.125
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E84606A31F
	for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 22:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E84606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=HBPNEyow
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798670848; x=1830206848;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=PrZ3g7hqLu6ejR8KmHvDgJMslH0tGQyV63+9R93Kwtc=;
  b=HBPNEyowQQXjwiTcTepfeKWQHZ2/djoeCL5DYCruHAFFy7NK1C8Ioc3+
   CcBTOcNhLqu1tuw8F0X1Gu/tMc4kIpAMkYhZOKIKGT8rRsHeWWp3CaFLV
   phcmhwlBVy8jNWl3gjCk2Ww6egQkBNow3XxeLYPu4B3Oy+MlrsiInIHxE
   JunSpciDDJ3fh1VM6rQAx0yi8XAJgMhYrqRORJeNLouO7Zj0/lQGmPOGu
   Q7tH67sRKU2XCVZWRWUDPdV6D/KBAqrNu3Q/B3uO6tLKo+8UK0TTE7aVt
   +OwHDWQkxOHXfOXaRp7G1rrbrpTJvsprdTIgwT/lpgDLoCB1y2vvW4OgZ
   w==;
X-CSE-ConnectionGUID: 3CvBnR6nQT238LT5wKM0KA==
X-CSE-MsgGUID: 0kR1j3ZrTmCHpo1lwKUd/Q==
X-IronPort-AV: E=Sophos;i="6.29,136,1794873600"; 
   d="scan'208";a="38490240"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 22:47:28 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:2565]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.45.217:2525] with esmtp (Farcaster)
 id 0eb5d157-2e33-4b08-a629-0b27b708c0aa; Wed, 30 Dec 2026 22:47:28 +0000 (UTC)
X-Farcaster-Flow-ID: 0eb5d157-2e33-4b08-a629-0b27b708c0aa
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 22:47:28 +0000
Received: from dev-dsk-wanjay-2c-d25651b4.us-west-2.amazon.com (172.19.198.4)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 22:47:27 +0000
From: Jay Wang <wanjay@amazon.com>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>
CC: Benjamin Coddington <bcodding@hammerspace.com>,
	<linux-nfs@vger.kernel.org>
Subject: [PATCH] NFS: sysfs: don't link to an RPC client that has no sysfs entry
Date: Wed, 30 Dec 2026 22:47:25 +0000
Message-ID: <20261230224725.18559-1-wanjay@amazon.com>
X-Mailer: git-send-email 2.47.3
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

rpc_sysfs_client_setup() gives an RPC client a sysfs directory only
when the client's xprt switch has one and allocating the client's own
entry succeeds. Otherwise clnt->cl_sysfs stays NULL and the client is
used without a sysfs entry.

nfs_sysfs_link_rpc_client() does not check for that. It passes
&clnt->cl_sysfs->kobject to sysfs_create_link_nowarn(), and
sysfs_do_create_link_sd() dereferences the NULL kobject while it holds
sysfs_symlink_target_lock. The mount oopses with the spinlock held,
and the next task that creates a sysfs symlink spins on it forever:

  KASAN: null-ptr-deref in range [0x0000000000000030-0x0000000000000037]
  RIP: 0010:sysfs_do_create_link_sd+0x57/0x110
  Call Trace:
   sysfs_create_link_nowarn+0x40/0xc0
   nfs_sysfs_link_rpc_client+0x322/0x3c0
   nfs4_set_client+0x3f3/0x550
   nfs4_init_server.isra.0+0x5d2/0xe30
   nfs4_create_server+0x18b/0x290
   nfs4_try_get_tree+0xd4/0x260
   nfs_get_tree+0x1349/0x1eb0
   vfs_get_tree+0x8b/0x300
  ...
  watchdog: BUG: soft lockup - CPU#0 stuck for 26s! [mount.nfs:307]
  RIP: 0010:queued_spin_lock_slowpath+0x499/0xd40
   sysfs_do_create_link_sd+0x42/0x110
   sysfs_create_link_nowarn+0x40/0xc0
   rpc_sysfs_client_setup+0x243/0x320
   rpc_new_client+0x84a/0x10e0

This was hit by injecting an allocation failure into the kobject_add()
of the xprt switch during an NFSv4.2 mount ("kobject_add_internal
failed for switch-1 (error: -12 parent: xprt-switches)"), but a failed
allocation anywhere in the sunrpc sysfs setup of the client leads to
the same place.

The RPC client works without a sysfs entry, and there is nothing to
link to. Skip the link in that case.

Fixes: e13b549319a6 ("NFS: Add sysfs links to sunrpc clients for nfs_clients")
Cc: stable@vger.kernel.org
Signed-off-by: Jay Wang <wanjay@amazon.com>
---

 fs/nfs/sysfs.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/nfs/sysfs.c b/fs/nfs/sysfs.c
index a5ea51b5935a..5a0d8682a659 100644
--- a/fs/nfs/sysfs.c
+++ b/fs/nfs/sysfs.c
@@ -344,6 +344,10 @@ void nfs_sysfs_link_rpc_client(struct nfs_server *server,
 	char name[RPC_CLIENT_NAME_SIZE];
 	int ret;
 
+	/* The RPC client has no sysfs directory if setting it up failed. */
+	if (!clnt->cl_sysfs)
+		return;
+
 	strscpy(name, clnt->cl_program->name, sizeof(name));
 	strncat(name, uniq ? uniq : "", sizeof(name) - strlen(name) - 1);
 	strncat(name, "_client", sizeof(name) - strlen(name) - 1);

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.47.3

