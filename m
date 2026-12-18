Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598015;
	b=aMG3bft8SYIr8CSDsz++Ey60apYHe3MWqlXKseI0re/bW1mX6Bn+guQnWtRUxIicCr8S
	 NIe/SxYWO2x3aiJLPGsfj3LhKJW/ZDtKVmdJEH7NKUVHw9te3yD5EJTnTHKcV/KblVZ2U
	 0QHmj1q83S0hApfQdaExnejM9Cc0x2cf+5rIivO7gT6787yuCYcvss5FN+d49N3r4Upd6
	 lQ0WobFnhnMFppMLrZmLdhLbhuMK4FNUe9My4xnX3ooTtkpSm32Z2tWavJDOkkli9tS8L
	 nRBFhCO7xMrgnCTtDr6Rpb4rwAfJTTuJzMe1oEee/yXGV6Yh9OOvPZnotqD129wg+tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598015;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=o0ssNkfr84WBm0wfhxTsqCEix2ssJf1ORCZ/v89fIN0=;
	b=Yg7FvHvVqfN73hHdqdYuJ86Bsy8nPcRYs3ANh42otg1EgVBBot73CXhtYbcshi77ilrr
	 7Hl0IxgTZ6t5TbSF3BMtyAwac6XiIYKjJ7N92Pazoo49Og+UcshSE71BoOkAZ+WqULBlr
	 ZHYjaA4LbTjH0i+njIprz0OzcDk709YDFGHZC0fmEUSl/k1nR1aWkFbtzdQlLaxXYva2h
	 A/Ob8V62k63uCmsHbyx50oVk6XI6qjlkBWvF5R2BWPzX1ZaagkJjARkVgizFka9vE0fTh
	 2srGFdlupVmIqtd50J8uNf2gA7p5z9yP6ohov+dsHcAhKbMaFhv6OpjcmBOICZKq2rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTXPGId2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FBC606A693;
	Fri, 18 Dec 2026 12:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTXPGId2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B1AB1F000DB;
	Fri, 18 Dec 2026 12:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598015;
	bh=o0ssNkfr84WBm0wfhxTsqCEix2ssJf1ORCZ/v89fIN0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CTXPGId2VMTNLezgLqnY+qZN4/jHwcqW9PwJ7FTsIjy4SNeQTuIssFzv3Yzh9jAH+
	 Zy9PjexTtxZZaKDb0n9K+Ysfkk/SHeDcqrSb8RZLLAXZ11v1wuPZ29ABHvW29Wn7cJ
	 3yPPHf4pCbK6LarshbYgcg/ZNBFVgbYIVZfRcD1fQ/tTONgp21OG7TeD9QkuAgz9NG
	 3e7zCBhOiuTn9VDuSaHINhYPUwnOySaKKCpF8j6jSOGt/pZBn44O9OZVTg6JMxjO0g
	 oi53Z5+BnVanO9367bv6cKj2mae3etJ6E56ESW7BJEdyk0kcouOKlXGdzf9xM1V0BV
	 LAPdCfjseLpfQ==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:46:26 -0500
Subject: [PATCH v3 17/26] NFS: give a held delegation back when REMOVE or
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
Message-Id: <20261218-nfs-write-congestion-v3-17-1da701b0b38a@kernel.org>
References: <20261218-nfs-write-congestion-v3-0-1da701b0b38a@kernel.org>
In-Reply-To: <20261218-nfs-write-congestion-v3-0-1da701b0b38a@kernel.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Tim Menninger <tmenninger@everpuredata.com>, 
 Gary Kim <gakim@janestreet.com>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, Jeff Layton <jlayton@kernel.org>, 
 linux-nfs@vger.kernel.org, linux-doc@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2402; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=erPcLV0vVCizGhi54HI/t6zZlf9kIgkZ25NKh96YFYg=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJSsn8pOZzsZKI4OVa9IKXr4Lu8A808mFmndU8
 /NFHoNih4qJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUrJwAKCRAADmhBGVaC
 FevREACRCik52OvRCNKPkT1Cp8Pq345w4jDzZ86BcrVszLKYv2LO03UbXyOj/DkJnoDyimWmVhr
 Z/po4wNpF4Q+IC85Zhb10TYJial3JiDvJahMZs+z4oWV8FTIE3L74aNLbXRpM6TlHOockmV1g02
 tev1uCQCi6N+IJHobQKuYpnyofU0n1gi7OW0kwQkCDHsLBcxL4aFw4M2UR251TsSrv6VOD72JXw
 4b4TOf/0Kl8bSMm5NYOqTeaYKsuVreeHvEoXpCrqtJBCBjHE6TcldTRm1WjJIZFiUwYIddYUiLu
 0MSXU7BK8TozwNjB0oY7Pjnwlx6s+6WOwyKRfVh3y6T4o2NWDZ/sAdI0wDv5bHau8ITulLYOHTy
 s93juQY8SLZQp4Ea77juYVXOPpUUStn0n6/mIlC0wj8QZ7nZbXuHWTuPeBwLR3HD5PQpx0HK/5N
 lD2AwUEEC9E9cMPa0LLcTu4m0mIUhwk3Ey+c4FXAOwm6WPcV/4RKaSrhZHAwOUNyccj9L1Mk01G
 oo2qiq8UOQEX5XNnUO9Cg9uAirG7Ppj/+cHKc6zb88b0814WPYSGXoDj32yiT17gevG0x8LfUfE
 yqv60ai4taJKqglePMOF3BTLaDBKh5ITs6OdRGNsvsnQ624GcUtowjYuV6nktP/biR3Ni+1TVfH
 /Kj7xQtJ1EzPDLg==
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

Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>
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

