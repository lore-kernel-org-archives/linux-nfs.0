Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533318;
	b=CgO880NNBXwK+Y7has7+kA7PQDelJCmrMQQdsOMJLh1GktT5JQl5l+dAc6eZGlssTFds
	 oMcWYqfWWI2LwYiMsgWezObx/KTtEq2k7qNsZHurHSFs4v3C0+J69ZUjf/VjJICzNTGNo
	 uIYOEhog07jfdEgTEyjZ1zmWxsgdnDYsoQe2fHuM47mTFezDe8CDUFMQJGc2JegYryl6x
	 jVEDPjaXjGX3aWJsnL98kjshu70R5/kX49RTj5o69dh1O/jpjehWLBUwCHcU+kz2snBFI
	 nFpYHmG/N2N9bd84ng/nrDkaR+UcKlV4TMI0DGsuB29n6RircosHJHFn9mwpv7wmGRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533318;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PMJ40uamGMqF35bNtDgrcABG8G5tqn6+pIgcTVhOo54=;
	b=0nOJbre85PJGaVRpAnuqCSl+98UGacoEI/vlYxk3qQnT3KKGiOU6o8IIRjsHAZbUwBwY
	 Nf/ylPbJx4L6yKvI2JEmnLNfx3GGeY4qYpjBqcA50O4J4YDvX2lJYoLgVv7OwPiCNUu/O
	 SsIMf89lDOb8kbw6AnAQsuT9ncnxDUMe0F5k4bdi4JQtJ7hgbfpRLA8+iT1gvC30Mno+z
	 To1lWc9XXT8PvRPnnYnHa2I+A5/doQZwm1hHb+YPTUAF4hBdzONkmtLmcrS70LG08MHik
	 WzZPsgzIJY7PMmW5spxwV9ehNpz99wnEcizf3jRaD6sAgMeuHO+8r9yz2uU3GPGGlHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dw9BA2QJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C9BA606A33D;
	Thu, 17 Dec 2026 18:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dw9BA2QJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E30C1F00AF8;
	Thu, 17 Dec 2026 18:48:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533318;
	bh=PMJ40uamGMqF35bNtDgrcABG8G5tqn6+pIgcTVhOo54=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dw9BA2QJjoMQ3vUmiglMZVKq/Jn5n6O7RNKMowdxdYYHVTr8QwxYTiN8788axXJWz
	 hjWJz/Ls0Jy8E3dRH0veuvy+nSYYvTk91xPsSBY0TAK2mmZH3XYfU+osMjjCdKxf/E
	 r02HCRyje37aES9a0FIJq+rm6RcXdOs96eE3I3FktWtzJS7FPp88a6ARNExnHupOCf
	 bJp1y3mG0+iV3/Xw8ZKcLwoXRKcQmylEuBsuT8hm+eATaC0+gHpgbf2BqMIbwpH3hu
	 uqIRIOzXZ4cBYbvKthy/hiBqk2v+Ah2SNY71dHYU5fnfDKXJ6OE9FaHWTE9booJVm6
	 AnNN80tLNju/w==
From: Jeff Layton <jlayton@kernel.org>
Date: Thu, 17 Dec 2026 13:48:20 -0500
Subject: [PATCH v3 4/8] nfsd: do I/O under a delegation stateid through the
 delegation's file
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
Message-Id: <20261217-delegts-wt-v3-4-8381903a3380@kernel.org>
References: <20261217-delegts-wt-v3-0-8381903a3380@kernel.org>
In-Reply-To: <20261217-delegts-wt-v3-0-8381903a3380@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4163; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=k2DkQ3n4c8Aoi3oMjISoL+P0JhbuDex01wo8cSWz5PU=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJC5/tjOJ2RjJwAcH6lUdqokEb1NZvy52Y0Auy
 Zd7uyhRgriJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayQufwAKCRAADmhBGVaC
 FW+2EACtJQrJyBsvQxFvgdID0MMV+BwPGMZ5Tm2G6RumaAdhp5lyKebuBrNujh9GobHne0UFgJa
 pu1ComV03Vc7B9qkrIQUqXwBxazfsKa8w3caNAUIOsGQucOnPB3FoRr5iIUA/O5WMWeozQHT4W6
 dXGWGWdk1hadQ/ULX6rMlZ7LjLr3kY1ldeWaFA9WHPQb4yqc69xv1rk4DdobpUWUKFjvomPV7IO
 6iU5M0adAQY53I9vfnyRkRvQ+hiHmf2v7vAN8Gtv9rfP+6ubsgaP3IZc2M0PxEJy3q3GlKO4vKR
 RxWR5EsrBcGaA5pPuwlDU0qnmRfNHMUYd6xAUlp+xCoY9AaTzYVsLGN0y6RzCdpjaLlNplGkSRw
 u3AsFMR95dc7YhyxP3TWRe0phRMNO9Go724xmMRvWTe1k5Jz4mgK8Wbiskws0jMFzYrAxJgra4u
 rzVxekGn1NVl9VvIugwL8ucN+SzAh5e2v+aTf2PZUT/na15Xp95xzJkbc5rhPxnsD0BDgXbDSZq
 fJJpuY4QSbIhjEC0x/lZwMvDldqvGHxS68BnMaYsHk9w874d/TgSIKI+ANvIpJZlUOcoJxV70DV
 jYSOVtZgpGgnAX52YXPfy5iNCNct+wF8Gxn3Y4WhDqkeW8sfJtH3eSQWTRFkHNEub86PKuKGX2G
 hejtYSLb23JSdTQ==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

For an OPEN_DELEGATE_WRITE_ATTRS_DELEG delegation, NFSD sets
FMODE_NOCMTIME on the delegation's file, fi_deleg_file, so that the
holder's WRITEs don't stamp mtime and ctime. But nfs4_find_file() looks
for the file of a delegation stateid in fi_fds, the files of the open
stateids, and never in fi_deleg_file.

A client that asks for OPEN_XOR_DELEGATION, as the Linux client does,
has no open stateid: NFSD releases it, and fi_fds can be empty while
the delegation still holds its file. I/O under the delegation stateid
then finds no file, and nfs4_check_file() opens a new one for each READ
and WRITE. That file doesn't have FMODE_NOCMTIME, so the holder's WRITEs
stamp mtime and ctime. A local process sees the server's stamp of a
flushed WRITE, and when the delegation is returned, the holder's
slightly earlier mtime moves mtime back.

Look for a delegation stateid's file in fi_deleg_file first, if it was
opened for the access the I/O needs, then in fi_rdeleg_file for a READ,
and only then in fi_fds. This also saves opening and closing a file for
each READ and WRITE under such a delegation. A directory delegation's
file is skipped: I/O under its stateid still goes to
nfsd_file_acquire(), which refuses a directory.

nfs4_find_file() tests the stateid's status without fi_lock. If the
delegation is returned or revoked before find_deleg_file() takes
fi_lock, fi_deleg_file can already belong to a delegation granted since
to another client, and I/O through it would not break that client's
lease. So check under fi_lock that the delegation is still hashed, and
otherwise leave the I/O to nfsd_file_acquire().

Fixes: e5e9b24ab8fa ("nfsd: freeze c/mtime updates with outstanding WRITE_ATTRS delegation")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfsd/nfs4state.c | 48 ++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 7fee5302f1d1..0dc75afa15ae 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -8700,6 +8700,52 @@ nfsd4_lookup_stateid(struct nfsd4_compound_state *cstate,
 	return nfs_ok;
 }
 
+/*
+ * I/O under a delegation stateid goes through the delegation's own file:
+ * that is where FMODE_NOCMTIME is set for a timestamp delegation. With
+ * OPEN_XOR_DELEGATION there's no open stateid, and fi_fds can be empty
+ * while the delegation holds its file.
+ */
+static struct nfsd_file *
+find_deleg_file(struct nfs4_delegation *dp, int flags)
+{
+	fmode_t mode = (flags & RD_STATE) ? FMODE_READ : FMODE_WRITE;
+	struct nfs4_file *f = dp->dl_stid.sc_file;
+	struct nfsd_file *nf, *ret = NULL;
+
+	spin_lock(&f->fi_lock);
+	/*
+	 * nfs4_find_file() checked sc_status without fi_lock. Once @dp is
+	 * unhashed, fi_deleg_file can belong to a delegation granted since
+	 * to another client: leave the I/O to nfsd_file_acquire(), which
+	 * breaks that client's lease.
+	 */
+	if (!delegation_hashed(dp)) {
+		spin_unlock(&f->fi_lock);
+		return NULL;
+	}
+	nf = rcu_dereference_protected(f->fi_deleg_file,
+				       lockdep_is_held(&f->fi_lock));
+	/*
+	 * A directory delegation's file is the directory's: leave I/O under
+	 * its stateid to nfsd_file_acquire(), which refuses a directory.
+	 */
+	if (nf && !S_ISREG(file_inode(nf->nf_file)->i_mode)) {
+		spin_unlock(&f->fi_lock);
+		return NULL;
+	}
+	/* FMODE_NOCMTIME can change under f_lock, never the access bits */
+	if (nf && (READ_ONCE(nf->nf_file->f_mode) & mode))
+		ret = nfsd_file_get(nf);
+	if (!ret && (flags & RD_STATE))
+		ret = nfsd_file_get(f->fi_rdeleg_file);
+	if (!ret)
+		ret = (flags & RD_STATE) ? find_readable_file_locked(f) :
+					   find_writeable_file_locked(f);
+	spin_unlock(&f->fi_lock);
+	return ret;
+}
+
 static struct nfsd_file *
 nfs4_find_file(struct nfs4_stid *s, int flags)
 {
@@ -8710,6 +8756,8 @@ nfs4_find_file(struct nfs4_stid *s, int flags)
 
 	switch (s->sc_type) {
 	case SC_TYPE_DELEG:
+		ret = find_deleg_file(delegstateid(s), flags);
+		break;
 	case SC_TYPE_OPEN:
 	case SC_TYPE_LOCK:
 		if (flags & RD_STATE)

-- 
2.56.1

