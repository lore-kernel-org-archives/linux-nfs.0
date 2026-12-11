Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998019;
	b=xbNjv8TsjMNYUmhtwtHxmepCmbv5fw7i1ttjyMSCk3H+LVyTDZ2DzQTGEI+hLtbIKLzw
	 ZfBp+yuCImKmY6Z+kayQIFrLskYkdUbLP0j4Lmpb3inJcA5r3zVEVjo98R+7qyq3pBGR4
	 Dqdq4oiQAWi3wiS5vuqpUI2Ao+Nv45ryjQlnftvXcQsaCZrvtqIw5WmMJaMKerU79JHVH
	 7UiGq8vJPGH2ffCdLXbpsveY8IVeiolTclzQ/L7SvtdXcNhdqz52rIkXMLYjHgxG90vNY
	 6IhcZ3oMI3O8IkFQIlC7j1mRGnvL0CjzpgM1ibqCRB+G8cBqmprIo4wMgjspmjm+5sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998019;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=zwKQFcfrbvvwTw9eBZ1J2oAV6S5x/xNts8mxgjYcgYE=;
	b=HN503MH1mXLOu3tFG2mc4mb99CeDzdB9aMP13bJPLrDcWFpsOfhsF7xO7n6b+bKCbstC
	 1toMVijWN06uj7Ni1bOreHNjNEWR6PC3RrYTnA3EkHdEh0Lo8P7qx6TBZsFI5i4StkR4H
	 Ye4iG30M9nlca5RvP8ikDSWc8ZBGLDfQNblcqqCrUZboxQdpYMoXh12fDbkUOkd6St6m+
	 AMTRQuw764D1maEjMz1nboc0eMcI9tXU+1Xh1psYillVBd93bLg+3tliVzEpmt/711Tee
	 RmP/JxKN16AIQ7OT86XnYkTz76WXg1YobmmC3LQRJQTHeP+AA9+e+0xK90EXQHSDmDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=klTWJz8K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF747606A32D;
	Fri, 11 Dec 2026 14:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=klTWJz8K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFEA21F00A14;
	Fri, 11 Dec 2026 14:06:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998018;
	bh=zwKQFcfrbvvwTw9eBZ1J2oAV6S5x/xNts8mxgjYcgYE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=klTWJz8KyTE7seESXzhtx1Rw6IP8GkREMzzWJ9TxAIMDHk6DMN49c42Rp7f/8cvoq
	 fkKG/MkVUmrOM+D7yYZ0m0V0aaPM8ldeGmkqL3I5+fZq1qJkPQmeFEuKDSIREg7uG/
	 Ed8b42/Io+90vOQ8rUTclzZtHuwcJRXU4heT5Xj48uPyEH8zxAAROk2xPgEqM6cOpC
	 0b7uJCsx5fFM07DABTgEgACsYgS8570aysPEMJBeGIMI1k68BokzdMRgWGtJDCsael
	 sVwNdq0kzNT6h2XwJxsUa3m+i1/jZMm6lbhnULn4cYFYYckIVsJK/8AjvKvLC1RcTG
	 oTF60qqYly0Sg==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 11 Dec 2026 09:06:08 -0500
Subject: [PATCH v2 02/23] NFS: refresh the delegation's change attribute on
 reclaim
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
Message-Id: <20261211-nfs-write-congestion-v2-2-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
In-Reply-To: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Jan Kara <jack@suse.cz>, Sagi Grimberg <sagi@grimberg.me>, 
 Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2171; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=HsSuw8Mo9UZX+nT4Xn2fvh6Q95Z9KFKl7SzlWS1SOl8=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrHAN6YqnhCYABJ8x5tbt52F41XNf+FMOfYz/c1
 V3CiRRoQwmJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxwDegAKCRAADmhBGVaC
 FTiOEADXWaTXIXN3dehREbUmRdiDdxXLVUCWCGJcbkIbb9wDRbmq4sPUr9bH2OmUIY7WUPqsnds
 8ShXGKr7HwpvDkjOwPB2HQBZ4hqjZKgTqneeML9lLTl2tcWrNMsD4F0BiVQyOTLErttL+bkp0FS
 N7bVkQvbVSl94WgXGZXXG0fp0OyrMimWxLSKY0O5lf1qTYXPttBeCApTtLTmGtQOA6qoUWPB+MI
 3NIPMw+XJKemwDbFj01TIwQw/d56Sql1BrwuxQHjowKjsx8NyYOoR2PWRgnwYmc02+tjJmKC2tf
 UgxyErJt+kkwsc6PRhj9vgKxLVRpmHsIaGp3ymDJjtN2hgwvci48kuvasElOQBvxM3m56mkaa5N
 Wd4EFfO6nSjFqv7oFa20fm8ANBl/9cw+NIG/R1NzpBKlEXDn+wUdGltzHxYbBxRBCsIjILQMNkR
 UGlqErhnGwi/MVqfB1PSE+NrdXkIGjrE3C1hFZBnOn/Ab8p2nXsxo4evOOS0gcbGHhHLKKYLMbW
 DFDBFu9b1nolgSuZSGO5mRZjWoB8hMdBBwENrulONieqeZGbHfyHdxGenuu9T9fH4KPQoWEwxx+
 +A+lnpL3RnNkel5fcqu6SgddFj/eOFGG2MVL8rBV3CXAfpmhRVydJjUfMDPX/fSaiAlU1/FzZrZ
 zfkdr4Qcs8up1xg==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

nfs4_callback_getattr() answers CB_GETATTR with delegation->change_attr,
plus one if writeback is pending. The server compares that with the
change attribute it recorded when it granted the delegation, and treats
a mismatch as a modification by the holder.

nfs_inode_reclaim_delegation() updates the stateid, type and cred of an
existing delegation but keeps the change attribute from the original
grant. After a server restart, the server records the file's current
change attribute when it grants the reclaim. If the file was written
before the restart, that differs from the client's value, so every
CB_GETATTR reply looks like a modification even after writeback has
drained. knfsd then marks the file modified, or for a delegation with
delegated timestamps, recalls it on the first GETATTR from another
client.

The reclaim OPEN's attributes are applied before the delegation is
processed, so i_version already holds the server's change attribute.
Take it, as nfs_inode_set_delegation() does for a new grant and
nfs_update_inplace_delegation() does when it revives a revoked
delegation.

Fixes: beb2a5ec386e ("NFSv4: Ensure change attribute returned by GETATTR callback conforms to spec")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/delegation.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/nfs/delegation.c b/fs/nfs/delegation.c
index ad774316f716..3a3a6c45d157 100644
--- a/fs/nfs/delegation.c
+++ b/fs/nfs/delegation.c
@@ -279,6 +279,13 @@ void nfs_inode_reclaim_delegation(struct inode *inode, const struct cred *cred,
 	nfs4_stateid_copy(&delegation->stateid, stateid);
 	delegation->type = type;
 	delegation->pagemod_limit = pagemod_limit;
+	/*
+	 * The server compares the change attribute in a CB_GETATTR reply
+	 * with its own at the time it granted this reclaim, which the
+	 * reclaim OPEN's attributes have just put in i_version. The
+	 * value from the original grant would look like a modification.
+	 */
+	delegation->change_attr = inode_peek_iversion_raw(inode);
 	oldcred = delegation->cred;
 	delegation->cred = get_cred(cred);
 	switch (deleg_type) {

-- 
2.56.1

