Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797024;
	b=T5ticA+ParMqm+tS/5LWFzeHOIx1DSNQ8RHOYtBN7+HJTIC7rEnkYnmmYrXHpo7NOm2Z
	 JFalkOPx8Q+6UjOzfgfhNq3/7G4gVT2PtZT8l4/zBN4jZULwDKKL5Kobx9gN9vmqA0PQN
	 xSaXiPR9p7Wn+iLrfDY+iw89cYQVyin3tmC8eN5WM7bG+H3zuRSNMEG2vSHT+bg+z1skc
	 sFAO5so+Ohqorb8tMlg4fmgPA6ZKFRZXCgoZqf7Gfn9oI9LP2TuOCHiM1KMFwp4o8/jIE
	 ngwfggzHpvQWoaV4TNNC8Ruk+NXxN6UOxtBlugw7UnJaNfHOf/RWNivHItaiQVMHxvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797024;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kZvpGkCUfXkQYbHdBmD1BgJQi149c8ywSSkxikaq7FY=;
	b=FS21RF5L+gtqg8g8eFBZCpD20XGh3wAITA3f7NBhP1eU3okER4nRWQW5fj9BD0iEzU8j
	 HVqo9d9+j25WhTSfG2FlOtqW2MIRko5FIuwhqlGPUa/y7VG7+620OAnP3bNU67vE6edpu
	 Jdh97l/HUl6ki9zSa++zDdR/dmsAtbHUHXB5rn3yJsjt4z0ggT+iWv/kuR4DRS24S1UN4
	 Wk7aZoiE5Js2OPN7RSsb5A+vIOS20fuhCJnXZ38+4/mVzux0qsFmKa98+tXk6Ka5X5T5T
	 HcBOC0MIWMoS3zGItbEC0u8fvgUmHrRdI/tNforNJc43ltxXD0j0ojQDc3GXHHAnSHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HNJGOGn2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 3CD59606A31A;
	Sun, 20 Dec 2026 20:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HNJGOGn2
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 338891F000DE;
	Sun, 20 Dec 2026 20:03:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797797023;
	bh=kZvpGkCUfXkQYbHdBmD1BgJQi149c8ywSSkxikaq7FY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HNJGOGn2XiWGe4zXwFhchpTyBNwgaS6ExG6RbqHA+HcumevMU7pIbv7R7XNgEGSZu
	 U9+7eREOhgZO09k3SLCVOIWKieGiJdK5h5AwKBZ4gneBD2KpBXFxggAGPAQQwtuuJq
	 jzWxQuplZF7Eb81uC4VNUPQnzYx9aoLO9EMvCmJ8OfyAcAXJxftKGlaFBIAnLcS6gI
	 hTznbBk4QU0lGxwSkFem3DTH9oEWCbDn+5n37yH766QFszBlY3UEOQXR0hhZschyD8
	 kQzZ05iYd8F7k9tox4ya4K79ans2vuVjj/99bqHNJ1uGCU9JaKDc6000zF25wGB8ml
	 Nuc/Yner3fw4g==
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
Subject: [PATCH v9 07/15] NFSv4: Clear idmap keyring cache when the last client unloads
Date: Sun, 20 Dec 2026 22:03:00 +0200
Message-ID: <20261220200308.2963925-8-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261220200308.2963925-1-jarkko@kernel.org>
References: <20261220200308.2963925-1-jarkko@kernel.org>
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

When nfsv4 is a module that can be unloaded, track active idmap
instances and clear the idmap cache keyring from a work item once the
last client is destroyed, also dropping a matching key from the
request_key() cache of the current task. Built-in configurations keep
the cache, so that later mounts do not repeat userspace upcalls. Queue
the work on system_dfl_long_wq, as the flush can wait for a grace
period, and wait for it from normal process context while keeping
rpciod and nfsiod release paths non-blocking and reclaim-safe. Flush the
key types outside nfs_idmap_cache_mutex.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 fs/nfs/nfs4idmap.c | 49 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/fs/nfs/nfs4idmap.c b/fs/nfs/nfs4idmap.c
index f629c397557d..1ae5509d7139 100644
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
@@ -469,6 +480,11 @@ nfs_idmap_new(struct nfs_client *clp)
 	if (error)
 		goto err_destroy_pipe;
 
+	if (IS_MODULE(CONFIG_NFS_V4) && IS_ENABLED(CONFIG_MODULE_UNLOAD)) {
+		mutex_lock(&nfs_idmap_cache_mutex);
+		atomic_inc(&nfs_idmap_users);
+		mutex_unlock(&nfs_idmap_cache_mutex);
+	}
 	clp->cl_idmap = idmap;
 	return 0;
 err_destroy_pipe:
@@ -479,6 +495,21 @@ nfs_idmap_new(struct nfs_client *clp)
 	return error;
 }
 
+static void nfs_idmap_clear_workfn(struct work_struct *work)
+{
+	struct key *keyring = id_resolver_cache->thread_keyring;
+
+	mutex_lock(&nfs_idmap_cache_mutex);
+	if (atomic_read(&nfs_idmap_users)) {
+		mutex_unlock(&nfs_idmap_cache_mutex);
+		return;
+	}
+	keyring_clear(keyring);
+	mutex_unlock(&nfs_idmap_cache_mutex);
+
+	key_gc_flush(&key_type_id_resolver, &key_type_id_resolver_legacy);
+}
+
 void
 nfs_idmap_delete(struct nfs_client *clp)
 {
@@ -493,6 +524,24 @@ nfs_idmap_delete(struct nfs_client *clp)
 	rpc_destroy_pipe_data(idmap->idmap_pipe);
 	put_user_ns(idmap->user_ns);
 	kfree(idmap);
+
+	if (IS_MODULE(CONFIG_NFS_V4) && IS_ENABLED(CONFIG_MODULE_UNLOAD) &&
+	    atomic_dec_and_test(&nfs_idmap_users)) {
+#ifdef CONFIG_KEYS_REQUEST_CACHE
+		struct key *key = current->cached_requested_key;
+
+		if (key && (key->type == &key_type_id_resolver ||
+			    key->type == &key_type_id_resolver_legacy)) {
+			current->cached_requested_key = NULL;
+			key_put(key);
+		}
+#endif
+		queue_work(system_dfl_long_wq, &nfs_idmap_clear_work);
+		if (!(current->flags &
+		      (PF_WQ_WORKER | PF_MEMALLOC | PF_MEMALLOC_NOFS |
+		       PF_MEMALLOC_NOIO)))
+			flush_work(&nfs_idmap_clear_work);
+	}
 }
 
 static int nfs_idmap_prepare_message(char *desc, struct idmap *idmap,
-- 
2.47.3

