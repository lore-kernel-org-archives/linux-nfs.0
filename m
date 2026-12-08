Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734721;
	b=APZCBLqrrv27xtod/gHHs48Vz4Z+2TrjqJwwGg4ONJ1N7wocl+Y0LW9lmTpwKm4LvZBT
	 osAKeTx0Mp6loJNNXwWWqWeLH5nAP5rlXyMqx0HN+j2CbrNumKyLhjyh15JENJzEEUluY
	 AQ53DKi0XByX/4rv2yO9nMShnBBqcGZLxbAxBE5wkXMhsuX1F8fRXdCITEioSx259PWef
	 UY4Vl7a1j6iHZPgSeF6jQ7MCPYWdYlBj8VMuk5Om30m6VcO9Z6YtaZ6GnFhUH0lCp3+1n
	 /BJ0W7j1Jje5jsBiDlBqWP8KOuK6syt+aWbd79r6AaD7VKQMMNiaQh8eAm4fxzp2rgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bOk+OJdkNvshXPbJ7PHlU2wDzknYl11UHgY4PzD7Wss=;
	b=MyaKE3GXlV8o7IkBT2Lf7HysTf/k6tUC0XY/P1CJ3cmFKmx0hOhG0X1D1X3qSHpI3ou4
	 EPrW+9IaKHMAFYMuu2kXz0GuYczR3fjhWV9QtrzgJfVShj2jT90OLBNZiI/Km2Cqufl4k
	 5cBQHDH8MSFhF1GJ+koOMLSSWDDBA3ycGBYhzi9lGTRl0fOUGtq7QJXbFgtiaDyVgcVDM
	 FDvmzvAB1ijJugRIuc0wXmPNWasWQGcuQLsllf5gjRGfyXBFxXXv9lPD4UfaWfYgWu+41
	 fstiZGzMvn/TMsfDlYHwo54BcfLQ0s1plT3RM7lp1tVwud7mnCFBQKTwuDLxVfSVpzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b="j/R+ACmC";
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA02B606A333
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 12:58:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA02B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=j/R+ACmC
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-862b98b2e47so394622a34.2
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 04:58:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796734720; x=1797339520; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bOk+OJdkNvshXPbJ7PHlU2wDzknYl11UHgY4PzD7Wss=;
        b=j/R+ACmCCHLIXYBiPNFBUvioHwNm9BwAPMOqM81LyEId9hB/K5ivJ0rdfXKOPki2tz
         Nfo/KzX/vTIvEJUDNgzGddxztsOChCm3op8LEwwgEP0GLdyrIC0vKur3aZqGdmS7v2ND
         +1NQwl/QxSFMz5xX6duu+zrMQ2c7oMrtNxtijWxVVu1ULb5axs/lmhjWWyUlTnjbYjeD
         Tm1YjleMprmsuW4vEtHkUvzTk2+UUs9LIaAhYN8qmj3RID7v2h+W5f4+wr8SbsUCVjhG
         w//Yi1rGhgTwT+yXla2qIHwtS+0k3SX/sInmgxFfVqgYNwdqRnr+5QIykE6K97p3tx8n
         Gymg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734720; x=1797339520;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bOk+OJdkNvshXPbJ7PHlU2wDzknYl11UHgY4PzD7Wss=;
        b=heZtIzBumgZAXgIX9Q5gavmq/1BhFoutb4QoH9C9Z5m1IDamcq3lqPZkaY5hcm527C
         fLt/xB3lYf/pUm9aXPQJEqR4IfDaJkwyyHM2Ek+REdPEziwJvvIXwx1G2Q9SHUNx1Uny
         euPHPcFi6x8CTTz6G/+jglEjWEYwMg8ycjCI2v5L2u3/hRccR2GU7LGpyXRNmKV39dFL
         jYlpkR+BIt9J9WbJBKO3E1dMoGhKY6ZO4SM8K5+K+wnCQdrUl8UsqeTmOU5soYoVpU0/
         0dQ4JYY2OSbkQSMKOPJZ038lsWvuDYLX5eoUSksC1b0S/coTwVEY5PwUX53TUW3AqthZ
         /TgA==
X-Forwarded-Encrypted: i=1; AL+hErF5L7nv03458BZeqsRHA04DKjzNwJGbMGTGcjC6vErZ5E+0oAb07uaY8E8sBa2FWfsWtUZ6L35xhwI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8EEbnfG0yOMtquX+7GbLNkqTegR3xqK+U7YHRbtQTaGv4UnD5E
	KODScNMnsXxp54+tWH1hvPjh9Jx3cv0/WlykgqpziflbKGbSRf1B8i8np+noADEIZ2s=
X-Gm-Gg: AZFdTZcDQBIlH9JQ9VP6kSd/UodcK7qLzXJ7uN3cKQk7FwnU5A/i+yaBmii9yF0DqSk
	Mk+6dmta6iTJKUC6iEJCwVRyzA2Qm+tc4O60LAR1yllkfNlCn80HHVMnqfwqoMb9OR7wyt+pDnZ
	S+zScguv5M/yTys1Qu7GNRQ0agrGxaCazrC6kdiIqGNDX+UAYeBp69JVLcPDMH1pIVSaqkU4omW
	fuMArW/WxFU9Ofm95h3HyGPgMVk2b98uwGLoLAoQXE971t3vtjOh4bjrPzxTW+N3+PqWtdC6pP8
	KrbukFIcBEMGifJcOpZFF6P+4/uIKxLXe34Gq5+2DsNXUTf9f3FqJMuyfxwNWwFnKuTIjY5aGY4
	JLrfu4VBSN1V4dUz5plQvnSMsZnSUP/HI/HyTXDSHbKJs7vigvc+eUKxHXQ/whUHFD0E+IlPObO
	Jqj26ADXfDU+tAZ5ivBB3Zz5ngK8ndCJYTMfCBWZE5vhE1IG0Cgi9AJWSTZir+lPoqY5leNlQwd
	6B1vdgRItvcCVy3eJZZ3piGBbnVDl1jaNINHjSI6xaNlWtsy2rgcNWBl8TsDMlvq10/lJO3L4ij
	yVvsDqMRnsZyuZqJLiz968b6SxPbS6/jKCLtlszL+iEMTEh8mVukabTRYVsziq3y1sMPGThjWTO
	cWp4Fyb/NInHgdIsZWy0=
X-Received: by 2002:a05:6830:924:b0:862:c3f1:6353 with SMTP id 46e09a7af769-863f89b2783mr17279132a34.11.1796734719615;
        Tue, 08 Dec 2026 04:58:39 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f82f1efcsm14239908a34.13.2026.12.08.04.58.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:58:39 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v6 13/14] NFS: wait and resend a folio refused with -EAGAIN in nfs_wb_folio()
Date: Tue,  8 Dec 2026 07:58:21 -0500
Message-ID: <f125b4f74b2b4c3ab9fc20e2efc1e21732a66c01.1796732785.git.bcodding@hammerspace.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796732784.git.bcodding@hammerspace.com>
References: <cover.1796732784.git.bcodding@hammerspace.com>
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

From: Benjamin Coddington <bcodding@hammerspace.com>

A pNFS layout driver can refuse a write with -EAGAIN so that it is
resent.  Flexfiles does so from ff_layout_pg_init_write() when the
layout segment's mirror count no longer matches the descriptor's, and
from ff_layout_pg_get_mirror_count_write() when there is no layout
segment and the file's layouts carry FF_FLAGS_NO_IO_THRU_MDS.
nfs_do_writepage() redirties the folio and returns the -EAGAIN.

nfs_writepages() resends it, but nfs_wb_folio() returns it to its callers:
nfs_update_folio() through nfs_try_to_update_request(),
nfs_flush_incompatible(), nfs_read_folio(),
nfs_invalidate_folio() and nfs_launder_folio().  A read(2) or write(2) on a
blocking file then fails with EAGAIN, for example when the folio is dirty
while a layout is being recalled.

Resend the folio from nfs_wb_folio(), and wait a second before every
resend after the first.  The caller holds the folio lock throughout.
That used to be unsafe: writeback kept its layout segment in use while
it waited for that folio, so a recall, and with it the layout this
resend needs, could wait on the folio.  A pageio descriptor no longer
keeps its segment in use.

A fatal signal ends the wait, and a softerr mount still gets the
-EAGAIN, as it does from nfs_writepages().  nfs_migrate_folio() doesn't
resend: it ignores the result and returns -EBUSY while the folio still
has requests, and resending would hold up compaction.
nfs_launder_folio() doesn't resend from an exiting task or a kernel
thread, where a file can be released and no signal ends the wait.

Fixes: 1d62e659c0bf ("NFSv4/flexfiles: honor FF_FLAGS_NO_IO_THRU_MDS in pg_get_mirror_count_write")
Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
---
 fs/nfs/file.c          |  6 +++++-
 fs/nfs/write.c         | 44 ++++++++++++++++++++++++++++++++----------
 include/linux/nfs_fs.h |  1 +
 3 files changed, 40 insertions(+), 11 deletions(-)

diff --git a/fs/nfs/file.c b/fs/nfs/file.c
index b377c16c92fe..e90073b955cb 100644
--- a/fs/nfs/file.c
+++ b/fs/nfs/file.c
@@ -571,7 +571,11 @@ static int nfs_launder_folio(struct folio *folio)
 		inode->i_ino, folio_pos(folio));
 
 	folio_wait_private_2(folio); /* [DEPRECATED] */
-	ret = nfs_wb_folio(inode, folio);
+	/* No signal ends a wait to resend in an exiting task or a kthread */
+	if (nfs_current_task_exiting() || (current->flags & PF_KTHREAD))
+		ret = nfs_wb_folio_noresend(inode, folio);
+	else
+		ret = nfs_wb_folio(inode, folio);
 	trace_nfs_launder_folio_done(inode, folio_pos(folio),
 			folio_size(folio), ret);
 	return ret;
diff --git a/fs/nfs/write.c b/fs/nfs/write.c
index 31223d9e947b..fa08602678c7 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -2077,15 +2077,8 @@ int nfs_wb_folio_reclaim(struct inode *inode, struct folio *folio)
 	return 0;
 }
 
-/**
- * nfs_wb_folio - Write back all requests on one page
- * @inode: pointer to page
- * @folio: pointer to folio
- *
- * Assumes that the folio has been locked by the caller, and will
- * not unlock it.
- */
-int nfs_wb_folio(struct inode *inode, struct folio *folio)
+static int __nfs_wb_folio(struct inode *inode, struct folio *folio,
+			  bool resend)
 {
 	loff_t range_start = folio_pos(folio);
 	size_t len = folio_size(folio);
@@ -2095,6 +2088,7 @@ int nfs_wb_folio(struct inode *inode, struct folio *folio)
 		.range_start = range_start,
 		.range_end = range_start + len - 1,
 	};
+	bool resent = false;
 	int ret;
 
 	trace_nfs_writeback_folio(inode, range_start, len);
@@ -2103,6 +2097,17 @@ int nfs_wb_folio(struct inode *inode, struct folio *folio)
 		folio_wait_writeback(folio);
 		if (folio_clear_dirty_for_io(folio)) {
 			ret = nfs_writepage_locked(folio, &wbc);
+			if (ret == -EAGAIN && resend &&
+			    !(NFS_SERVER(inode)->flags & NFS_MOUNT_SOFTERR)) {
+				if (resent)
+					schedule_timeout_killable(HZ);
+				if (fatal_signal_pending(current)) {
+					ret = -ERESTARTSYS;
+					goto out_error;
+				}
+				resent = true;
+				continue;
+			}
 			if (ret < 0)
 				goto out_error;
 			continue;
@@ -2119,6 +2124,25 @@ int nfs_wb_folio(struct inode *inode, struct folio *folio)
 	return ret;
 }
 
+/**
+ * nfs_wb_folio - Write back all requests on one page
+ * @inode: pointer to page
+ * @folio: pointer to folio
+ *
+ * Assumes that the folio has been locked by the caller, and will
+ * not unlock it.
+ */
+int nfs_wb_folio(struct inode *inode, struct folio *folio)
+{
+	return __nfs_wb_folio(inode, folio, true);
+}
+
+/* As nfs_wb_folio(), but a folio refused with -EAGAIN isn't resent */
+int nfs_wb_folio_noresend(struct inode *inode, struct folio *folio)
+{
+	return __nfs_wb_folio(inode, folio, false);
+}
+
 #ifdef CONFIG_MIGRATION
 int nfs_migrate_folio(struct address_space *mapping, struct folio *dst,
 		struct folio *src, enum migrate_mode mode)
@@ -2133,7 +2157,7 @@ int nfs_migrate_folio(struct address_space *mapping, struct folio *dst,
 	 */
 	if (folio_test_private(src)) {
 		if (mode == MIGRATE_SYNC)
-			nfs_wb_folio(src->mapping->host, src);
+			__nfs_wb_folio(src->mapping->host, src, false);
 		if (folio_test_private(src))
 			return -EBUSY;
 	}
diff --git a/include/linux/nfs_fs.h b/include/linux/nfs_fs.h
index 29f59796ed57..da8931814516 100644
--- a/include/linux/nfs_fs.h
+++ b/include/linux/nfs_fs.h
@@ -627,6 +627,7 @@ extern int  nfs_update_folio(struct file *file, struct folio *folio,
 extern int nfs_sync_inode(struct inode *inode);
 extern int nfs_wb_all(struct inode *inode);
 extern int nfs_wb_folio(struct inode *inode, struct folio *folio);
+int nfs_wb_folio_noresend(struct inode *inode, struct folio *folio);
 extern int nfs_wb_folio_reclaim(struct inode *inode, struct folio *folio);
 int nfs_wb_folio_cancel(struct inode *inode, struct folio *folio);
 extern int  nfs_commit_inode(struct inode *, int);
-- 
2.53.0

