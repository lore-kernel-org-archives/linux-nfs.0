Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798473023;
	b=smUOAd7imYejUVlvQhrMlqeRRP4EiaQ17K1zOVbYRmfBHi1JVpRcQTWmC/ed0T2DwPM3
	 F7cL4SmXvgSG88kwpk0sH4CIq4fBcHOlhhsPkKVpUUzuyQz2WGJVFhekJOkvBHSGnRgKq
	 BdvATY/shFPdoEyr4N7a0x8V5YD9fp9HgMQyHA9OElEQYM3uE2IO78Twf0VwqpCl7PtZM
	 Cz7p8ddaIiTlF1CQk3LzN+QQO7PHKpfUXV362lS9Ulo/QE+n8fIs6uDhAQ2UYa1GDhAd8
	 rzcrpZ2PbmAuPjlY1wRtXfnQT4XaO2eUD+AdvI4ngmCDqvrmczEFetIZwdDRGwvgKGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473023;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8sWZLktxuc3iQkYOhzDg5aNOENmBEEkzzxK90U3A8lg=;
	b=RGB7hA9axXowVmBndrLHlFPX618+uGbmCRe6z05QaYprWpgAslSlMad4GB2eTeRDnXNf
	 c4qAEv+jPmejpzw11X6sV8hW8XIx2s32KYNhoE8TM4NsFOZHEEd8sFGWS062xAKWJUVVv
	 A9H6PkJzyzCnL+vpwGdaRJEgg16ttOze99Ufar2wh/v+v24yZg688MZ1I8gp4xGWcjrZx
	 xvIxi5FvkI6gNOyyRRTpF72uFl1OxInL2ITZD1T2/3F11K6BLsHnGnEZYK3zOUjDQAd/m
	 lVEeQdR6p/Z3WM4/YqVUTg5TluPl5Hmc+9V5gvfdNgKx35pamxplfl2m43WG1l7OdoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kxy9Yzrq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D5D606A335
	for <linux-nfs@vger.kernel.org>; Mon, 28 Dec 2026 15:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kxy9Yzrq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 079A01F000DC;
	Mon, 28 Dec 2026 15:50:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798473022;
	bh=8sWZLktxuc3iQkYOhzDg5aNOENmBEEkzzxK90U3A8lg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Kxy9Yzrq/esmo7tS3532b0Sue9UYYgnQwyFsSUKEFIY1BpsWxUbb8/EEtm6it7jBv
	 nbcAMPX8JSIEOvPpXp4aVb3eI0n5i8sAUlSko1IozbiHYXb/6r5WBnwyohPbZKNADQ
	 6uQhnjBVZA6IzI7vK34HAr5p6MlEytBa5H1k64UH6JYNme4lz0oaXieKkHWRGnRtsd
	 DG11z8fL8RBtCdt8CZOcVN15z9+D0x5xDIG6vyxho44/nsINF35SlhBpTMquliEebJ
	 vJNb7ncNNqJ+TR9TCbTNsnM2NApPzqsKw/vCdBRton/iqj0SrbTFx1b6BlQDbnSWtz
	 fjFR9EQypjZ4g==
From: Chuck Lever <cel@kernel.org>
Date: Mon, 28 Dec 2026 10:50:07 -0500
Subject: [PATCH v2 2/3] NFSD: Serialize creation of backchannel rpc_clnts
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
Message-Id: <20261228-nfsd-bc-fixes-v2-2-68df1f1bcbb9@kernel.org>
References: <20261228-nfsd-bc-fixes-v2-0-68df1f1bcbb9@kernel.org>
In-Reply-To: <20261228-nfsd-bc-fixes-v2-0-68df1f1bcbb9@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 NeilBrown <neil@brown.name>, Jeff Layton <jlayton@kernel.org>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <dai.ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, dwdnlzj@gmail.com, 
 Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=2968; i=cel@kernel.org;
 h=from:subject:message-id; bh=wgvbi1QjCG84FZVOSEnbP0FfNY81gNZT/lQnhaECsy4=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrMoU7VLLQCltVPA3SHhqniNTJDnt0AcxjSBPIQ
 Jyq7WCt6i+JAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCazKFOwAKCRAzarMzb2Z/
 l8ZbEACxLJt3PYlPVzz4wQTAMMLkyVHJ/J7r8RKbpZEn7laENYNOUTx9yldLw1MzXsOBTEQbkdV
 UxmnFISH2+KxuSFeV0a8RdHTCG5q5Dw9qZCLtF27vDlNHe8HvGOdWuinTLe+2+bGhwpvASnfrgy
 J+2ODbCVxoLcEjMjHjYOWlwDnY0InelYFoRYcRecI4RdX0vNQt8Lm1VCGML6yIke7gB5++vxqw/
 ri7UGQpBkEsEME8m0nJqj3UFyKrOV7OCRjrYJ9sxp9xWkg4Vc0SaqTGCIvPJN8GNxNtkMH6Gz/N
 j5fylmUJPfn2VJIASt4oz3rYvau+zJ8FnlFHx7r2rFtXRpzLr8DLVgJ+Wx2i/x2Q2mIKvH8sd19
 ZDdENRwYJwmkO2q1m43wgB7620DzzPc4VWEjDnKxYvsnPXGFzTBGW7GD4+8fhTYACn1Hak098Lz
 ZP9JbvjkrQo5x6JV20ozI3U7W09vSeSd+1xFN58dYTBCzsR5I6T7X46SO/ZQIWfoDCu0tZc5Crq
 5pMtqG7oM27If79mLribBeQNCneCiGz1uy+kWtCnMCsaWGHuwaDSbIgp7zMPXAkNsNi3eAIlysh
 oOqVPBRkdguaW2PzmEukHhvFlH9iGsumhAN0D+kg1RYpnssjFHaVUBaXnEnJCGRout3PvEkoCuU
 UfCVu3SCiM70UHg==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

nfs4_clients with sessions on one connection share that svc_xprt's
xpt_bc_xprt and xpt_bc_xps. rpc_create() tests each field and sets it
later without a lock. Since commit 38f080f3cd19 ("NFSD: Move
callback_wq into struct nfs4_client"), two such clients can run
setup_callback_client() concurrently, and the second store overwrites
the first. The overwritten rpc_xprt and rpc_xprt_switch leak. A Call
sent on the overwritten rpc_xprt times out, since receive_cb_reply()
searches only xpt_bc_xprt.

Hold a new per-net mutex across rpc_create() when
setup_callback_client() passes a bc_xprt. setup_callback_client()
sets RPC_CLNT_CREATE_NOPING, so rpc_create() does not wait on the
network with the mutex held. nfsd_destroy_serv() flushes
cl_callback_wq with nfsd_mutex held, so a callback work item that
waits for nfsd_mutex would deadlock against the flush.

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
index 7065efe4bf30..d7f4350417bc 100644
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

