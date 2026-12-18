Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598714;
	b=0mt6ymDwhAGwD/pWZs20VoGV3sVDzsvR3M7Tnnq43gYxTEKYxZDoeszyGWryPMwDvAi+
	 5WhwEhZP2s4r3gpEFxrshmY4E9Md6gHCGRQhPOZnpFHwCD0iCcIJBgyxgyY1MpUBaMxz4
	 EjmirI0efqnJ5IhykJtubQ0xxkc9mIuGlcW3Wy/RC1zTX+CEkn1h4IgOwjsygOQ2GV4vx
	 uNg+sADzHFNABY40sO/kb9BdsqET9TFQ10zsFFxbygVs+odUt8RjwYH1UxL6DgKEWrIlh
	 WvsTMqEw0xMLPxkxGtZtsAQhRiv2EGYhjoI7cNsKFxskIOtr7Rl5wY7spNpzNRhfILg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598714;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jXjwyTPELtguIiB2gM0oyqTlkYpdCaNWCQIHNGt0Gro=;
	b=3px5n11OCM/04qge+xoOX8wH4LtSN2eS1O1B4jbVFlau3ktziEbHxS0UYTFaaWC+BHrN
	 i9pp5HeKEGKroWwZ3XO5jCjefHDRsRlG4pHOL1sypxUMGBAPcY4DH6qlaVLMVdNc9A//7
	 W5hrXz9riatxh0+1qXH/zT39ew2qlco7byFDNVAmmKy0vLzGGLIFdYHi0GexIxSrGuyxd
	 nOPle0DFYY/HSAlMa+q7SV2QxYu4sRdCdoaPalowkYKy65nyaLz37KcTXB/H8A6hxXmm1
	 Epsknjur6gMMnGnZhAlFIPTiA5HthDdOT9/nW56qrMbKIxrQ2QDMuZDADR6x8tmYVvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8XD+QPw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D26606A6A7;
	Fri, 18 Dec 2026 12:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8XD+QPw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 673DA1F000E7;
	Fri, 18 Dec 2026 12:58:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598714;
	bh=jXjwyTPELtguIiB2gM0oyqTlkYpdCaNWCQIHNGt0Gro=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=B8XD+QPwBRg0G8vYi5qlrA2ngz2px+IEKRc26RRsiOCDIbSBR+U85Q8U4c9XghY6i
	 GizLEyR2YSdOiAa4HiPke9TqNiorqoPzezapMH6gylynJLKhUpnyH2e8Paap84rCqL
	 rGVrwxedCp+x7IM/B/5k1CuZkp5kx/uaR3fjO/vPnEKobwN8uVO5GdxgCKnFuEyU3h
	 dwR+jQBPYdQHaVNpjZXh9FYWv+ulUOVO8E2ir6PCps0OWbSqf3HNT9DZARnQqoyeBd
	 TuRLpAgQ+hCdr1A0d0cnBH6dE29A4hVK26aueqq7MWOjdUaoBXsbfQUp4jSMMsRmeB
	 hxSKfmg6I7KiA==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:58:14 -0500
Subject: [PATCH v4 09/13] nfsd: do I/O under a delegation stateid through
 the delegation's file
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
Message-Id: <20261218-delegts-wt-v4-9-850eb03f1667@kernel.org>
References: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
In-Reply-To: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4163; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=y9ne1VrHfB6KQU4uBZj/NHhpZo6nCu8HklLQG5Xelu0=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJS3vmy6OXo+J4Bs0sCZ3Gt04/YoRGBzXFFKgi
 KcEew0+hlqJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUt7wAKCRAADmhBGVaC
 FdjjEADRIJ0ZeoJmZvYi9gIOWnlWp7tZkc+I0erggf1Zd6oeYFQCweRvPLNfj6Z8Y79VMzJyv5p
 FVviGEW9SpBKWvolNfFWNcAFJPywk3fGyCE5FVzmXgiJ/w1PUiyaIp8n7UDrPzBcpZWWbpwddLc
 yXt3RAwzcP582eS9EXM8G7FXpyYZtdRxzQj87U+YcY1IbKCSloiFZ+QuUpNAzsR7DPvzmAPwduX
 EYRYL/D45yny9XCGSF6wzs8I5mf7tx/toEdAV95WA55L2zqW8dlJ3qI5+EMPkWjE53ijUTo5ukw
 006gypDBgPHu+pL/01n5SLbeAGBqSCcbuqljadeTI9DGkn8sRpYtIRt/yZUpmhOwK1o1h5HbGKV
 w+eJwRzR6g4H0lb55LJvMs9CxPP4cxoszhwb0O/w7Ds0PtGMw80VMq0ipEsIr6WWv52MHW1JQ9f
 ykO26vWfaorQeRK3n6PoqG0YJ8NJvLvtIlgbo6dNH+sQAuOwAtC7r0jzfS3bGI+7AEhBcejjmK/
 eYDrhV5336v+GBq3sOJhcAdfPUFooCyQxZk66n7H8msQg/+r9jaDZMQzq5LOWDeU9iEGCWNRmNp
 bvLvHIDPYuIiH4pvexEnx8PR4uLzlkHKMoJyhsMirD7UJtbk/kVTHMA6TSWl5KbUhZSxkKG/bwN
 SzT2b5nZu/iQ0Lg==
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
index 40b2908a80c0..35431bd93988 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -8754,6 +8754,52 @@ nfsd4_lookup_stateid(struct nfsd4_compound_state *cstate,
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
@@ -8764,6 +8810,8 @@ nfs4_find_file(struct nfs4_stid *s, int flags)
 
 	switch (s->sc_type) {
 	case SC_TYPE_DELEG:
+		ret = find_deleg_file(delegstateid(s), flags);
+		break;
 	case SC_TYPE_OPEN:
 	case SC_TYPE_LOCK:
 		if (flags & RD_STATE)

-- 
2.56.1

