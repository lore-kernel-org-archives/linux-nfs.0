Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540951;
	b=gj49867G7fwi6OSsuYHfwre/NqGG3rg8zKCBPPTcn9P+t52WeXYc/sc2F1svHf6iCxbl
	 uNWEhbWHRZnq2Hreod7MnMd36WWSnPvt6zOarlOb9E/GAYioTBEk8fq82l4IJ3fEuOAzm
	 s/ravxCQsnWIOCtaJvCHvojBENXFtlMgvTUBUuNb4joM7NYYisXSBem0CvAz0NUuXi1xk
	 4+T1p59fSBL8XPzhEmXEYgnBO7zBaYDCZ5Qeuu5lcRTX72/DVBGVzrPXemqesy3sQH3Ek
	 XOAeVVost+gWZuXzslecZ8g731JXRWfGGWm1PWV6N6ZSGH+ZR80D8umbJeq2v/VBKFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bpZ3vIwxr9Go+hcc//SbpnVpkRov+cjRMnSN5RX0LNI=;
	b=YFqOhYwiOvmtEQ3mWe4o/EyPSmHkx4HRti14uhBxTw0GtXpWwuwfVee2LbdWEKjh3kGe
	 S/7nAxSNP3irVxFvvifLOIBx0K2YL71Elj1ymo3p/bOCea0Cc/Pc0wSnP3LFL+gT8o57n
	 m+YzSfR1xNvFl6CGlBISnUxVeGFjEKxmLRr02CflpL3Fsrr99G43MPIKbLB8kcqYbcEPM
	 j6Bz+pwowz+7PWwROEgyJropR5PaS8Wj2YhL/YCOf1BxEfoXR2lSDN1ngZPs5jl44PlFl
	 etFvmYFpWHXjSGuRXpwzOfSVfBCBZvU5B/RFvsXf4n+CXX7sNltZzzrKCiY2coxUhrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LeoZJPTw;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D47D3606A31F
	for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 10:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D47D3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LeoZJPTw
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c525b413cceso1002136866b.1
        for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 02:42:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798540949; x=1799145749; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bpZ3vIwxr9Go+hcc//SbpnVpkRov+cjRMnSN5RX0LNI=;
        b=LeoZJPTwRqsEl+nzmhWvXmZ8pXu/XqiLobstCUS7CGtzlT8HibvBkvTEbt95bzzJ4Z
         SOZzqwCEn7T6nKkpDE6VTSW+fGgIwvtwHPnNlhqJEXilm6eOsDIXG1tQ8J/iIOzQrmOk
         709QhkHzEU3sIWG+sxv1FmAlb4JVWgpluK8gXXf+oKhEBUO/awnpgYWT5CMSUo6gY083
         Ij0NY7t1sMyhCmwBrA30+GAIwuln9mzZECsmVLsW7y/y8kE7uBsLAUiz3kcsETDkufvf
         P27rZERlFlAhTGTIZx1oZkok8DpRgIsrTXRz1UiBDFDLxZyGzVgfLgF8iprJP76Cut3P
         kyhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798540949; x=1799145749;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bpZ3vIwxr9Go+hcc//SbpnVpkRov+cjRMnSN5RX0LNI=;
        b=DO8Cb5W3jbnCRiVsHATH7KWcT7MWLlvaSka9vYK6/K9MassktfSX4Y0PhvVEUlT3Jr
         z1zwauV71KSkEgycRUeCev7SBK4SfaFHIm7XgD8V5U+ojUt8VuOMhO1qVG8dTXM9mSyH
         IpG7jB3bpqYzY/k0XdoGQnEkVYux6IGoUvnVs0l9nhXfgj+2BG30Xcg5HbHQFINFs8wd
         gqiofxIYpzSEIlfsJp4+6QTj+Uy+nmHORp7j3EbpZJ3GEL8tSge3RVohNktlhwAE3u+q
         og3BYdJIDIwg6aHmmyTsfTaPRIUiptuW7Y3j2bkhfSB7EDAXwhF1k6/EZapWdz9GnHj9
         qVhg==
X-Gm-Message-State: AB4q+uGns3Op5gbkF420NkMU7WC+g52Akoi6UjTPU5ynNG19Ot8x0qBh
	fIojI+JulLj0awnHTeB6qAVm/1XE9/cVgR7YPs1Hn9lC68z1NpFMkkHo
X-Gm-Gg: AZFdTZcPpWwDiiv+DEcg0nOdi/msj4kna57OB2b+bH5ydvUP1TIs1OcN7vQSiwVwDm8
	fNb3Zj5PJZPnMi5aABHezrBNFafaP2+3YPWeWn1Znb1ZR3a5XWyhpos/kc4VrofKyq5Kcr/0go/
	6PV8sNsKCLoaB+NQkABGkM3hU3yNR6HGg0Ury64PuSW3zteVhM5St21GGdTD1vc+Sok5FSxNBBH
	n132QkpTszeMZeqf1/l6ezE5NlzV8gZaiLHdvwCsJaryItCqvGx7QHEpR1foT3R+D83t+17XKzj
	hWq7D+SmrUximN58V3XgahLl8xVnmbLuXgDD69o8ptRO3TPU6fkmG5QS5CRNOsK4CljQeAfVgiI
	ZVk4oma5Qxv/Q/L1FoOwn4K5Z3f5Xv7/Ca56KB2QPmpTAsuqV2dOL+1Z0h6KFrbbwWbvYXtCCXU
	cxmvcYOwhzt15xrKjRg2GMGgyI+LasQy1i9czJtfOG3v1q9pHrBCL5CIObiRjXJKGK7MBxCuZvw
	qu4OHU0ivg0J0/fhM5gus9M4DVkDoKhje5yEKJUu11ipmb/Nsc4LCbx/uXicSTZQZTbuMvganC8
	7Pe9sKoxBU6ZGGp3yoOcOZz5L9pUAIugbldycFVQMimXrQDdziDGlxaWQflKL//bgNf/KwYkmmb
	HG9H7zYGi3j+C4cyH3pO5T9L/l/lBvw==
X-Received: by 2002:a17:907:9281:b0:c55:677c:aa17 with SMTP id a640c23a62f3a-c59ea80ccddmr1291534666b.32.1798540948889;
        Tue, 29 Dec 2026 02:42:28 -0800 (PST)
Received: from docker-desktop (host-145-14-240-255.wtvk.pl. [145.14.240.255])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm863305266b.25.2026.12.29.02.42.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:42:28 -0800 (PST)
From: Marcin Krystianc <marcin.krystianc@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org,
	Marcin Krystianc <marcin.krystianc@gmail.com>
Subject: [PATCH] NFS: do not fail the caller when a folio cannot be invalidated
Date: Tue, 29 Dec 2026 10:41:36 +0000
Message-ID: <20261229104136.3532610-1-marcin.krystianc@gmail.com>
X-Mailer: git-send-email 2.51.0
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

[BUG]
xfstests generic/095 fails intermittently over NFS. A buffered read()
returns EBUSY while the same file is written through mmap and
O_DIRECT:

  fio: io_u error on file .../file1: Device or resource busy:
  read offset=268288, buflen=1024

[CAUSE]
nfs_clear_invalid_mapping() clears NFS_INO_INVALID_DATA, syncs the
mapping and calls invalidate_inode_pages2(). That returns -EBUSY for
a folio whose request is written but not yet committed. Since commit
cce0be6eb497 ("NFS: Fix a deadlock involving nfs_release_folio()"),
nfs_release_folio() starts the commit but does not wait for it.

Such a folio appears when, after the sync, it is dirtied through mmap
and written back without a commit.

The error reaches userspace, and NFS_INO_INVALID_DATA stays clear
although the folio was not dropped.

[FIX]
I have considered the following ideas to solve the problem:

- Wait for the commit in nfs_release_folio()
  The folio could then be released. But that is the wait that the
  commit named above removed to fix a deadlock.

- Sync and invalidate again in nfs_invalidate_mapping(), a bounded
  number of times
  This does not solve the problem. It only makes the error less
  likely: the last try can still fail, and the caller then gets
  -EBUSY.

- Set NFS_INO_INVALID_DATA again and do not fail the caller
  This is the solution used by this patch.

  When nfs_invalidate_mapping() returns -EBUSY,
  nfs_clear_invalid_mapping() sets NFS_INO_INVALID_DATA again and
  returns 0. The caller proceeds, and the next call to
  nfs_clear_invalid_mapping() retries the invalidation. That call
  syncs first, which commits the request.

  The flag is still cleared before the folios are dropped. A request
  to invalidate that arrives during the drop is not lost.

  Other errors from nfs_invalidate_mapping() are returned as before,
  and NFS_INO_INVALID_DATA stays clear after them.

Fixes: cce0be6eb497 ("NFS: Fix a deadlock involving nfs_release_folio()")
Signed-off-by: Marcin Krystianc <marcin.krystianc@gmail.com>
---
 fs/nfs/inode.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/nfs/inode.c b/fs/nfs/inode.c
index 5a682f74d..dd0cfe4b7 100644
--- a/fs/nfs/inode.c
+++ b/fs/nfs/inode.c
@@ -1578,6 +1578,16 @@ int nfs_clear_invalid_mapping(struct address_space *mapping)
 	trace_nfs_invalidate_mapping_enter(inode);
 	ret = nfs_invalidate_mapping(inode, mapping);
 	trace_nfs_invalidate_mapping_exit(inode, ret);
+	if (ret == -EBUSY) {
+		/*
+		 * A folio was busy.  That is transient, so do not fail the
+		 * caller; set the flag again so the next caller retries.
+		 */
+		spin_lock(&inode->i_lock);
+		nfs_set_cache_invalid(inode, NFS_INO_INVALID_DATA);
+		spin_unlock(&inode->i_lock);
+		ret = 0;
+	}
 
 	clear_and_wake_up_bit(NFS_INO_INVALIDATING, bitlock);
 out:
