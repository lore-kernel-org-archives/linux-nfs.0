Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991532;
	b=wjw+AavDY141VGrtS+NWZnJbRl133g6KJ5smWwYgqJGs/I0HhC+8wfXEOMm/6PDigldw
	 x6klGWfwumDm9NnzIsv9Ta++zEPy110qsDxrtPquPA83+utfjkdTQa1ST91/Dc2GRlsxd
	 D6T9C8qy6gy/fNSr2HLYqWak44hPI4d1cGIM+T8XT9iGk3+qUArQhHnddJcX2d9prV4A5
	 ufIWkGWk1HZcV2Rw6yO81HFcLfNSz+Y9HE2Z6AC8D3kkdMJE5sM9ZwWnk0VWqhKL4zu7t
	 GyO0hLAxj2A4Z77ZhuYu+pE6bpOEoVInieAwq70S3MGlNajSn0xkr/QfvdDR3MYKvlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991532;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=M9i6iFyYgA8tuUKYXwyaa6N3BXShPTn9VTnCpYVKImU=;
	b=Am0uq9U/9H6I0CWutxgTiUFSOwZwVFCY1/7UzCkFhIt/3TaW/CVFYQkaACsnWyL//1CX
	 o/ajbHvvU4HrbY88T+XmYWNJzNz0UTO9u9IcWlYaYgcXpKc8evlul2/9xBmwg5BvUoBkw
	 9+swu7GNJHjErskKOt0icfFE1ay0rkW2cWe7HhbwCK/sMnd8ciJ0oVfgRM6YjOttXnk5o
	 6RuIM1/poPUOn+qWt5/qYnJJ4UDTD/ZiNa4BM5jC2zij4Nk2ikEGXHQOYGAEQSI33p11S
	 fSbccNig9fk/3hJxjtZ/s/AYqNzMa077ss167dr780MFF77IHAyjWOVkGpakEJtScIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqGKfExp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B51606A32D
	for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 12:18:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqGKfExp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A409C1F00A04;
	Fri, 11 Dec 2026 12:18:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991532;
	bh=M9i6iFyYgA8tuUKYXwyaa6N3BXShPTn9VTnCpYVKImU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TqGKfExpYA/Km4xKg7N9QESj9q98vuFlumSJHSDGCm2eFPK1aBIjGr9wvXWwQjxY/
	 Emu6mQ2rYDgAiKH6wHHGfv9TCcbjWFO6qDXaIkDmirZh/gOxCQDdkQPyjwr0rkElbt
	 5beYHlbN3bRKB8v7ccDJzo1jVi9/92839a53ie7wPpsTUBjHWnnQv7wVlCj97HfUE+
	 G2zz0bx1XUDTObHHq2wvU+e31Kz+Sh93/TYjNeY5djDv3EWAlhu8qrbyEh+uuGiUJ2
	 S9HUZj3Mhuflep/MQYHcgJeKSxYTQpMJGrubzXrj5LUE91rgVFLyJEKYh9xEAysCaP
	 scSXMtYSF8+PQ==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 11 Dec 2026 07:18:38 -0500
Subject: [PATCH v4 1/5] NFSD: order the dl_written test after clearing
 FMODE_NOCMTIME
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
Message-Id: <20261211-localio-deleg-v4-1-6aeec7255516@kernel.org>
References: <20261211-localio-deleg-v4-0-6aeec7255516@kernel.org>
In-Reply-To: <20261211-localio-deleg-v4-0-6aeec7255516@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Trond Myklebust <trondmy@kernel.org>, 
 Anna Schumaker <anna@kernel.org>, Mike Snitzer <snitzer@kernel.org>
Cc: linux-nfs@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2518; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=FzzjlwSDbaa6WxpZjC1f3EQ8bwkIO9PWwUocORm3ZEU=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrG+opL8fMnRjJ9u7/3dCQ3s2ggMb/6GjubIOjd
 sDf3f4bl3mJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxvqKQAKCRAADmhBGVaC
 FSAID/9A7rf5SyyXPAC+3pZmvb5s85trMqy7Yk5t3PqfXoffYaXMgGHgT/G3iNlimIXraSsabmr
 cX9OZ0W2TMejlGoR+SDJ7zlCMkoqnU6iq0N1vFJ806f7CxC+uHyGvBtXQFt7r0fTHG2tOSIIgzg
 l6jvA877eQZAcq6/gijQ1uegAJTjvJ80K5Km5zhJD2gLefNZwtY5Xmu8Nwiujaxy3lH1qoOhmHM
 TfYfSFf551HGGHH6Ozo+A5zWLK6COMD6JBGLgG/WAtQl5GK8bm3g0PhQ+jF9WJV/6HdT3cWGcOa
 k0uyKhd0qb/xFjjhEG/iBd9eOJ6zLKOPpmgZbW/IsTTjL2/neVkNm3ysqQe0otkeOXAMoWIReSL
 DJmO12VidP24AtjsoYNFlM91v/MB3/zaAd6usPrOQiFEKmHxeBJ2HB7xLEurAAzkvoMPx1gsggQ
 HOWAXxjOX6Qyyx/mmrZSl+5Cnq0moWQd7SdQ0U//JqPIPC24wkvCAtbUBdXdjSOi+LRIl92h81K
 KfZ2/bkXK7mXFzTcnrj/8N/z8hO+C2llc0k8HltWG0inZiHbOehtUnJXYHC4GYdFsJTskdKWmy0
 97aUcjkiumCUY2Y25AcRBMOgxOABPjI8VRUQg9dNsGVVVfxnnOoKbxQslceY56AtWCfGUpvm3yI
 Aoi4qSyGukAoOng==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

nfsd4_finalize_deleg_timestamps() clears FMODE_NOCMTIME and then tests
dl_written to decide whether to stamp the times. A WRITE under the
delegation marks it written and then lets the VFS test FMODE_NOCMTIME.
Each side stores and then loads the other side's variable, and the
f_lock and fi_lock critical sections around the stores only order them
as releases. A store followed by a load can be reordered, so the WRITE
can find FMODE_NOCMTIME still set and skip the times while finalize
finds dl_written still false and skips them too, leaving them stale.

Put a full barrier between the store and the load on both sides, and
use READ_ONCE() and WRITE_ONCE() for dl_written, which is accessed
under different locks, or none.

Fixes: e5e9b24ab8fa ("nfsd: freeze c/mtime updates with outstanding WRITE_ATTRS delegation")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfsd/nfs4proc.c  | 11 +++++++++--
 fs/nfsd/nfs4state.c |  9 ++++++++-
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
index 3372b3472ded..efc26fa49427 100644
--- a/fs/nfsd/nfs4proc.c
+++ b/fs/nfsd/nfs4proc.c
@@ -1563,8 +1563,15 @@ static void nfsd4_file_mark_deleg_written(struct nfs4_file *fi)
 		struct nfs4_delegation *dp = list_first_entry(&fi->fi_delegations,
 							      struct nfs4_delegation, dl_perfile);
 
-		if (dp->dl_type == OPEN_DELEGATE_WRITE_ATTRS_DELEG)
-			dp->dl_written = true;
+		if (dp->dl_type == OPEN_DELEGATE_WRITE_ATTRS_DELEG) {
+			WRITE_ONCE(dp->dl_written, true);
+			/*
+			 * Order the mark before the write tests
+			 * FMODE_NOCMTIME. Pairs with the smp_mb() in
+			 * nfsd4_finalize_deleg_timestamps().
+			 */
+			smp_mb();
+		}
 	}
 	spin_unlock(&fi->fi_lock);
 }
diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 45c105a1fd2b..ad9eba6b97bd 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -1488,8 +1488,15 @@ static void nfsd4_finalize_deleg_timestamps(struct nfs4_delegation *dp, struct f
 	f->f_mode &= ~FMODE_NOCMTIME;
 	spin_unlock(&f->f_lock);
 
+	/*
+	 * A write in progress either finds FMODE_NOCMTIME clear and sets
+	 * the times itself, or marked the delegation written before it
+	 * looked. Pairs with the smp_mb() in nfsd4_file_mark_deleg_written().
+	 */
+	smp_mb();
+
 	/* was it never written? */
-	if (!dp->dl_written)
+	if (!READ_ONCE(dp->dl_written))
 		return;
 
 	/* did it get a setattr for the timestamps at some point? */

-- 
2.56.1

