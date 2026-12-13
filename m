Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165678;
	b=NEOY7XqETku4PrvD3E1jEfwJU8GBZBflqWnlAjq1dIN369UB8nj40QpbS1/RXv8pD+eA
	 /y73dEj8ll8sfdYd+J3Zt6QOHjcNPjQzVSE43ZtAz8qJojLeUDq2E8zqe7lvJI8kYbmWD
	 MybNbkwlFZupE8kkb4SstUpTrO54tEGow4gX3FGhO6ucI8irOP0kPkHN591hnAMICXUEo
	 wCWXe7leYoN4LHz73KNShCzIeirbcWmmqABK0ntiIm4K/7UTK/lpHQtEgeVS6WgMWnwI2
	 QdXJ6RKIVWQSsiQpQeQ2VUozv1YyKQN0WyEj1u+MjD4Me0lZ60Q25/bm6BqeQup3dUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=eY3bUXQ8er3AUsLmWrzejBotA6N0E205Hi0pW0nEC1Y=;
	b=jf/ihYtq+737Ge2tfuRvVxYYUW3K+15q6zkcYyWKt6cDXGs2LEELVLcTlq+EWoMGd8G7
	 /781iZXK8liHT/Xcrru3ZYJTSajdGkbUgQFMOpaLuB3w/4EJW0s1eG9fihsENW9D01PnP
	 KVmlDUx3NjZcEyOZzdjqAQ7PbBwy1rCJBjncysSbaA/aqLUdz8lo5CDHZ1+dfJINVGDVd
	 UcI2z4MX2bTK3iiK26H4EkfJfDXVtMPpun9f1feZBzinJs0CKAzR0zjziKEBDBZbieaPM
	 ZY4B1Try7Wjgpe6GQjT3wHYN+JLaBv20uogPSJXGzDvnN0TzLRZpZtvPVnTVNUuX5rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vastdata.com;
	spf=pass smtp.mailfrom=vastdata.com;
	dkim=pass header.d=vastdata.com header.i=@vastdata.com header.a=rsa-sha256 header.s=google header.b=VyWF1o01;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D99E606A31D
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 12:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D99E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vastdata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vastdata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vastdata.com header.i=@vastdata.com header.a=rsa-sha256 header.s=google header.b=VyWF1o01
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1319160f8f.1
        for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 04:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=vastdata.com; s=google; t=1797165676; x=1797770476; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eY3bUXQ8er3AUsLmWrzejBotA6N0E205Hi0pW0nEC1Y=;
        b=VyWF1o01+rF4IMpaBqTXvvV7Vaxc396iX6kSQ0hN8gxks6h87Pj2ofY7hsBZgwMt2U
         1+OhtQ2d6dgyUv39GoKlb1Z6hma+WTq+u1eciW1a30GUjPR35fr3qtTmfM2x6/+jmKXH
         NoIrjhufUeVs3Gma1+txYyE4+meQyvcrv8kieUtWmnz9lC7VulkiGKLWsqKR9lm/TkaY
         tuRGzdgX88fmBzGV9G8UkAtEIyNk8DLUO2JmLabeflt/EKEpDHn8GALateNtPw10fyM1
         lTv21VaLCNcwgAEbPmTHb/UEmn+cBq07ULWjuNBnyb4DfRb4gIfzjWuIqBEDK5mM0WFW
         qC2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165676; x=1797770476;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eY3bUXQ8er3AUsLmWrzejBotA6N0E205Hi0pW0nEC1Y=;
        b=Um0bND/6UdtJQrkvy7fxEHMbuln4n2bwx5IX6bUJH/PcpCsz1HW3AcARixM2fuQ/5Q
         PQi4mt4D0ciG5jNK2N92WyTvFFDTH6khUot2t0Fe0svdvQU/JV+v5F+w5tztgkIsuUiR
         IsYaG2mq9tU0vDIMleaJIyJljbOUWQmC06W/gkAaRFfad1iGiorKCvSpClo1mBT1kq5n
         PmxcxjBlEfnbC0gz483XG/xs+ZmQHMW2IoItkqeKkSzpUx9YWGsmyeiQNJGtY38bwVR/
         mcY7wQFk4ryDqhqftN8uljFxzJ1W1sQVh0902ft/CMkIvL0lx5Lapx7SSvVHEalMVd3H
         KlSg==
X-Gm-Message-State: AB4q+uEWdlctptUN3aplIRqhkd0FtyEyhyz0iZ0FgZuhxnMJ8mDeDLLj
	cZ6KeNQLtRJBUmWJxqlZKVtdXOESEg8sf6mdtyPA6xC3hfMaYyjQ85AsA5lvN9Cmgz5cuxwiEbK
	eLmuIegQ=
X-Gm-Gg: AZFdTZeQBz3Wz8w0Fclo055TWmGWYmXQssvvgl1cCayxL2j/QbE/Gm6aadpVXFApFaj
	+JyoPUlXTBqo55P5YyTx/ojO5cFT7FUlfD1awROQhdRjFXKKiMw761pxzKyRSbyanGCqPbaF5jp
	R9tjubKwKHN4pHkDB56dEXcZoQpNGo9Po1/EjZyS943e7oNBg/9XF1lXc9lh8PM7BFxwtneTGIy
	c0IEPDFmv+6cRdjOKTtEUiBETVDbnP3Hw7Vpm5kDr1vecWKR3tqOf++amg9vRBzFvQSYU1x66AV
	JkFdu5WleW6IXizIaWgB1vL5LmKIhILbIuVl149qCK4l2FLO2KfkrCScEITcWzHcd93q4SAzLyW
	AVeM4dRFC68gxQNjRqfVHeEcOUqT6geG+6lAkOa/zCA6d3+dnr0eu+M+M1nY48ISj91OiC4/uFS
	IfS38lvcuAZO26aTQzisvDDkeXplLvySVqKCpJKVTNVawzX9enHKho00Og2+l9IHA6YDhrn8wkD
	FCiAWLsIiqjwl04LOhVlPmnjKvtDtxIUHgLPwWMh2UZXSOQWVKhLA3nK4qpjqhzByOsGP8TZtCp
	DKl2hOO27W1EFW6zssVO16KEp6zZDeCN5SsIS2wBn4JicEwPekAunhsodF8OOC5fVs+Px3RFaON
	92xbWQhY+CKS9X2U=
X-Received: by 2002:a5d:5f49:0:b0:4af:e519:ccce with SMTP id ffacd0b85a97d-4e4e3405ce1mr7380864f8f.6.1797165676430;
        Sun, 13 Dec 2026 04:41:16 -0800 (PST)
Received: from jupiter.vstd.int ([192.116.95.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d73add5sm3591354f8f.57.2026.12.13.04.41.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:41:15 -0800 (PST)
From: Dan Aloni <dan.aloni@vastdata.com>
To: trond.myklebust@hammerspace.com,
	anna.schumaker@hammerspace.com
Cc: linux-nfs@vger.kernel.org
Subject: [PATCH] NFS: prevent matching against uninitialised dentry->d_time
Date: Sun, 13 Dec 2026 14:41:14 +0200
Message-ID: <20261213124114.1468192-1-dan.aloni@vastdata.com>
X-Mailer: git-send-email 2.52.0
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

We saw an issue where an NFSv3 open or stat kept returning a stale answer for a
name whose parent directory changed: the file that used to have that name, or
ENOENT for a name that now exists.  The answer sticks until the directory
changes again.  Most uninitialized values fail the comparison, so the next open
or stat looks the name up and returns the current file.

NFSv3 lookup of a name whose parent directory changed on the server:

  nfs_lookup()
    dir_verifier = nfs_save_change_attribute()     cookie = N
    NFS_PROTO(dir)->lookup()
      __nfs3_proc_lookup()
        nfs_refresh_inode()
          nfs_update_inode()
            nfs_force_lookup_revalidate()          cookie = N+2
    nfs_set_verifier(dentry, dir_verifier)
      nfs_set_verifier_locked()
        nfs_verify_change_attribute()              N != N+2
        return                                     d_time was uninitialised
    d_splice_alias()                               dentry hashed

The next lookup of that name reads the uninitialised word.  On a positive
dentry, bit 0 set makes nfs_verifier_is_delegated() succeed, so the client
skips the directory-change check, stores the current cookie, and keeps the
raced name-to-inode binding until the directory changes again.  A full-word
match in nfs_check_verifier() does the same.  Any other value fails the
comparison, drops the dentry, and costs another lookup.  That is the common
case.  A negative dentry does not call nfs_verifier_is_delegated().  It is kept
only when the whole leftover value matches the cookie, so it almost always
takes the extra lookup.

This change initialise d_time to 0 from ->d_init, which __d_alloc() runs before
the dentry is published.  Too many paths allocate a dentry for a store at each
of them to be reliable: lookup, the mount root, readdir priming, open, and
sillyrename.  So it fits to initialize than to change all these sites. The VFS
also links a child into its parent before ->lookup runs.

cec08f452a68 ("NFS: Fix dentry verifier races") introduced that return.  Before
it, a cookie mismatch took a goto that still assigned d_time, so the next
lookup compared the old cookie and dropped the dentry.  The commit correctly
stopped that assignment from clobbering a newer verifier stored by a parallel
revalidation.  The same return also skips the first store, which is what leaves
d_time uninitialised.

Assisted-by: Grok 4.7 xhigh
Fixes: cec08f452a68 ("NFS: Fix dentry verifier races")
---
 fs/nfs/dir.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index 49437037f948d..b1177ed711564 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -1978,10 +1978,17 @@ static void nfs_d_release(struct dentry *dentry)
 	}
 }
 
+static int nfs_dentry_init(struct dentry *dentry)
+{
+	dentry->d_time = 0;
+	return 0;
+}
+
 const struct dentry_operations nfs_dentry_operations = {
 	.d_revalidate	= nfs_lookup_revalidate,
 	.d_weak_revalidate	= nfs_weak_revalidate,
 	.d_delete	= nfs_dentry_delete,
+	.d_init		= nfs_dentry_init,
 	.d_iput		= nfs_dentry_iput,
 	.d_automount	= nfs_d_automount,
 	.d_release	= nfs_d_release,
@@ -2070,6 +2077,7 @@ const struct dentry_operations nfs4_dentry_operations = {
 	.d_revalidate	= nfs4_lookup_revalidate,
 	.d_weak_revalidate	= nfs_weak_revalidate,
 	.d_delete	= nfs_dentry_delete,
+	.d_init		= nfs_dentry_init,
 	.d_iput		= nfs_dentry_iput,
 	.d_automount	= nfs_d_automount,
 	.d_release	= nfs_d_release,
-- 
2.52.0

