Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797116424;
	b=qqm3OQ8d0j80Oao9UCG4SYTJul2bEbz034Ynr8mOxs8mlb5/wYkimShHWPSJ6JBh/NfK
	 IDSnrbG7vpJ36u6QkDETU2gQ4klumVyzPOTfVqPBZ2ZsiiIGZuD0YplribztFnK5HGzru
	 scOvscvhvwZkWomsj95aQNo629Bs/foG0PQSkS0lOhUW8+XvtXZS4cpcNBemgfjgIkrWD
	 m2IYRx7qySOTBo+usLdhgUVDQaKvp1MKFjlniDcFr/3Mgo7IGWJqHlO6Jbn/38a18E1F9
	 tAf8YWMLUOcCcxDVwES67h8Q8qo+RuneRtFkYXuJgjy39LMEc297pqf7av30eO7dvkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797116424;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fvuOEJqnyWvJ9//Fbz9/qXp2mYltSWg11AXDzXrOJyk=;
	b=GIa1hr9zfKVVjq2KKGB5TLB6ZZccZ1kNMVJ/sQtXHsMayrP1Fpgop15TGutbgjw6AvyS
	 adoSl91QqYMnYOsJduThl5QRrNDv1ZkQyyq00yH2vA1rE2KQmhne0ujzh6PMfh6gOtrFU
	 i6tn9Vj/QjpJ3ixl1gZtc1nCBTLUfNPSkG/zK5tSc2xpZZ6XPEHNu/ngCAT3A3t+QfndS
	 4qpNH6F9pZdDDOMz7BzXWjCSyWNQbfXCJb/tEvIwFAyxBoAA0UClAfPn9aFnL7wfbw0cb
	 bf11LDc+V4TYcGirWWWdhPW5VjnhFDze6pMz/uyhXuGi+Y6nsyI7CQ0daI/T10LuO5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QyPKPm0x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id EC291606A334;
	Sat, 12 Dec 2026 23:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QyPKPm0x
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 1A4491F01566;
	Sat, 12 Dec 2026 23:00:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797116423;
	bh=fvuOEJqnyWvJ9//Fbz9/qXp2mYltSWg11AXDzXrOJyk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QyPKPm0xeFfGNNvZtqOfFvnnnGnCr/Od5zBhnKjuUWKDXxfrd4y5XrzQqNKEm8fwZ
	 n67U7Kml9ns+T8Rimqwxc3fRFPTWFOdYohq1HgygIaLe+N4qEEzWiPb1J82ywdAhXW
	 d3SGBbEFQjApMQNjj8BXGJtoAVTbvmpnPzXjoyHL7v45XisufSC3cpRZyQ/LzueIYr
	 HFnhZ/J9y8MbRRNwmznugHGeTcvdwHkRDI7ygRiJsq8Id8TRB3cVkeYbknPtG+M1om
	 p4XRkCBqXATJjoa26SozjMJbXL3YXiTe60EM1IbfvwzQgqVW+L2HlQzByyFgab4rPL
	 LPFP6XMMVbRnQ==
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
Subject: [PATCH v8 06/14] smb: client: Clear idmap/SPNEGO caches when the last session is unloaded
Date: Sun, 13 Dec 2026 00:56:44 +0200
Message-ID: <20261212225653.4053928-7-jarkko@kernel.org>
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

CIFS caches cifs.idmap and cifs.spnego keys in module-owned keyrings
that are only destroyed in module_exit().

Once keys pin the kernel module of the key type, the cached entries will
retain CIFS pinned after the last SMB session has been torn down.

Clear the idmap and SPNEGO cache keyrings via a work item when the last
session is freed, flushing synchronously from normal process context
while keeping workqueue and noreclaim socket-demux session releases
non-blocking and reclaim-safe.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 fs/smb/client/cifs_spnego.c | 14 +++++++++++++
 fs/smb/client/cifsacl.c     | 14 +++++++++++++
 fs/smb/client/cifsfs.c      |  4 ++++
 fs/smb/client/cifsproto.h   |  9 +++++++++
 fs/smb/client/misc.c        | 39 +++++++++++++++++++++++++++++++++++--
 5 files changed, 78 insertions(+), 2 deletions(-)

diff --git a/fs/smb/client/cifs_spnego.c b/fs/smb/client/cifs_spnego.c
index 44c407275680..8072f7b9811d 100644
--- a/fs/smb/client/cifs_spnego.c
+++ b/fs/smb/client/cifs_spnego.c
@@ -15,6 +15,7 @@
 #include <linux/key-type.h>
 #include <linux/keyctl.h>
 #include <linux/inet.h>
+#include <linux/ratelimit.h>
 #include "cifsglob.h"
 #include "cifs_spnego.h"
 #include "cifs_debug.h"
@@ -190,6 +191,19 @@ cifs_get_spnego_key(struct cifs_ses *sesInfo,
 	return spnego_key;
 }
 
+void
+cifs_spnego_clear_cache(void)
+{
+	int ret;
+
+	ret = keyring_clear(spnego_cred->thread_keyring);
+	if (ret)
+		pr_warn_ratelimited("Failed to clear SPNEGO cache: %d; cache pins remain\n",
+				    ret);
+	else
+		key_gc_flush(&cifs_spnego_key_type);
+}
+
 int
 init_cifs_spnego(void)
 {
diff --git a/fs/smb/client/cifsacl.c b/fs/smb/client/cifsacl.c
index fd5a0b72f574..2d656acfeb3c 100644
--- a/fs/smb/client/cifsacl.c
+++ b/fs/smb/client/cifsacl.c
@@ -13,6 +13,7 @@
 #include <linux/string.h>
 #include <linux/keyctl.h>
 #include <linux/key-type.h>
+#include <linux/ratelimit.h>
 #include <uapi/linux/posix_acl.h>
 #include <linux/posix_acl.h>
 #include <linux/posix_acl_xattr.h>
@@ -539,6 +540,19 @@ sid_to_id(struct cifs_sb_info *cifs_sb, struct smb_sid *psid,
 	return 0;
 }
 
+void
+cifs_idmap_clear_cache(void)
+{
+	int ret;
+
+	ret = keyring_clear(root_cred->thread_keyring);
+	if (ret)
+		pr_warn_ratelimited("Failed to clear idmap cache: %d; cache pins remain\n",
+				    ret);
+	else
+		key_gc_flush(&cifs_idmap_key_type);
+}
+
 int
 init_cifs_idmap(void)
 {
diff --git a/fs/smb/client/cifsfs.c b/fs/smb/client/cifsfs.c
index 3ff7295908f4..59fdd0a50fe0 100644
--- a/fs/smb/client/cifsfs.c
+++ b/fs/smb/client/cifsfs.c
@@ -2293,6 +2293,7 @@ init_cifs(void)
 
 out_clean_proc:
 	cifs_proc_clean();
+	cifs_cancel_session_cache_clear();
 	exit_cifs_idmap();
 out_cifs_swn_init:
 #ifdef CONFIG_CIFS_SWN_UPCALL
@@ -2341,6 +2342,9 @@ exit_cifs(void)
 	unregister_filesystem(&smb3_fs_type);
 	cifs_proc_clean();
 	cifs_release_automount_timer();
+	flush_workqueue(serverclose_wq);
+	flush_workqueue(cifsiod_wq);
+	cifs_cancel_session_cache_clear();
 	exit_cifs_idmap();
 #ifdef CONFIG_CIFS_SWN_UPCALL
 	cifs_genl_exit();
diff --git a/fs/smb/client/cifsproto.h b/fs/smb/client/cifsproto.h
index 15123c7b9373..9304a85a8ab9 100644
--- a/fs/smb/client/cifsproto.h
+++ b/fs/smb/client/cifsproto.h
@@ -58,8 +58,17 @@ do {									\
 } while (0)
 int init_cifs_idmap(void);
 void exit_cifs_idmap(void);
+void cifs_idmap_clear_cache(void);
+void cifs_cancel_session_cache_clear(void);
 int init_cifs_spnego(void);
 void exit_cifs_spnego(void);
+#ifdef CONFIG_CIFS_UPCALL
+void cifs_spnego_clear_cache(void);
+#else
+static inline void cifs_spnego_clear_cache(void)
+{
+}
+#endif
 const char *build_path_from_dentry(struct dentry *direntry, void *page);
 char *__build_path_from_dentry_optional_prefix(struct dentry *direntry,
 					       void *page, const char *tree,
diff --git a/fs/smb/client/misc.c b/fs/smb/client/misc.c
index a0e7818d3c8d..38b6758a97c5 100644
--- a/fs/smb/client/misc.c
+++ b/fs/smb/client/misc.c
@@ -9,7 +9,10 @@
 #include <linux/slab.h>
 #include <linux/ctype.h>
 #include <linux/mempool.h>
+#include <linux/mutex.h>
+#include <linux/sched.h>
 #include <linux/vmalloc.h>
+#include <linux/workqueue.h>
 #include "cifsglob.h"
 #include "cifsproto.h"
 #include "cifs_debug.h"
@@ -33,6 +36,11 @@ struct tcon_list {
 	struct cifs_tcon *tcon;
 };
 
+/* Serialize session admission with deferred idmap/SPNEGO cache clearing. */
+static DEFINE_MUTEX(cifs_session_mutex);
+static void cifs_cache_clear_workfn(struct work_struct *work);
+static DECLARE_WORK(cifs_cache_clear_work, cifs_cache_clear_workfn);
+
 /* The xid serves as a useful identifier for each incoming vfs request,
    in a similar way to the mid which is useful to track each sent smb,
    and CurrentXid can also provide a running counter (although it
@@ -74,7 +82,6 @@ sesInfoAlloc(void)
 
 	ret_buf = kzalloc_obj(struct cifs_ses);
 	if (ret_buf) {
-		atomic_inc(&sesInfoAllocCount);
 		spin_lock_init(&ret_buf->ses_lock);
 		ret_buf->ses_status = SES_NEW;
 		++ret_buf->ses_count;
@@ -86,10 +93,31 @@ sesInfoAlloc(void)
 		spin_lock_init(&ret_buf->chan_lock);
 		get_random_bytes(&ret_buf->enc_nonce_high,
 				 sizeof(ret_buf->enc_nonce_high));
+
+		mutex_lock(&cifs_session_mutex);
+		atomic_inc(&sesInfoAllocCount);
+		mutex_unlock(&cifs_session_mutex);
 	}
 	return ret_buf;
 }
 
+static void
+cifs_cache_clear_workfn(struct work_struct *work)
+{
+	mutex_lock(&cifs_session_mutex);
+	if (!atomic_read(&sesInfoAllocCount)) {
+		cifs_idmap_clear_cache();
+		cifs_spnego_clear_cache();
+	}
+	mutex_unlock(&cifs_session_mutex);
+}
+
+void
+cifs_cancel_session_cache_clear(void)
+{
+	cancel_work_sync(&cifs_cache_clear_work);
+}
+
 void
 sesInfoFree(struct cifs_ses *buf_to_free)
 {
@@ -101,7 +129,6 @@ sesInfoFree(struct cifs_ses *buf_to_free)
 	}
 
 	unload_nls(buf_to_free->local_nls);
-	atomic_dec(&sesInfoAllocCount);
 	kfree(buf_to_free->serverOS);
 	kfree(buf_to_free->serverDomain);
 	kfree(buf_to_free->serverNOS);
@@ -117,6 +144,14 @@ sesInfoFree(struct cifs_ses *buf_to_free)
 		kref_put(&iface->refcount, release_iface);
 	spin_unlock(&buf_to_free->iface_lock);
 	kfree_sensitive(buf_to_free);
+
+	if (atomic_dec_and_test(&sesInfoAllocCount)) {
+		schedule_work(&cifs_cache_clear_work);
+		if (!(current->flags &
+		      (PF_WQ_WORKER | PF_MEMALLOC | PF_MEMALLOC_NOFS |
+		       PF_MEMALLOC_NOIO)))
+			flush_work(&cifs_cache_clear_work);
+	}
 }
 
 struct cifs_tcon *
-- 
2.47.3

