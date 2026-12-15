Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335609;
	b=N+PsoIJIsB9iXOY4+vSh8v92IxEuryBpKJ/PE9BMJf3nzNrN8PidkK77psPnYFmenMsi
	 dkVEYGz4CYCRzwF91Q1Gfvd1y1uDRQnkmzJReCsqHuOfbDD+5qjn/ye2Rt4kBO/Jf9qN9
	 +dTGY+4JpnKo6ootv80pVKkvFYhcJIyZ5oFmp7wUocvMc368P+pUvP75MFOVb2byhfuhh
	 iQlLk3KbCCHuDmtrU3sjpBwijFe+ivvLVUGR0WX6TQr2SiIgyL4TPfGdg9AwYrvoLRL3i
	 zogSN7ARuu11za9ILpIUoKHEkuFQWgAFE2Nn2pgylioQrcPMUzL/uMv9sum77oCXLnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335609;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=E0psUGLmxuONOtGu/V3bNJWDVAI6tCa0r+WA63TQbAo=;
	b=AALMQjku2zQvEoeB1hSu7TQkAsyevw7XtMXgtnrCjpbCblxQeRXR4mUWvw/qPfjFszTA
	 arO88z/f0dD+dG7zRPA2+JjfqS+Y1Tok1o7eGuhWB5SSfpI9Fb9bN9fI2/R6nMmtuSW+t
	 Nu83A9VFREi3lCD81PMclHOvb1qtvgw4OEQDBElFSwrmOoIPiNgcSmqxquz8uaCM6cC29
	 VRLIsgtJIDpyFOjFpMPZo+TqbyIYeuA6/N0RauHKhKvFo3DHn3dYrkJAtaovNr/o+M7sl
	 B/oyVf7qYkK45mD1HKqVjyNC/UJ6NbuUrqZ9ZgP3nn3iBf428Z/Rn87KC4SXLupDt+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZCN8XnpS;
	arc=none smtp.remote-ip=95.215.58.221
Received: from mta1.migadu.com (out-221.mta1.migadu.com [95.215.58.221])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0101606A33C
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 11:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0101606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZCN8XnpS
X-Envelope-To: linux-nfs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=FRAUXs8z3Ktc+TJb2+OPoHztsFXi11MqNgSJkS7Lw3Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797335604; v=1; x=1797940404;
 b=ZCN8XnpSUcsKzoTJaQGAP2YWD3JKz7XurSWdzMA8FmTKD1zHrxMplw7FeE//3+5LaUDM6BGO
 9krEDMKLwzNC08xmGGfNhwf1VfgAXjz1OCeJOgw0OQUNI4Fx7gJBl4RX0f5gh8vL4Mp461nr2x7
 SJD0Q86DnQSSDKueQ4gb9iz4=
X-Envelope-To: linux-nfs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 091a22d1e62e3925;
	Tue, 15 Dec 2026 11:53:23 +0000
X-Mizu-Trace-ID: 091a22d1e62e3925
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Tue, 15 Dec 2026 06:53:17 -0500
Subject: [PATCH] NFS: Don't wait for a grace period when freeing a server
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-feat-nfs-free-server-gp-v1-1-d9e2bdd7aaf9@linux.dev>
X-B4-Tracking: v=1; b=H4sIACwqIWsC/x3MSwqEMBBF0a1IjbvApP2gW2l6EPWV1iRKRUQQ9
 25weAfnXpRgikR9cZHh0KRrzOE+BY1LiDNYp9zkS98472oWhJ2jJBYDOOsDxvPGQ/vtpAnVVHV
 CWW8G0fM9//73/QBVgYzaaQAAAA==
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

nfs_server_remove_lists() unlinks an nfs_server from the
cl_superblocks list of its nfs_client and then waits for an RCU grace
period, which dates from when nfs_free_server() freed the server
right away. Since commit c1b967d03c5d ("nfs: fix UAF on pathwalk
running into umount") the server is freed from an RCU callback.

Every nfs_free_server() still blocks for a full grace period. An
NFSv4 mount also frees the temporary servers used to walk to the
export, so a mount and unmount cycle waits for three grace periods.
Of the cl_superblocks walkers, only nfs_delegation_find_inode(),
called for CB_RECALL, reads memory that is freed before the RCU
callback runs: the delegation hash table, which nfs4_destroy_server()
frees right away. Dropping the grace period alone would let a recall
that races with an unmount read the freed table.

Free the delegation hash table from the RCU callback and stop waiting
in nfs_server_remove_lists(). nfs4_update_server() puts the server on
another client's list after unlinking it, so wait for the grace
period there before reusing client_link.

Mounting and unmounting an export over loopback 30 times, mount(8)
and umount(8) take (median, min-max in parentheses):

  version  step    before (ms)       after (ms)        change
  4.2      mount   45.1 (38.9-51.3)  28.0 (21.5-30.9)  -37.9%
  4.2      umount  28.9 (24.1-32.8)  21.2 (19.5-23.5)  -26.6%
  3        mount   22.6 (17.5-25.9)  22.5 (21.2-25.5)   -0.4%
  3        umount  25.2 (22.3-31.2)  18.7 (17.9-22.4)  -25.8%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 fs/nfs/client.c     | 3 +--
 fs/nfs/nfs4client.c | 3 ++-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/fs/nfs/client.c b/fs/nfs/client.c
index ea99b3c1057aa..bdc4b5b41b555 100644
--- a/fs/nfs/client.c
+++ b/fs/nfs/client.c
@@ -1063,8 +1063,6 @@ void nfs_server_remove_lists(struct nfs_server *server)
 		set_bit(NFS_CS_STOP_RENEW, &clp->cl_res_state);
 	list_del(&server->master_link);
 	spin_unlock(&nn->nfs_client_lock);
-
-	synchronize_rcu();
 }
 EXPORT_SYMBOL_GPL(nfs_server_remove_lists);
 
@@ -1132,6 +1130,7 @@ static void delayed_free(struct rcu_head *p)
 	struct nfs_server *server = container_of(p, struct nfs_server, rcu);
 
 	nfs_free_iostats(server->io_stats);
+	kfree(server->delegation_hash_table);
 	kfree(server);
 }
 
diff --git a/fs/nfs/nfs4client.c b/fs/nfs/nfs4client.c
index 440f8496b7176..2887995e72b39 100644
--- a/fs/nfs/nfs4client.c
+++ b/fs/nfs/nfs4client.c
@@ -644,7 +644,6 @@ static void nfs4_destroy_server(struct nfs_server *server)
 	unset_pnfs_layoutdriver(server);
 	nfs4_purge_state_owners(server, &freeme);
 	nfs4_free_state_owners(&freeme);
-	kfree(server->delegation_hash_table);
 }
 
 /*
@@ -1204,6 +1203,8 @@ int nfs4_update_server(struct nfs_server *server, const char *hostname,
 		return -EAFNOSUPPORT;
 
 	nfs_server_remove_lists(server);
+	/* Wait for RCU walkers before reusing server->client_link */
+	synchronize_rcu();
 	set_bit(NFS_MIG_TSM_POSSIBLE, &server->mig_status);
 	error = nfs4_set_client(server, &cl_init);
 	clear_bit(NFS_MIG_TSM_POSSIBLE, &server->mig_status);

---
base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
change-id: 20261215-feat-nfs-free-server-gp-b739f6a4d49f

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

