Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998031;
	b=t6IsBlXDgE6S9SaB9VKZWhtguQbjOe0bTQ1tgwDAWZnyS6e8flq3wCcZXGcGNrb4pF7s
	 YLhe02lWxH3dhYs4zlMqG8X2VsoncERj1KWo3j/b/X6Ohj0et3gqScnHSb9RjEZxh1Tca
	 Vl4qk9UgHATg0ILTxxpXtQTbl7Qc76lJ+FWB7jW+Wbnn/fnQCcyUO9r1taHaRPX9233yb
	 b6UnRJ471DzxDqgXmTDpP+aox6uiUZUPhCxrzAANatcFQYuZIr3SLSwyy2p4gIxHc6JWX
	 +RWExuALXorV8NMm4CLcr5Ihasi/gxs8EcGAI+hjIbIFg0MDERqiwLB/LvIp1oqbK5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998031;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8pLfwoc3S5FWh50lHj0hBuCLYm8v5zCGw0fGGIsD+S8=;
	b=VLnaBTDOz0KVRXGFQHxLAUgho1H8F0Dx+oXOI2y5lnATpFaWSPLbdO4V735n1Z/NMB6U
	 9SRQkbLWQUF8WHQZPY7hs79pPZM1wJiRLrlu9tQ8L99P2E7VaHpMVYHeZRacQZnMcjzhE
	 w2bBIqhcfRmEMj/fKUJ9fUtf1EVv8IPZGed5ct472a+TN8Z/S1KsuMNgNagvjljp7lKPX
	 SBLDMyQCQ/3PpHeIE+gNLpDKAJtX+EoLBx12ZMhX/gh+PkHCLNKEV0Lsd/dXyeOnXrg5Z
	 KXyRJrIVQ+Zm3OdG6WyMl6lbMfJ3+oJcBA3Rs4ojYPjNew5raqvPWIu/XfIIti4qG0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MxDriMx2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914B0606A329;
	Fri, 11 Dec 2026 14:07:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MxDriMx2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CAE01F00A04;
	Fri, 11 Dec 2026 14:07:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998031;
	bh=8pLfwoc3S5FWh50lHj0hBuCLYm8v5zCGw0fGGIsD+S8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=MxDriMx2W0NyHEkLpoLrIOCJgfUIf5MCOJqvf5wqSmi+eKtyP29XR8CGO2HbPAwc7
	 F2VzWN6ilQvNHvOBhKeDAgRWu6ipTnRfN+OTJp3EUo0FyoptVGhhMc8tjT23SgLXH5
	 DRHHVR0MhNkKUT0YqP94dReeus+NS7ixU7gSimX9bi+8QstRwmQKfHap9MpaiWi7ea
	 PbFUSheZP8UXGzwasTdRWSI6V3tu5CpwIoxOvp0GeFo4/9bNNJqD1uTlenzYx0KcaT
	 PIUGQYa/h/XgFgNEbeE84qzJEpuKBfEZvEMCUwrUHw8sLlrFlII0xt5HCdBvqD3BVk
	 D1yGogR6hvKyg==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 11 Dec 2026 09:06:20 -0500
Subject: [PATCH v2 14/23] NFSv4: give a held delegation back when REMOVE or
 RENAME gets NFS4ERR_DELAY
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
Message-Id: <20261211-nfs-write-congestion-v2-14-decc926ca54e@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2344; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=jh8CCZwXrVY4QQCU+Bw4m0Odamp0HgKq4KKzzhKmpb4=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrHAN9SDKo6+r2ZP0ZW6EFJpFWe1eg2hI17Mru7
 4wg5AWgsHmJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxwDfQAKCRAADmhBGVaC
 FXlnEACJcL9sa3JxTttTWa6/U6NpQMdm9JpiL/CGKPqTbpM+2o+hPpaJJOocN/I9JZnrfJAzAnB
 +oUwrqbIfAqh/E7WIfBjnoXxtfPlCo6poTz58IGe1MYMvJTyt9/D5qLg2oGSg2Kh0BgTBS4yQ/q
 s5AJYGMD5x4F8MCyxTJm+lGCZ9zOfQYKB2qSGz6fvlvho7eD5IJPDL8A6o46NtCxC64+rY05vkf
 vKTB6iLyUubDl1cnknwsAqUzgwHaImlfler1B264sJEAxqpk05Sf9jk8hXPu//xndJMkJNvY07K
 SvlIR7hIvKzU5hNuua+gMrNJx72mRZ/bPKWL89TKQP3uA5T6VpAXdjhuqrm1/oVPtlegxTKT+ZR
 aQK2KMNqDdpAbG7DQSvwGnHac13ByUJF8JCEjS7AB7SYDtKwZ11mXppa/KEi6osMFB03cqsyB+G
 S3GeOFamfqZHVPKTSpHk3ITZQjOBLZaE8SoL6eGRJjgFVC5XvInPuBCFX7RQVXxvsJlKS/jOe2Q
 sikckFZbeyriCGPJMva8TE2p9ShN8JG9LR5ABy20XTKXB1tdXD3VKfYF/VeNddP5wfQ3odXgJvn
 tCg5nG9WZy8GeLp5yct7JWEWMViJ5MIzpERRRdFAR7Mrr6KkBz3i77WWJ+7F0X1qYKleUTzLvn3
 7RhMAJnTkMABWPA==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

knfsd hasn't recalled a delegation from the client whose own operation
conflicts with it since v5.8, but older servers, and maybe others, do.
Such a server answers a REMOVE, or a RENAME over the file, with
NFS4ERR_DELAY until the delegation comes back. If the client holds that
delegation over the operation, with nfs4_inode_hold_delegation(), the
retries never succeed.

So when a REMOVE or RENAME gets NFS4ERR_DELAY, end any hold on the
delegation of the file being removed with
nfs4_inode_return_held_delegation(), without discarding the cached
writes, before retrying. That hands the return to the state manager and
doesn't wait, so the RENAME's completion, which runs in rpc callback
context, can call it too. When the operation completes, the caller's
nfs4_inode_return_held_delegation() finds the hold already over and
does nothing.

If no hold is in place, this does nothing.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/nfs4proc.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index ffd9cc370844..ae63b47a88c2 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -4986,6 +4986,12 @@ static int nfs4_proc_remove(struct inode *dir, struct dentry *dentry)
 	do {
 		err = _nfs4_proc_remove(dir, &dentry->d_name, NF4REG);
 		trace_nfs4_remove(dir, &dentry->d_name, err);
+		/*
+		 * The server may be waiting for a delegation that the caller
+		 * holds over this REMOVE: give it back, and don't discard.
+		 */
+		if (err == -NFS4ERR_DELAY && inode)
+			nfs4_inode_return_held_delegation(inode, false);
 		err = nfs4_handle_exception(NFS_SERVER(dir), err,
 				&exception);
 	} while (exception.retry);
@@ -5097,6 +5103,14 @@ static int nfs4_proc_rename_done(struct rpc_task *task, struct inode *old_dir,
 
 	if (!nfs4_sequence_done(task, &res->seq_res))
 		return 0;
+	/*
+	 * The server may be waiting for a delegation on the target that the
+	 * caller holds over this RENAME: give it back, and don't discard.
+	 */
+	if (task->tk_status == -NFS4ERR_DELAY &&
+	    d_really_is_positive(data->new_dentry))
+		nfs4_inode_return_held_delegation(d_inode(data->new_dentry),
+						  false);
 	if (nfs4_async_handle_error(task, res->server, NULL, &data->timeout) == -EAGAIN)
 		return 0;
 

-- 
2.56.1

