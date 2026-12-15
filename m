Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301235;
	b=ZxC3nzqBIsy3XSp6/gx4UL/6KQwH5wPFEl5KO0SO0fq/Jkb4f5XHTonP9B6w99DX4kB/
	 NUILDNFWYQz8v6HHkss4zfOjo5mGbRbHbNSpm2yRixI3rklawzOEWWHZIzQlBc6R/6cBy
	 dhhye4Qi/iWzycTAKyq/v3lUp2mm/sKoOwFL9qdSWxZ9W16HReB/OJlWjWu5bBj3A+z1E
	 5k4eCYxH0NB+7Q04E/UaigBmGeY3rK76omE11Dqi9RstSHu/rscf2YCdUwQJZgKKxh/yG
	 QX6Q2RKyQfye04GERbdoEjvdR0ifTfJWJu26QenU72SaHt9BCOJp7niNrKHlYpAHUPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301235;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=d6K6rkAMitSLS5LoMVtqziHf8trxw+Z5V/zGzuh7uks=;
	b=bPKZkH4ehR/xXz6XibCMR9xJMS3K9JRXwV30NijDv1NcYOzXqNrrbNXsCmVSkbYfmpG7
	 GguoBdwAMfK++hwIdQKps/kE5UKHHiA6VnROijqw4hucMVzom1ZM8G7BxcjZO6Us/RqXF
	 ehcMDVOjl7uNjlbb6gVoXCilbWnI1ecMhw/RdU8Y4T6BbMc1tCpunYcebJ71J9R9bf68m
	 BBRWk9a+PZ9lxj1rJNS3fM7pY98AOxfGedo9JQumSMw9f4snGSbZHN5de7j8sE+N3EPXW
	 r91qI0GFpfDATtqosKsiQ9PJl4dVnW/DLeULwY/0xEUe+n7IGmSGb1+EfP6FDKddfYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kT8GHOCw;
	arc=none smtp.remote-ip=91.218.175.52
Received: from mta0.migadu.com (out-52.mta0.migadu.com [91.218.175.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8EB9606A31D
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 02:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8EB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kT8GHOCw
X-Envelope-To: linux-nfs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=58Mu1j5jT8BDZARUWAtNLoFnFigmsCT32U3tzYylayM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797301232; v=1; x=1797906032;
 b=kT8GHOCwFM0eR7uIJsXmOBYdWQU7sbJHn9hDS3Ic1sKITjVyW+QPjWjUtot35UUQPaTXrRGR
 L5TtzzoeJO7hI2q4CGqEt5zfQ6RKt/fmqaiHRn2T0j7GWD8b9aCc70ukBeQtps9wZYAliRqjvmg
 pTMCBiGufLbvP4zIswDbGHac=
X-Envelope-To: linux-nfs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 73fd9b111d0b09bb;
	Tue, 15 Dec 2026 02:20:32 +0000
X-Mizu-Trace-ID: 73fd9b111d0b09bb
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 14 Dec 2026 21:20:11 -0500
Subject: [PATCH 2/2] NFSD: Keep the file cache slab caches for the module
 lifetime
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
Message-Id: <20261214-feat-nfsd-cld-poll-v1-2-47bb07a86638@linux.dev>
References: <20261214-feat-nfsd-cld-poll-v1-0-47bb07a86638@linux.dev>
In-Reply-To: <20261214-feat-nfsd-cld-poll-v1-0-47bb07a86638@linux.dev>
To: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, 
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

nfsd_file_cache_init() creates the nfsd_file and nfsd_file_mark slab
caches when nfsd starts, and nfsd_file_cache_shutdown() destroys them
when it stops.

kmem_cache_destroy() waits for RCU barriers, so destroying the two caches
adds about 30 ms to every nfsd stop, on top of the rcu_barrier() that
nfsd_file_cache_shutdown() already issues for the cached files.

Create the caches when the module loads and destroy them when it unloads,
as nfsd already does for the DRC cache.

Running rpc.nfsd 8 and then rpc.nfsd 0 with nfsdcld active on a 32 vCPU
VM, three nfsd modules (base, the previous patch, and the previous patch
with this one) rotating over 3 boots each, median of the per-boot
medians of 15 runs, range of the per-boot medians in parentheses:

  operation      before (ms)             after (ms)         change
  start           43.7 (33.4-52.3)       42.7 (34.4-43.9)      -2%
  stop            81.8 (78.9-83.7)       49.6 (49.4-49.7)     -39%
  start + stop   126.7 (126.6-137.4)     91.8 (82.9-92.8)     -28%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 fs/nfsd/filecache.c | 54 ++++++++++++++++++++++++++++++++---------------------
 fs/nfsd/filecache.h |  2 ++
 fs/nfsd/nfsctl.c    |  6 ++++++
 3 files changed, 41 insertions(+), 21 deletions(-)

diff --git a/fs/nfsd/filecache.c b/fs/nfsd/filecache.c
index 162d07eb5be48..1dd1eea41f6e2 100644
--- a/fs/nfsd/filecache.c
+++ b/fs/nfsd/filecache.c
@@ -875,6 +875,39 @@ static const struct fsnotify_ops nfsd_dir_fsnotify_ops = {
 	.free_mark = nfsd_file_mark_free,
 };
 
+/**
+ * nfsd_file_cache_slabs_create - create the slab caches of the file cache
+ *
+ * The caches live as long as the module, so that stopping nfsd does not
+ * wait for the RCU barriers of kmem_cache_destroy().
+ *
+ * Return: 0 on success, or -ENOMEM.
+ */
+int
+nfsd_file_cache_slabs_create(void)
+{
+	nfsd_file_slab = KMEM_CACHE(nfsd_file, 0);
+	if (!nfsd_file_slab)
+		return -ENOMEM;
+
+	nfsd_file_mark_slab = KMEM_CACHE(nfsd_file_mark, 0);
+	if (!nfsd_file_mark_slab) {
+		kmem_cache_destroy(nfsd_file_slab);
+		return -ENOMEM;
+	}
+	return 0;
+}
+
+/**
+ * nfsd_file_cache_slabs_destroy - destroy the slab caches of the file cache
+ */
+void
+nfsd_file_cache_slabs_destroy(void)
+{
+	kmem_cache_destroy(nfsd_file_mark_slab);
+	kmem_cache_destroy(nfsd_file_slab);
+}
+
 int
 nfsd_file_cache_init(void)
 {
@@ -888,19 +921,6 @@ nfsd_file_cache_init(void)
 	if (ret)
 		goto out;
 
-	ret = -ENOMEM;
-	nfsd_file_slab = KMEM_CACHE(nfsd_file, 0);
-	if (!nfsd_file_slab) {
-		pr_err("nfsd: unable to create nfsd_file_slab\n");
-		goto out_err;
-	}
-
-	nfsd_file_mark_slab = KMEM_CACHE(nfsd_file_mark, 0);
-	if (!nfsd_file_mark_slab) {
-		pr_err("nfsd: unable to create nfsd_file_mark_slab\n");
-		goto out_err;
-	}
-
 	ret = list_lru_init(&nfsd_file_lru);
 	if (ret) {
 		pr_err("nfsd: failed to init nfsd_file_lru: %d\n", ret);
@@ -959,10 +979,6 @@ nfsd_file_cache_init(void)
 out_lru:
 	list_lru_destroy(&nfsd_file_lru);
 out_err:
-	kmem_cache_destroy(nfsd_file_slab);
-	nfsd_file_slab = NULL;
-	kmem_cache_destroy(nfsd_file_mark_slab);
-	nfsd_file_mark_slab = NULL;
 	rhltable_destroy(&nfsd_file_rhltable);
 	goto out;
 }
@@ -1074,11 +1090,7 @@ nfsd_file_cache_shutdown(void)
 	nfsd_file_fsnotify_group = NULL;
 	fsnotify_put_group(nfsd_dir_fsnotify_group);
 	nfsd_dir_fsnotify_group = NULL;
-	kmem_cache_destroy(nfsd_file_slab);
-	nfsd_file_slab = NULL;
 	fsnotify_wait_marks_destroyed();
-	kmem_cache_destroy(nfsd_file_mark_slab);
-	nfsd_file_mark_slab = NULL;
 	rhltable_destroy(&nfsd_file_rhltable);
 
 	for_each_possible_cpu(i) {
diff --git a/fs/nfsd/filecache.h b/fs/nfsd/filecache.h
index b224902b438d7..0ad569277eba9 100644
--- a/fs/nfsd/filecache.h
+++ b/fs/nfsd/filecache.h
@@ -62,6 +62,8 @@ struct nfsd_file {
 	u32			nf_dio_read_offset_align;
 };
 
+int nfsd_file_cache_slabs_create(void);
+void nfsd_file_cache_slabs_destroy(void);
 int nfsd_file_cache_init(void);
 void nfsd_file_cache_purge(struct net *);
 void nfsd_file_cache_shutdown(void);
diff --git a/fs/nfsd/nfsctl.c b/fs/nfsd/nfsctl.c
index b4411b253ad8d..5d17b335f2ed5 100644
--- a/fs/nfsd/nfsctl.c
+++ b/fs/nfsd/nfsctl.c
@@ -3153,6 +3153,9 @@ static int __init init_nfsd(void)
 	retval = nfsd_drc_slab_create();
 	if (retval)
 		goto out_free_pnfs;
+	retval = nfsd_file_cache_slabs_create();
+	if (retval)
+		goto out_free_drc;
 	nfsd_lockd_init();	/* lockd->nfsd callbacks */
 	retval = register_pernet_subsys(&nfsd_net_ops);
 	if (retval < 0)
@@ -3187,6 +3190,8 @@ static int __init init_nfsd(void)
 	unregister_pernet_subsys(&nfsd_net_ops);
 out_free_lockd:
 	nfsd_lockd_shutdown();
+	nfsd_file_cache_slabs_destroy();
+out_free_drc:
 	nfsd_drc_slab_free();
 out_free_pnfs:
 	nfsd4_exit_pnfs();
@@ -3205,6 +3210,7 @@ static void __exit exit_nfsd(void)
 	nfsd4_destroy_laundry_wq();
 	unregister_cld_notifier();
 	unregister_pernet_subsys(&nfsd_net_ops);
+	nfsd_file_cache_slabs_destroy();
 	nfsd_drc_slab_free();
 	nfsd_lockd_shutdown();
 	nfsd4_exit_pnfs();

-- 
2.43.0

