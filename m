Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798299601;
	b=ezU1EJPpXLvoafa12FHFgPXnleuc996XkO6A4c7v6Oa1RKFHe6H8uk4mq7fgHFmp78yV
	 tSzIIRDpusTT+5gHYo1dzZNdr23+un7m/yTPAOwQPZOTUENt81wwOKXaO4GRIhVRt4JoI
	 0hbeO2UKAdIMZV0QNpvunhi+9IJI60qMG0fK9II1XKSrrXw4SdmAfXrrX0B0jyZ4X/1Dr
	 FA2osgDErvsJ+b55bnhZ3X5mtR/qxUG/LravvcA6pPHhnAgHpIxoJAh9N6QrbqocLYCPQ
	 YrLYZXgsLDlYKFRO741WS0JlLxcdCKsB8Hc+Rdwg9jUtRpDL/mdTx3G25bt87RzNf0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798299601;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5fVxpeMqAYjxctub4vExMaIjLJ2CxbK++Hoc6DdYuMo=;
	b=B3dvjZwqI3ZrXca/JoH0JfHJO5OUrBl+nVgfDE7NIVhBB5lwTRqi2mnVoCp/Lk7w6S83
	 C8X+TBEyC7JomURUlOQS9FVwrdU1QoQAFdNUwGBpnYN7naZX75rhrgNXNxYOYr0FqZ11z
	 vgKtfjndMLNu+uOYeh7xsa4uI7OQ+kTVuuqBZSEd8R0nko0kfnJJ3t4obfcjV1f9MkeXk
	 J05KY6tW9jp/+2RGRDmXa+E6HG2P2uhdh6fw9IhdOctdiQ+GPu99iJ2g3tn5mVGDawenb
	 TAC4Q6g7mJAo22r1+LW8lH+ovMCjhWYLq8ed+Jns+2qnWtoSU0SEYCeGvdSKFGztIYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuPzjjEf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3CA2606A322
	for <linux-nfs@vger.kernel.org>; Sat, 26 Dec 2026 15:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuPzjjEf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E8CA1F000DB;
	Sat, 26 Dec 2026 15:40:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798299601;
	bh=5fVxpeMqAYjxctub4vExMaIjLJ2CxbK++Hoc6DdYuMo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OuPzjjEfmYAB/D8F1C8RadsVrxo7G5Z0CTIQcY0D6vGdoVn8VKAKGsoLygFQyRatI
	 /DgPT9gBTL7suARhMof9MTbedN4wMKXxkAgfqwAgODRtA8vmRkRD001WipU5FhWG9W
	 7Cb1xwDfDdp5KupHCOEsOGy/viqD4VpiWd7V9IX64FvxMUZfbU9ArnKAMmOAZ9XT3E
	 PlorizgTeZ5k0usILPZIgOQHUh70+B3uUSBGjt+bFmSXGPQZNHYXk+lOIXpLXlS9dl
	 I7zVU6bg3niX/OhKOed6qW03Ywqywp/cyXR/0K+/tzIvt53vVtsJqRycuqLZaE6oqz
	 hLZ5f4ODM71DA==
From: Chuck Lever <cel@kernel.org>
To: NeilBrown <neil@brown.name>,
	Jeff Layton <jlayton@kernel.org>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <dai.ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>
Cc: <linux-nfs@vger.kernel.org>,
	dwdnlzj@gmail.com
Subject: [PATCH 2/3] NFSD: Serialize creation of backchannel rpc_clnts
Date: Sat, 26 Dec 2026 10:39:58 -0500
Message-ID: <20261226153959.1898064-2-cel@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226153959.1898064-1-cel@kernel.org>
References: <20261226153959.1898064-1-cel@kernel.org>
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

nfs4_clients with sessions on one connection share that svc_xprt's
xpt_bc_xprt and xpt_bc_xps. rpc_create() tests each field and sets it
later without a lock. Since commit 38f080f3cd19 ("NFSD: Move
callback_wq into struct nfs4_client"), two such clients can run
setup_callback_client() concurrently, and the second store overwrites
the first. The overwritten rpc_xprt and rpc_xprt_switch leak. A Call
sent on the overwritten rpc_xprt times out, since receive_cb_reply()
searches only xpt_bc_xprt.

Hold a new per-net mutex across rpc_create() when
setup_callback_client() passes a bc_xprt. nfsd_destroy_serv() flushes
cl_callback_wq with nfsd_mutex held, so callback work cannot take
nfsd_mutex.

Fixes: 38f080f3cd19 ("NFSD: Move callback_wq into struct nfs4_client")
Signed-off-by: Chuck Lever <cel@kernel.org>
---
 fs/nfsd/netns.h        | 3 +++
 fs/nfsd/nfs4callback.c | 4 ++++
 fs/nfsd/nfsctl.c       | 2 ++
 3 files changed, 9 insertions(+)

diff --git a/fs/nfsd/netns.h b/fs/nfsd/netns.h
index 16be473f2c04..bf54d6dbca89 100644
--- a/fs/nfsd/netns.h
+++ b/fs/nfsd/netns.h
@@ -281,6 +281,9 @@ struct nfsd_net {
 	siphash_key_t		*fh_key;
 
 	struct nfsd_net_cb	*nfsd_cb;
+
+	/* Serializes the test and set of xpt_bc_xprt and xpt_bc_xps */
+	struct mutex		nfsd_cb_bind_mutex;
 };
 
 /* Simple check to find out if a given net was properly initialized */
diff --git a/fs/nfsd/nfs4callback.c b/fs/nfsd/nfs4callback.c
index 5e26b27f934f..0e8fc8b41679 100644
--- a/fs/nfsd/nfs4callback.c
+++ b/fs/nfsd/nfs4callback.c
@@ -1271,7 +1271,11 @@ static int setup_callback_client(struct nfs4_client *clp, struct nfs4_cb_conn *c
 		args.authflavor = ses->se_cb_sec.flavor;
 	}
 	/* Create RPC client */
+	if (args.bc_xprt)
+		mutex_lock(&nn->nfsd_cb_bind_mutex);
 	client = rpc_create(&args);
+	if (args.bc_xprt)
+		mutex_unlock(&nn->nfsd_cb_bind_mutex);
 	if (IS_ERR(client)) {
 		trace_nfsd_cb_setup_err(clp, PTR_ERR(client));
 		return PTR_ERR(client);
diff --git a/fs/nfsd/nfsctl.c b/fs/nfsd/nfsctl.c
index aacfc5fc6933..b7afb258a48a 100644
--- a/fs/nfsd/nfsctl.c
+++ b/fs/nfsd/nfsctl.c
@@ -3066,6 +3066,7 @@ static __net_init int nfsd_net_init(struct net *net)
 	for (i = 0; i < sizeof(nn->nfsd4_minorversions); i++)
 		nn->nfsd4_minorversions[i] = nfsd_support_version(4);
 	mutex_init(&nn->nfsd_mutex);
+	mutex_init(&nn->nfsd_cb_bind_mutex);
 	nn->nfsd_info.mutex = &nn->nfsd_mutex;
 	nn->nfsd_serv = NULL;
 	nfsd4_init_leases_net(nn);
@@ -3130,6 +3131,7 @@ static __net_exit void nfsd_net_exit(struct net *net)
 	percpu_counter_destroy_many(nn->counter, NFSD_STATS_COUNTERS_NUM);
 	nfsd_idmap_shutdown(net);
 	nfsd_export_shutdown(net);
+	mutex_destroy(&nn->nfsd_cb_bind_mutex);
 	mutex_destroy(&nn->nfsd_mutex);
 }
 
-- 
2.56.1

