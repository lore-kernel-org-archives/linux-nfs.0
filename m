Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453167;
	b=pINe9yKpa2Gdimb9jJUeg2mmsqhrhueqE86k2jDr2Lx2Kt2T1O3TMJ7iAOv/8/jru0TZ
	 qSot/UuZ952UUidJ2wTT4pZp2QvpXowlRcD9FEqVEAY5rzVHQ83/7hLPp5vWt1mNWJMJr
	 UfE+1k65TKWgsxz9SLbBDTkqWtETsHniWf0w1e+w5cT63RPls/rfHcX19PqESz+oxy5lp
	 BRktO+zHjIhc3YQacx92RVwqxvVS/x98vXYLaKChgiVymyxdxkI7oxDxDZy5woeCqzfpy
	 xJm8StbT/2n+6BJHSFFHdHpAERLsVUj0dVspK/k/wRRBZ3sUG06RWh3h7tl2kL8iWrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453167;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1l3DXSp+CDuoEVGZPdm4udZ1dgEF8zuFGIcQ3d4V4NA=;
	b=V5Rd44iy06yaQtlYG+UlnbmVhWw1DxmMTW0qoLm//ihEJqm5OkiIr3V3JObqpZalK7qo
	 CPjCDIVn9lidbGRZkXm8F0hcviq4QKmBAI2cFAmLlUAfgQyp/0NnnPQnaI3ESFANsqran
	 8JG5fn8895klDP0qEH7Fme4fNBXSsJWEZVJAQtuLjICYDVt4UXw7DYDbQLZIPtxvrqjt4
	 Tg0pUoBgfZ+k2oQOX9L88WgrawJxDvpkAbAnBU3+FGC2sPcDdk93KQ6LJoqP7OzlrbNgU
	 wy7bOCiJbMuRxE/MCwOG8sXQZlew/tyVIIqESIKOdojX7chDGHiuMy5MRrVMzbp4+Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L3BatDHi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC8B606A31D;
	Wed, 16 Dec 2026 20:32:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L3BatDHi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A9FC1F0157E;
	Wed, 16 Dec 2026 20:32:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453167;
	bh=1l3DXSp+CDuoEVGZPdm4udZ1dgEF8zuFGIcQ3d4V4NA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=L3BatDHi4yp7KmspfD57tGP5GmQbQXudUxLNhXrLGqgqI41SPL4kkBoeCmXvEYEtq
	 GEhgt2J0FmtZVD787mJ6bHJNz2k4I5U4wynvhCoW34DUZSK7A3n910pFbKQSBxck5+
	 +0HMklMBhUiHoW0gP4tOQf+mplO/FjyJWDeeMxMgxvpYMGk5rGGi0/wkzREYSP0QO/
	 Ixxj1AMp/9Ia8l9Xe5ZTysx4wVbjFq6tMH4hArq17k+z5kyKpFnGgpP29eu9SItWVk
	 DzPhzA6XAQ4NCpHrbC7ucc4WvPh6HLSISuiVMWDiXKJB32UakK0itdQsyC9ecVTPeu
	 68KB39elYS2DA==
From: Jeff Layton <jlayton@kernel.org>
Date: Wed, 16 Dec 2026 15:32:18 -0500
Subject: [PATCH 3/7] nfsd: do I/O under a delegation stateid through the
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
Message-Id: <20261216-delegts-wt-v1-3-8651807cda2b@kernel.org>
References: <20261216-delegts-wt-v1-0-8651807cda2b@kernel.org>
In-Reply-To: <20261216-delegts-wt-v1-0-8651807cda2b@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2869; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=+CQYCEKRT2BOyzsotVxqFdGptaDPvzLpqK7OITt8tNQ=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrIvVoXbEeqcwC5vK5qA89VMHEfR1L3r612tHjI
 KHExWtHsgqJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayL1aAAKCRAADmhBGVaC
 Fff9EACVeUj2B6DruqI7hYrbcDTZUzR5ral03HBqr3+RKVk9eXEoLKb8uFbVTtH5Sb9iOkD728T
 mayUM5IoRajNRucCM69Z2Ne5qnAfud6Ae8PdV1sTO8XDx1YNqH6sVqAujkosb88B/nwV9kJeXhu
 8sIOTk67vZcdQfMaa2drxrU2/BjtGxjYgktAaRjnUiggJyZkwvqTgjngrRE3jph+ZITADm8NmBn
 assOQQEKhW7tjXwwtKucIHC2Vn/hvvF/0DNxqGah8nhd9daTGT77xXUQgH2plpnCaezx8hXAKJd
 9ExE6tMzEIMNa9rh7LY/3As4SHy2495BXSwGne6V6q2/KvvoyoHCw7qur0heiQnt5GRILMV1/06
 xU9kBBMRou3L8y3EqiNbZVuRVwsM6OOAR99e0DRIworfHGG6TYD547m5BXLCUZIuW9HgBkySpOK
 1PgTeHk4VKrevIGSTmj8FmDY2Xc5Yd0riTM2UXMPTG1MCKUfx0VNDCMkZAJY36g04Gr6hg+RFXR
 F2BRknwVF5EDlkQtFehxR+4WskQgt/MGHknNjHqGn/wfArg2MzCJxPlxZuLqFyUzvX7RXPw9qoW
 vQyLvKlH8C233gZRUptOUQogBTNbtnz3e4yUf1hS7Ugn0oSCRP35OBDhMAMtofKjtL5vzDIF5MU
 KJya8tOu94mMB6A==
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
each READ and WRITE under such a delegation.

Fixes: e5e9b24ab8fa ("nfsd: freeze c/mtime updates with outstanding WRITE_ATTRS delegation")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfsd/nfs4state.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index fd00f6bb3edc..cff076103215 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -8608,6 +8608,32 @@ nfsd4_lookup_stateid(struct nfsd4_compound_state *cstate,
 	return nfs_ok;
 }
 
+/*
+ * I/O under a delegation stateid goes through the delegation's own file:
+ * that is where FMODE_NOCMTIME is set for a timestamp delegation. With
+ * OPEN_XOR_DELEGATION there's no open stateid, and fi_fds can be empty
+ * while the delegation holds its file.
+ */
+static struct nfsd_file *
+find_deleg_file(struct nfs4_file *f, int flags)
+{
+	fmode_t mode = (flags & RD_STATE) ? FMODE_READ : FMODE_WRITE;
+	struct nfsd_file *nf, *ret = NULL;
+
+	spin_lock(&f->fi_lock);
+	nf = rcu_dereference_protected(f->fi_deleg_file,
+				       lockdep_is_held(&f->fi_lock));
+	if (nf && (nf->nf_file->f_mode & mode))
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
@@ -8618,6 +8644,8 @@ nfs4_find_file(struct nfs4_stid *s, int flags)
 
 	switch (s->sc_type) {
 	case SC_TYPE_DELEG:
+		ret = find_deleg_file(s->sc_file, flags);
+		break;
 	case SC_TYPE_OPEN:
 	case SC_TYPE_LOCK:
 		if (flags & RD_STATE)

-- 
2.56.1

