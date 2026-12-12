Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797116420;
	b=AQNcmWuF5PxVe+aR3cejrFwauh6ntlOO23qVEaE16CQtG8mRPg5AzXE717RoFm6qqZrJ
	 bYXyDcd+4jHUiAW3bGRi0i2/r295y8Cw2Va4fxARvM/QQk2/4DcJ7kmw4UDr4wyqx9ODr
	 kxCktsfTwTvatUC4HhdR8csG9oT50PWQMdjt3PLolN4+EQfhMRhUCGwsqTCHPoy+CmhYL
	 h5++xrMO0olcITQwKVy1fpSAdSDv0Pr73obyMUAe8zBhjExAjxuYjEL+LClhy902dBKAK
	 umMj8jZvNn6padDYmh5By6s1oVnDz1Nk1VKBZ8xJgWKcDkp1pRvBqcqOG9XdBHy58lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797116420;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=B21F4MMH3EK7Ot8MwHpnhDRRqWB5Ar+BIUo8K2MHwiY=;
	b=HMCTQgXlY+CU4eGE1JyL/ljxDXbpvD0V6wfSWNFE4XApe2tStfYD0V4sd4qNEdcOwU69
	 dwLMM2zHX6o2GJlFgKeD6S/VqcRsXa3WxdDTLoAHrYlDChbKitdW76pjj9QhWjI2bQ92s
	 mvz0/dakC8d5Kj/Ub/dtHEdLQNoGD82Hqczo6ORewhoI2yMVxfk9HMaUIwgLExwwcHI7n
	 sDGPDV2SCDdsS3iCPyzYBNB2wO70SK5Nadmi/EUcCeeAkFJmQ5MIF8IN7EBwmxBz/O81T
	 hvvDUoeT8mPWZarCiCuPvQEldyqONf9lGi0lXhqVEx7/YNduTLGOmzUS4r8SsnLJ6YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=op6TxVwS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 73A92606A32D;
	Sat, 12 Dec 2026 23:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=op6TxVwS
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 555891F01564;
	Sat, 12 Dec 2026 23:00:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797116420;
	bh=B21F4MMH3EK7Ot8MwHpnhDRRqWB5Ar+BIUo8K2MHwiY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=op6TxVwSLus59lfWlBgqJQqU31J2eanj7e3/ZSKE381Ap6SxitI17k45emSdpAqUK
	 sn73pLdMeClF/K0MGzhChA1y6WHiuSFeMy+crqDvtgExvbPhKsvYNkfhTrBS2BgkAJ
	 aRwwLHoOvwlu1nVMwkAdIp8YCxaOGdL3VfZlT59eOzP4PV07e/kRGOowpFqK9SfLAy
	 wTnszUHacnog4jgaOIrNuZur1LxUrG31YLBtkd6G/3TN0KWfDi/xorCLCO2Ww2nb7G
	 H2iV0k0hZY4OQy99jTeW5de0NU2hNINDQ0/2DHArpO8bVuL3EMctfKzfunjuvXVmv5
	 WkjsmX+A+etuw==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: keyrings@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	linux-afs@lists.infradead.org,
	linux-cifs@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-s390@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	netdev@vger.kernel.org,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Anna Schumaker <anna@kernel.org>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Christoph Hellwig <hch@lst.de>,
	David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Jakub Kicinski <kuba@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jens Axboe <axboe@kernel.dk>,
	Jonathan Corbet <corbet@lwn.net>,
	Keith Busch <kbusch@kernel.org>,
	Marc Dionne <marc.dionne@auristor.com>,
	=?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Sagi Grimberg <sagi@grimberg.me>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Simon Horman <horms@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Sven Schnelle <svens@linux.ibm.com>,
	Tom Talpey <tom@talpey.com>,
	Trond Myklebust <trondmy@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH v8 05/14] NFSv4: Clear idmap keyring cache when the last client unloads
Date: Sun, 13 Dec 2026 00:56:43 +0200
Message-ID: <20261212225653.4053928-6-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212225653.4053928-1-jarkko@kernel.org>
References: <20261212225653.4053928-1-jarkko@kernel.org>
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

id_resolver_cache->thread_keyring caches id_resolver and
id_resolver_legacy keys up until nfs_idmap_quit() tears down the keyring.

Once keys pin the kernel module of their key type, the cached keys
prevent module_exit() from ever happening.

Track active idmap instances with an atomic counter and clear the idmap
cache keyring via a work item once the last client is destroyed,
flushing synchronously when called from normal process context while
keeping rpciod and nfsiod release paths non-blocking and reclaim-safe.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 fs/nfs/nfs4idmap.c | 40 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/fs/nfs/nfs4idmap.c b/fs/nfs/nfs4idmap.c
index f629c397557d..140601d293b3 100644
--- a/fs/nfs/nfs4idmap.c
+++ b/fs/nfs/nfs4idmap.c
@@ -47,6 +47,10 @@
 #include <keys/request_key_auth-type.h>
 #include <linux/module.h>
 #include <linux/user_namespace.h>
+#include <linux/mutex.h>
+#include <linux/ratelimit.h>
+#include <linux/sched.h>
+#include <linux/workqueue.h>
 
 #include "internal.h"
 #include "netns.h"
@@ -58,6 +62,12 @@
 static const struct cred *id_resolver_cache;
 static struct key_type key_type_id_resolver_legacy;
 
+/* Serializes new idmap admission with deferred idmap cache clearing. */
+static DEFINE_MUTEX(nfs_idmap_cache_mutex);
+static atomic_t nfs_idmap_users = ATOMIC_INIT(0);
+static void nfs_idmap_clear_workfn(struct work_struct *work);
+static DECLARE_WORK(nfs_idmap_clear_work, nfs_idmap_clear_workfn);
+
 struct idmap_legacy_upcalldata {
 	struct rpc_pipe_msg pipe_msg;
 	struct idmap_msg idmap_msg;
@@ -242,6 +252,7 @@ int nfs_idmap_init(void)
 
 void nfs_idmap_quit(void)
 {
+	cancel_work_sync(&nfs_idmap_clear_work);
 	key_revoke(id_resolver_cache->thread_keyring);
 	unregister_key_type(&key_type_id_resolver);
 	unregister_key_type(&key_type_id_resolver_legacy);
@@ -469,7 +480,10 @@ nfs_idmap_new(struct nfs_client *clp)
 	if (error)
 		goto err_destroy_pipe;
 
+	mutex_lock(&nfs_idmap_cache_mutex);
+	atomic_inc(&nfs_idmap_users);
 	clp->cl_idmap = idmap;
+	mutex_unlock(&nfs_idmap_cache_mutex);
 	return 0;
 err_destroy_pipe:
 	rpc_destroy_pipe_data(idmap->idmap_pipe);
@@ -479,6 +493,24 @@ nfs_idmap_new(struct nfs_client *clp)
 	return error;
 }
 
+static void nfs_idmap_clear_workfn(struct work_struct *work)
+{
+	int ret;
+
+	mutex_lock(&nfs_idmap_cache_mutex);
+	if (!atomic_read(&nfs_idmap_users)) {
+		ret = keyring_clear(id_resolver_cache->thread_keyring);
+		if (ret) {
+			pr_warn_ratelimited("NFS: Failed to clear idmap cache: %d; cache pins remain\n",
+					    ret);
+		} else {
+			key_gc_flush(&key_type_id_resolver);
+			key_gc_flush(&key_type_id_resolver_legacy);
+		}
+	}
+	mutex_unlock(&nfs_idmap_cache_mutex);
+}
+
 void
 nfs_idmap_delete(struct nfs_client *clp)
 {
@@ -493,6 +525,14 @@ nfs_idmap_delete(struct nfs_client *clp)
 	rpc_destroy_pipe_data(idmap->idmap_pipe);
 	put_user_ns(idmap->user_ns);
 	kfree(idmap);
+
+	if (atomic_dec_and_test(&nfs_idmap_users)) {
+		schedule_work(&nfs_idmap_clear_work);
+		if (!(current->flags &
+		      (PF_WQ_WORKER | PF_MEMALLOC | PF_MEMALLOC_NOFS |
+		       PF_MEMALLOC_NOIO)))
+			flush_work(&nfs_idmap_clear_work);
+	}
 }
 
 static int nfs_idmap_prepare_message(char *desc, struct idmap *idmap,
-- 
2.47.3

