Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514033;
	b=MAaHw7ERIUhv+nMzY1CKEti7Z/PWTXO2hvpRArG7X4JA8ExNvp1SMnnREeDOVgOZdys+
	 Gkm/NgSGNtQK9pnV2bEEepytEJaaA+/m22fOU+Vo+z08KpvPsmZ8tFVuw9yKo0CnioYeE
	 baJsIcmuiiz0xZnyrZ0lHXvFB0XwOr5vzhVWO5hu47k+07DC7k88W3GOAsdBWiY80Mu5p
	 sH+i9u5hg/h+suK+vCpFyUqNvo+NBhuznN6D0B62TTX205OrKkL+BNH7FMpJevJfSIIwd
	 CKxUBRYSbMIo07DS6CUIHhpnolfNxkWAh3OEImibzxTsfw37Wnhu8NWy+EfKK034GOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514033;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=rJgG4XQxj0ol01N7mXQ1DVOP9HaFOFXVjpW5ip9j7tQ=;
	b=4IoG7jHcuwt7dOecdxyJLnQjFlLKlKvkxRcjc2vYTRxRPP7P7QSvwWEmx6ZpMrIXZPXj
	 sD5DQc16OD73p7urf1DQBX6DuOZzRqFSTs0lTmzsIAVP0huaGYdZm+UW+xhYMip2MR/Hx
	 77MpA5NdFNB0GmNXRYAOyMOs6AS0wp5iGMWEyhZ/HPyRJoTYiPO258QfO9aK3/vy0Fzzo
	 kP1lKdbK8DCZHOzmAGt3URaxabyoQaHQVwpg7GaVe7BgESYZdZ5Q0G2xn9nSrDpuGRTBD
	 KvFQQPSh6i7wIn0NbfTw2bU0+/Jsm57X4prFOJUchBcjqVTDqSn0RRDm5IQEKSLlkCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T5/zLpV6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF47606A68F;
	Thu, 17 Dec 2026 13:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5/zLpV6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE2481F01565;
	Thu, 17 Dec 2026 13:27:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514033;
	bh=rJgG4XQxj0ol01N7mXQ1DVOP9HaFOFXVjpW5ip9j7tQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=T5/zLpV6YmcnmJN1fMT0VPrVT+ykEvtsbO1SKWu8a1lwFpSmOPo6X+h9NLgzEHnJH
	 4ed0ytkSYvM7Xb2TyqXyZe+F4uRUDizxDI/uKX2NHNqO3mJMh62WOm1Hg5fhgwdaAG
	 mVLxwCcI67sXZNdTHbmP1KzXznOvLPprXIy78+saEr4kH82Unqjny01PPo8sJ1b04J
	 8uCRzcgyUYiXkT1X/1pqU0WMS4NP2Ykqxp+QFV09hZHxtbNz8SGlArYaM1oqyJ+xhT
	 179mLAfSQ7E7OUI9FxngW8X9B7XkiB9EgMXOQ/upokyotNmDEhuj6NeTDjgHjrBsEQ
	 Wh1RNFvkY0AqQ==
From: Jeff Layton <jlayton@kernel.org>
Date: Thu, 17 Dec 2026 08:26:48 -0500
Subject: [PATCH v2 4/8] nfsd: do I/O under a delegation stateid through the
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
Message-Id: <20261217-delegts-wt-v2-4-6806816116be@kernel.org>
References: <20261217-delegts-wt-v2-0-6806816116be@kernel.org>
In-Reply-To: <20261217-delegts-wt-v2-0-6806816116be@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3352; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=LKt+iaY40AeuDTmL9Xx3w5W9soI4ANO5PH4vQcSk0jw=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrI+Mryb8T4+kE0t53rucQNJXI2ws+Rtg1gvm6P
 O2q6GqSbTqJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayPjKwAKCRAADmhBGVaC
 FXDJD/9PUWegdOCkXWlD2ZTgfJ4mD9fGyTHkdvi6rAQbJRHCdNoJO0rkbH/PXD/N6/iPaDJVIhZ
 4GHKwqOMKYLtD6qmoR3AvHQCGOk/vc4vkii369STH8dIlT9pOiNwDnuziK/ZPvtFWFk+It7xAHi
 tf2b4qIynOQnV/9iFSFN3yXMk5YjqmiR7j+Gsb/2YcS0tZWEN3X/Ji45M9l/hhg/Lq7uPVycC1+
 nnDwqNexS+lDoFplYd2tGGqF1zLZhOAlNE+/A99MSA5F+NpbwNrGfMa+EeD6bwCC3qwZ6nCg025
 6aGV2eMRgbwMBD7rtjGTvUFhAwlwOo0tNIFmfnwXAj0sFR/m/bwtvJNYkQsoaA5AHHKSgydgO5I
 RUx+EW6K+rqAy0YULnaFioO2mwlMf04HkjRso5RSBq0jk5WTCF5qPK+zf0qttuYMUF8lcAlQN15
 fF6OATJArJBDz5WrW640pBSi9UceIXVx8ggjnW4+TISLTvsaS/bhWJQIISaV0it32iqntUnb0U7
 geK4JYn9DFZYiY3RLf5o7BJqB7g4PpyPtMFBtOH3mRTWAeXZJ16BFsC/f2Uv63iMYZw/uOR2Y8R
 oFayh1nLUBtjoIiTohy3efJgXxl1RAadzERn0vwruvBrs3u6tvi7UJLzTi7+0g7vEH49G7z308w
 3keT0yzT8s+fQlw==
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

Fixes: e5e9b24ab8fa ("nfsd: freeze c/mtime updates with outstanding WRITE_ATTRS delegation")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfsd/nfs4state.c | 37 +++++++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 71a99974442c..8756a56d76f6 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -8698,6 +8698,41 @@ nfsd4_lookup_stateid(struct nfsd4_compound_state *cstate,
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
@@ -8708,6 +8743,8 @@ nfs4_find_file(struct nfs4_stid *s, int flags)
 
 	switch (s->sc_type) {
 	case SC_TYPE_DELEG:
+		ret = find_deleg_file(s->sc_file, flags);
+		break;
 	case SC_TYPE_OPEN:
 	case SC_TYPE_LOCK:
 		if (flags & RD_STATE)

-- 
2.56.1

