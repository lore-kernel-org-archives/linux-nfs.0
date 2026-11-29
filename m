Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795971975;
	b=gf4MhhqQpGwFqvaoa4FitwBSGTx7tkN9IbNoiM2U2bplyBGble0a549R3dW/+RbEfUgy
	 lLSF1cGViAeBqvlvoJgi66OZohNQmU1VKagpWjO1F9oxcEXDRWjdd4XqYV4eQ7jvUiPzB
	 FZ/bAcEvP5YC4w99/Uzt5L8B4scOpYzr2Am+rgkyVj3DkUJzC2sEp4QgRX4FYNNoqdJg9
	 YLb8+sQw3GvmYSmWbIlsFKR91rxdXEyUR0GkXxFJlsPmVTCTiCih29gYc9vO6M73EDO4D
	 l+94Y3cvkVbC0bGNltO8ii2vp4b1vNcfibcaRERyr4VJifrMI1Lca16rrqCNksJvL+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795971975;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xfAfIkcEoyfUWsQzROW1uXPZWmHVHjjhcwVHDEwpius=;
	b=AHJWjO537ztksjNy0cNgjuFYK+ltGIgD0dE/aTStvdJXTv0HzBcZX2DR4B0JuPpJpxNZ
	 NjILf7Du7AIJMrLxjWotiREQGuuIobC1O0sUn8CIaZUoPhRUWh/Dez9rQ6QOrqqZbnoWM
	 xXd1FA2zZZsjgjqq6XpopBgPn8rw61fd61AjgHa5qAUhSn9DAqRpXoVGipwWjMP9jXXfR
	 4S+87YeX+nZPHdLqd2nTHRSmTDnSZ7MhkXfr7yF8mvswbcPaf9/Xkzs+zSKPi+Ll9h04l
	 pEDW8f3lk+OCcbScYTVWerNH9ejAM1R95nHY9V9NJuEJwmigLFPt1n1qEXfsbtwIC/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYl2fVjz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 7B84B606A325;
	Sun, 29 Nov 2026 17:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYl2fVjz
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 4A9741F00923;
	Sun, 29 Nov 2026 17:06:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795971975;
	bh=xfAfIkcEoyfUWsQzROW1uXPZWmHVHjjhcwVHDEwpius=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kYl2fVjz0PJEBA24kCqlMKt6VcFw3NSexYmRku+UMkWzNNcPL9Um457u0gK6se3jC
	 YibCVdBIAaomf6H7rb0eFjhHOwN7xNmgHJelNmR7TB+ELve2uJ1vJMl1JnSclZKa67
	 ASRzCp6cDMP7wtmnJOmoDVvcmS86mKkLMJLo4BCL3AfULnqNEUuhfHV2VY+Yr8NaXI
	 ZSJDJqw7cxvisgmayu2V5oY3/SpMO7eGxIH/8KEaC+D3UNdWUQHVhIsIrhuiwyTq2o
	 YEUgxRWdnWtYkqB/j135xb6Q9c9wXXk0zE9GtvBq76fi4vd4AjXDnVSXEAAz1ot5Hd
	 c8hyONVvm9U3Q==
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
	samba-technical@lists.samba.org,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Anna Schumaker <anna@kernel.org>,
	Bharath SM <bharathsm@microsoft.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	David Howells <dhowells@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Jakub Kicinski <kuba@kernel.org>,
	James Bottomley <James.Bottomley@HansenPartnership.com>,
	James Morris <jmorris@namei.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Marc Dionne <marc.dionne@auristor.com>,
	=?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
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
Subject: [PATCH v7 06/14] smb: client: Clear idmap/SPNEGO caches when the last session is unloaded
Date: Sun, 29 Nov 2026 19:05:35 +0200
Message-ID: <20261129170543.2915157-7-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129170543.2915157-1-jarkko@kernel.org>
References: <20261129170543.2915157-1-jarkko@kernel.org>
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
index d8f30c35cbe5..814fe4dfbdad 100644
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
index 9faba158f8b6..d2eaefe9db69 100644
--- a/fs/smb/client/cifsfs.c
+++ b/fs/smb/client/cifsfs.c
@@ -2292,6 +2292,7 @@ init_cifs(void)
 
 out_clean_proc:
 	cifs_proc_clean();
+	cifs_cancel_session_cache_clear();
 	exit_cifs_idmap();
 out_cifs_swn_init:
 #ifdef CONFIG_CIFS_SWN_UPCALL
@@ -2340,6 +2341,9 @@ exit_cifs(void)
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
index a8f4c8644562..89fb4a685d41 100644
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
@@ -84,10 +91,31 @@ sesInfoAlloc(void)
 		spin_lock_init(&ret_buf->iface_lock);
 		INIT_LIST_HEAD(&ret_buf->iface_list);
 		spin_lock_init(&ret_buf->chan_lock);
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
@@ -99,7 +127,6 @@ sesInfoFree(struct cifs_ses *buf_to_free)
 	}
 
 	unload_nls(buf_to_free->local_nls);
-	atomic_dec(&sesInfoAllocCount);
 	kfree(buf_to_free->serverOS);
 	kfree(buf_to_free->serverDomain);
 	kfree(buf_to_free->serverNOS);
@@ -115,6 +142,14 @@ sesInfoFree(struct cifs_ses *buf_to_free)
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

