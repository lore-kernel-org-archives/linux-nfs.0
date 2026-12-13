Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165877;
	b=RPu6eo2ppwsHHD2WCNAktKOlr9G6hoRFzletngBelMh5dJm0pzYAwOV5+824LEP3mu69
	 8xwZJosrozdC6ODl+Dg7KNsZmzvDjVYgSw0FsehwGhETREdA2mFElAwEVppXdC5dlcqMP
	 fPozwWogCTjV5JEk/wRM4FBrD3Ifgqp1uGJwsLfZ5BbeDtGoZu65L36zycAsMyaQh7bU7
	 POBtPeUW8Iroz7i83h7uyofKhpKPCA5SK1eY+Kv+8KV8L53z6hjDNFhvWbcSwD6RZPO1A
	 rZKjjn5M4B+GdujkpiD28G7Rd2sezLPSgQpLArsxZ/GotEnUlQPH2ux1uPQOmeMobBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=uSo0oVUISguy2iYKsLoGRh2LiJbv7VU/N/2wmSKgTRc=;
	b=B/ilv/bw/KVsd0uVFE0k8+a8Ha243ArRdFyIyAd8GhEo29KCfhDBY2j9Nyw+MNttmbxq
	 nJAjgadE2mwx9bsq+BQ7RP1dcT0Xu0j63zmyVo5Xw/bZ6065lE+3HPG4L5kWteYYbAy/S
	 phPWM6ODEsI6Vvv1V81qagKCVTqFdpcfGxXK6MJLfhMj9vDoDGVgxTEIWN7S/+f9lXLwn
	 foTPAfziTRxKjvnaWkXEOkiqHh+oxOxoMkIPe+/fuamqvbqPL0iA2sn3pANBoritV8rdJ
	 Ft1NUO4/p84SygFqoFIZpjZ23ue10tK1dBONKqQrFJuUGUkaA8Gtiw8p8Cu6lmTjnvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vastdata.com;
	spf=pass smtp.mailfrom=vastdata.com;
	dkim=pass header.d=vastdata.com header.i=@vastdata.com header.a=rsa-sha256 header.s=google header.b="Cf/F8+dD";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A69606A31D
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 12:44:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A69606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vastdata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vastdata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vastdata.com header.i=@vastdata.com header.a=rsa-sha256 header.s=google header.b=Cf/F8+dD
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a358881793so1421319f8f.0
        for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 04:44:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=vastdata.com; s=google; t=1797165875; x=1797770675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uSo0oVUISguy2iYKsLoGRh2LiJbv7VU/N/2wmSKgTRc=;
        b=Cf/F8+dDGXGdTzqgClyjbqtKWYXCo1r++qzuDskmnIHbCyY7uIBdY9Mail42luwb5D
         UvFe+LfjjOEJZ8Z6s9UtIl2b0LYuezHkHLPvsLLojv4G8+4nOf6iL6XTe6TVoWE5pZi6
         E0+RXFPmNwttQscVAaAgwX2t/GPeWd7Rd7YgKq/xeey+JYQbBBAImagBSGr4O+2uyHf9
         aShnD9SF8gUzcep/tOARssULLYX4YA3hHgeWO0gTUlABC2DQhZnecvQMybK3vUTq5MnS
         JeWZMhyxmeO0ePBDX63R0q4+L5PxXo9GoBlRcJLxie5NQHEurDgnpbfJAxbWgmgDzJz8
         0haw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165875; x=1797770675;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uSo0oVUISguy2iYKsLoGRh2LiJbv7VU/N/2wmSKgTRc=;
        b=nMzmer2zXtfWHbil+vJ22BiODmlUz//EuR+W8VGHula+G72lb3X1U9LhQUvqep+2cv
         jkY4ms/Dog01SNx41Vx9Y+6+oXOgkyQunOdc5CROUxEGF4u+LOl4r6Ex9G6tWOhXBbRK
         EGNbvr1HakigX2XNYS4STUFf+DL40Qj3V7Wg7i7OdMDOxba0QTCQ/FTlZML4hshgBxQ6
         s6GM7w6D5n4ylVg2Z3z+/4lX+YNPL7fypw6JEvCc/xgj02zMAYQB3IE5lSrizIlTOydM
         SVBP7jiicwwkXjTZGChAaKqj2sXvkQCp2dFnBZ6IfrhC58wJgLyADzrQyq/tIoMpha/+
         D6ew==
X-Gm-Message-State: APuU4Z+4j/Qxa+q3H+zz4E1PF77SxnqKvZxAXXlDTscwvq2PGW5e/iS1
	+F5+gkLZf8hZhSzavj9ejREPCauqeYkYxsTwA0hWQuPVVSY7qBI7XAHT5MIDtpV34+MFp0pHH7o
	mrKJ0rxg=
X-Gm-Gg: AZFdTZdJJlWuomeEZugEE2fgiyAS5NAzcpYO1NAcH7FQeQBkVB5K66axoWkcF4ev4F+
	9nzE/JRiE7VqBTzgjZUyyq/+r9wMs+gl5YPiLh8o1DDgJN6Zy9xWHi33ITdtPd0BOv1yxQJmgQj
	9pBs7QiWp7jNDTcGN+dfOwxGdh9KSIpJrvAb8zkbOAgfBAt3T42x0VrpEx95FOrGdt6xivcPBIv
	EVe7Sr9v10rnoX45MxtlowQ0xv9UAJ79p1O0uaQkvn0z3lBCrdW8AdN4bjWKZMASYr0PLpqffpK
	8DEiHo6Xi3vMtcHwHawuaAw00FjWVcEIEVN0p9rO/ysPaN3FyxszyD/An5PzzcsPssQ+vLGu9Oo
	beSEgbI84zKQRWTQdEIJPuI8xdaqWRywGQt6EYRMKWQvqCtwyj9x+uqA4io/04hFMqG+9w3imEu
	b0flAZU/SqUWkNB4qcr//rnPg4UlNvJlcbFgjlRieKnzJRdAy4Zx7ECpmSDjmlskOaHBTI7pON+
	p61+StlXFulbeTzZRgdBNri6Qtd01wpxDdqogEtdMInWwtaKS2ZsDq3K29bjR8HZrHdAhPpw9n4
	jQo3wFEmKBZTFNJHdAIfZcSamVnoBv/ST9X3fkbZGnhGDZlBJgYrpFmPClCnkaRx17BkdZnNaLX
	YCFEl9M1KyBZK6XzQmlULBCheTQqzZJqAQICb
X-Received: by 2002:a05:600c:870c:b0:4bb:e25c:ea10 with SMTP id 5b1f17b1804b1-4bc350790a1mr71324675e9.32.1797165875359;
        Sun, 13 Dec 2026 04:44:35 -0800 (PST)
Received: from jupiter.vstd.int ([192.116.95.190])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm202688185e9.15.2026.12.13.04.44.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:44:34 -0800 (PST)
From: Dan Aloni <dan.aloni@vastdata.com>
To: trond.myklebust@hammerspace.com,
	anna.schumaker@hammerspace.com
Cc: linux-nfs@vger.kernel.org,
	Itzcak Pechtalt <itzcak.pechtalt@vastdata.com>
Subject: [PATCH RESEND] NFS: prevent matching against uninitialised dentry->d_time
Date: Sun, 13 Dec 2026 14:44:33 +0200
Message-ID: <20261213124433.1477416-1-dan.aloni@vastdata.com>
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
Signed-off-by: Dan Aloni <dan.aloni@vastdata.com>
Co-authored-by: Itzcak Pechtalt <itzcak.pechtalt@vastdata.com>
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

