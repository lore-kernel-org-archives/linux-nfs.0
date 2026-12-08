Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761898;
	b=Cmt6X45Td5hzbmcsTEREwEYYq/C/qqfjorprn7GcCrtW19SX5QnjTVouXs2CPGuu82+p
	 zR7Nz/o5AIFE/23sv3Tio39t+dgrTvjWlIs1YwVNvBkt5sq82u/EdEcPA7XEZS7OLKVOY
	 +8P+/biSf9fSozgWt10o4sQmwDY4kvBRt/rCwyPjMMosZNKTHqgnAC5B/RoMgJXrBAVYZ
	 a4w19MhbEjZ7gm3KzAVgxS1seE8Tcd8t2LujjQ3DHnZTnLweFCro+Qd1JobIzWXLKtEzF
	 KfoSCdxQITyfJBr9zSQ6m5YEigxBE6lixqsCNt3xkE2uP/XzObc0ysHteIbepMfOCMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761898;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4dmEqXPTw98REVQZbBP39+l5MFUZgzCGHrUH2obvkDE=;
	b=bUUKFpY/0vpbbJLT9FpD1YAvPE914eZ5ZJVjIrrWdUx8CIMaLzZbc76xbIUDcAeIFsJq
	 nZG3uWlsqbAj7YZwEML03tgw3/tP/WOt7WcjiB/OfuL98WIQIfn8lE0WLdWxT9r5IZjUU
	 AJ1ZTeT6xtctBBFkt4flP9CqphfwvvbZde/yv9Xb9DbLL553qlc+59w2RZtUhYvKfCSbD
	 93reGLYqb0QvKy4Ue5SvNr8SPfXh4akWUv20yE9cKE0d9pGqa1nWWEbCHFvRMnHw0+nLt
	 zyLN8zUClelntJEUKE5FFamPeJdNeH1G0Fnwibxg2EKV4CW7d7jmDWkN3X6ICrQk+7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aw5QHvmG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F64F606A32F
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 20:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aw5QHvmG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 908161F0092B;
	Tue,  8 Dec 2026 20:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796761897;
	bh=4dmEqXPTw98REVQZbBP39+l5MFUZgzCGHrUH2obvkDE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=aw5QHvmGJGN9Hj+7rQ7PJ83CyMEDx3NPk9VLr+mHCXQnnjmFDUEsXogwxCgpa/X45
	 P+cN7uZle+1facf+2l/lemZbqH2n3yINIGMFhadfrfXBr6UFDOylzCeICyNEtuLl3X
	 h38pzKpOlWp/zgVIBjyoOA/fYluPM6T0eTqK6TYeYIKcIsNZsBJecv+6tHbmCsdegs
	 lRTnBPJbXwmf3bHBcJku1MaBVFZROxc1eFxVsGnIZ/xs4L+ZV6PxKpNj4JMkueEnXt
	 3P9tsM152y3MLWZfGTaCKtByvbKyk7kK3K9pa2e54B+SnwdIsqayQTf735U0lIOSs6
	 tbuCkya5Oimkg==
From: Chuck Lever <cel@kernel.org>
Date: Tue, 08 Dec 2026 15:31:26 -0500
Subject: [PATCH RFC 1/2] SUNRPC: Free GSS contexts from a workqueue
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
Message-Id: <20261208-gss-seq-span-v1-1-9bf00a000368@kernel.org>
References: <20261208-gss-seq-span-v1-0-9bf00a000368@kernel.org>
In-Reply-To: <20261208-gss-seq-span-v1-0-9bf00a000368@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org, Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2905; i=cel@kernel.org;
 h=from:subject:message-id; bh=ODT1IUbfpjzgsdAxvjHM3W6JOrYchPGMePsqrrYXnM8=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrGGko8+gbHI8vTQBaRXVVFXDIfr5CEMfzQRLVp
 SuieD/buD2JAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaxhpKAAKCRAzarMzb2Z/
 l0PgEACQ0//k1g5h+6PPvJv3jv0GByGrlKjUHGXY8F3SE0veR9gBFgmVmcTwE7PuQ91H9tuPAnG
 6lID7QjeiJagjovEOVCb8HH0GuGiMwJMZH43s+jZvMD2FLzs17WzOmDhzvXqtu5WewcTtjFlePO
 3kTNYCN+xbop3JB98q6eRuCcQR81FbeodcX8aGmvZSr/gtBhp6MdJUWmyZJpD4Q1RRtTJ0wAtQ0
 XlGxS4zWbv9LvKJTyR/MhiDx79bFOTNGTAhvuGYo3nnqdUGhdWl40CpEqXTfDngKQuM1aGM+0fr
 s74wBRs8NcDwXVX3LyB2XxsxM1YzM4lmvzEcddAlEIn9Tu0ao093VYF+AZYRhJAyaw0l+TG/8K4
 +dConqVEmp/7cLxnI55gRGzHg9IEVOJllmeDbXr2BWeKep2jHU5VKdH6wFb9Qu9JVNN7E52Mq40
 B6VM56aFTTJ8gHGxeMZP8DUdOVRvq5chZPqfb6imWesrMQO6LC+GkJpToUbezUsJBHm118qCCft
 qRkFHvfX1WGi6Fg0plTV5K56ZuyxnmM2/tmLPPeF+Odcc+cLdK+8LAs4SRTljoccEPRH+tw4TaQ
 YpV46WVxKoXtKOVQDTORNdAri6dlLUJH0uz4fqYjhT5w7qMQWVNJGGsBRrpf5Kk3U0ne0zfrlxC
 zcmaD5Ty5++y1cw==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

gss_free_ctx() frees a GSS context from an RCU callback, which cannot
sleep. A gss_cl_ctx that embeds an rpc_wait_queue whose tasks sleep
with a timeout has to call rpc_destroy_wait_queue() before the context
is freed. rpc_destroy_wait_queue() waits for the queue's timer work to
finish, so it cannot run from the RCU callback.

Free GSS contexts with queue_rcu_work() instead. The free still waits
for an RCU grace period, so gss_cred_get_ctx() can keep dereferencing
gc_ctx under rcu_read_lock(). After the change, the free runs in
process context. Module exit destroys the new workqueue after
rcu_barrier() has queued the last pending free.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 include/linux/sunrpc/auth_gss.h |  2 +-
 net/sunrpc/auth_gss/auth_gss.c  | 15 ++++++++++++---
 2 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/include/linux/sunrpc/auth_gss.h b/include/linux/sunrpc/auth_gss.h
index 43e481aa347a..842e5a62545c 100644
--- a/include/linux/sunrpc/auth_gss.h
+++ b/include/linux/sunrpc/auth_gss.h
@@ -76,7 +76,7 @@ struct gss_cl_ctx {
 	struct xdr_netobj	gc_acceptor;
 	u32			gc_win;
 	unsigned long		gc_expiry;
-	struct rcu_head		gc_rcu;
+	struct rcu_work		gc_free_work;
 };
 
 struct gss_upcall_msg;
diff --git a/net/sunrpc/auth_gss/auth_gss.c b/net/sunrpc/auth_gss/auth_gss.c
index 8ddc65e894da..77b9058effc3 100644
--- a/net/sunrpc/auth_gss/auth_gss.c
+++ b/net/sunrpc/auth_gss/auth_gss.c
@@ -1308,17 +1308,21 @@ gss_do_free_ctx(struct gss_cl_ctx *ctx)
 	kfree(ctx);
 }
 
+static struct workqueue_struct *gss_ctx_free_wq;
+
 static void
-gss_free_ctx_callback(struct rcu_head *head)
+gss_free_ctx_workfn(struct work_struct *work)
 {
-	struct gss_cl_ctx *ctx = container_of(head, struct gss_cl_ctx, gc_rcu);
+	struct gss_cl_ctx *ctx = container_of(to_rcu_work(work),
+					      struct gss_cl_ctx, gc_free_work);
 	gss_do_free_ctx(ctx);
 }
 
 static void
 gss_free_ctx(struct gss_cl_ctx *ctx)
 {
-	call_rcu(&ctx->gc_rcu, gss_free_ctx_callback);
+	INIT_RCU_WORK(&ctx->gc_free_work, gss_free_ctx_workfn);
+	queue_rcu_work(gss_ctx_free_wq, &ctx->gc_free_work);
 }
 
 static void
@@ -2263,6 +2267,9 @@ static int __init init_rpcsec_gss(void)
 {
 	int err = 0;
 
+	gss_ctx_free_wq = alloc_workqueue("gss_ctx_free", WQ_UNBOUND, 0);
+	if (!gss_ctx_free_wq)
+		return -ENOMEM;
 	err = rpcauth_register(&authgss_ops);
 	if (err)
 		goto out;
@@ -2279,6 +2286,7 @@ static int __init init_rpcsec_gss(void)
 out_unregister:
 	rpcauth_unregister(&authgss_ops);
 out:
+	destroy_workqueue(gss_ctx_free_wq);
 	return err;
 }
 
@@ -2288,6 +2296,7 @@ static void __exit exit_rpcsec_gss(void)
 	gss_svc_shutdown();
 	rpcauth_unregister(&authgss_ops);
 	rcu_barrier(); /* Wait for completion of call_rcu()'s */
+	destroy_workqueue(gss_ctx_free_wq);
 }
 
 MODULE_ALIAS("rpc-auth-6");

-- 
2.56.0

