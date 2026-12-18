Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598011;
	b=lBzXITjVtWkamJ8xsshx+a1oAYFQqDlerKHQMz8YkUPiVb3uvhlW6gK83rRmPOYY3avE
	 e9TwqK1F/xG+HO5CIgtBdq4Hkc8R6FyrNZx4CGdJedk/f7NmlqARbHaIk4dMVsOzxAVIA
	 G7vTsRSjjLwL6R667cr7Eot4yx43MH0yL8KAx3je80HELrjoQOGBgW4QHJVYKw9a4gFjq
	 P5fRLbSdO02sLzedSyoNtCMYiPYLyI6M+4oiyRAeXImGxdLqTjPBj/w1aiCh2H8lVANu7
	 JgIiZwRXQP34pY0fl4Ieof+RETUVJFrFb0Cik1HoafH2xZYa7m2XL/HyKuR4URL+G2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598011;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=rwYy2nwWmCaDwgnGm0r5Rnzx0Sl+rydwZ9HJgoXc5cE=;
	b=y0NwGu9vLm+S2YJ23zEVJ3lPnbIcvw3VcvYO3cROjgXRQBv2/aDBP0Whifxr9vK+ZX1S
	 rxlgFmyaiNDrGXpaYxLT8Z6hiIJoHTEHPPNZQ7/jNKtR789cCHP+ddqoIdBZJw3ioEXUi
	 wyqm1U4AcrKAs4SZSZBaGA53XjR9I70gk1gdTTe9BcV5Ra5oQDY6c1nVk2ergqKssEBW5
	 4ybUpYV0w0veI5XPG8bA39w4Dbm30tWw33s5XGiDdQWjXD5baPnOBQXeoT7U96EcZE3rM
	 FV0cRKr8xxtZ8xN98BWKVnzKaNJMjzmeSoWgJCpJ8+TrbduGtcFv0eeyqJcHZWHkWOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eYYi5Re/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 206BA606A6A0;
	Fri, 18 Dec 2026 12:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYYi5Re/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C61A71F000E7;
	Fri, 18 Dec 2026 12:46:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598010;
	bh=rwYy2nwWmCaDwgnGm0r5Rnzx0Sl+rydwZ9HJgoXc5cE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=eYYi5Re/bNPTPfNblmcGXegeQ8QhjSUgQR1ZUx+N4ugpV6RHwosyf3XfG+2a3w/jo
	 lFowieSjOOSWTxKaJe07EK4A8JLNY4NMZ4cKwcPxLAKMzeA10D8GaHAQBRTe+vbcn2
	 CV2hXUjEonibtiiOS8qHfv9i3o3FejXbeQ3KHXUsgekd7coG6RzCgmpjKUezGz0aFU
	 CJrLOPHIKgmA+VH4uAWkMROcB7QpGno///634Bas+4/ToFbJjWROiSgES3QXVQJKhM
	 ECc80X/OU4kWuKGB+AvLUc/06iZaJ7qEiumeD3SYcl5A/izCNwxnkCtdh65GX12+gV
	 t0wgm/vbAMPKw==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:46:22 -0500
Subject: [PATCH v3 13/26] NFS: don't block in getattr's flush under a
 delegated mtime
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
Message-Id: <20261218-nfs-write-congestion-v3-13-1da701b0b38a@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2092; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=wFMt+RWSSbxhJ6JvTruoWNMOe4/FyZJkKAYESJMqB5s=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJSsn3oypMQ6efF5oVPy4PqH89TJMVtVLq8t3n
 6CtsH+/4XqJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUrJwAKCRAADmhBGVaC
 FSpeD/9ePMACliLz4PyXTxCH81ixDaZrkowvo3cxb6pHXUVMGHI8w7Q/kmhNJTtZpII/1qERsEV
 YQDLziPbWjHIBIKyGeH1ioZGB0iG3GB7wHQ7yrlAUlCH3xVfr0mCfOGd+vfnAL+9gOPddopmQ9k
 K3hibhSYyBWtxQaQP5FJVFXU5Fmwrt5NBUZONtGpXc6DUGLuz/4D8fk1dUVCCVP79Z31A/iVNuo
 x7BvNMMV6t9HcSa1YVxtGW1pqAlMLzrTe2jIxHv5uzLoWvajO3OysTIIfHGbSe5fDbGnUzF50V6
 VMgQ6JwCV3aJ1iL5HAlVEsFAhKJbAYXyIaIVdb67LhufzUVVsidUTmt1Y52pZ4dO3kmRxG04GUq
 dfsxDmvVj5O1ULfFhKWnkiWlpXIV4KUsyTzxk/4syCZMrzCNRZmpV5VVxWrJsfslM/y/PLAakEk
 qqYTlHoBKGqR4CtJtXln7l/GajL3oOtPs64tIJR+0lm/37h90prNi7+7ZBzZTivdrzq6HAIIz2y
 6Mnm6xIPKgAhMbVU3fOzSnycKUjA/bIL/oYNy/O01WuZZRiPqPYu9Xq7nr76B6w5leanCe6iH3s
 Lk3kVCBC/ea59XDntgUIOKnd2Josr7ejNG30XnRpvt1RcOhcOSQDh/sSPMBfvjzfsRUpDiuR48c
 /qdP/yerAY6wTmg==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

Since commit e12912d94137 ("NFSv4: Add support for delegated atime and
mtime attributes"), nfs_getattr() only starts writeback, with
filemap_fdatawrite(), when the client holds a delegation of the mtime.
The client keeps the timestamps itself then, so getattr doesn't need the
data on the server, and the flush is opportunistic.

But filemap_fdatawrite() is WB_SYNC_ALL writeback. It submits every
dirty folio before it returns, and since "NFS: throttle writeback in the
writepages loop, for all sync modes" it waits for write congestion along
the way. So stat() of a file with a lot of dirty data blocks until all
but nfs_congestion_kb of it is in flight. On a 25GbE link, stat() of a
file with 4GB dirty took 1.4s. rm, which stats each file before it
unlinks it, ends up writing back data that it is about to delete.

Use nfs_flush_nowait() instead. It starts writeback of the whole file
the same way, but stops at the first WRITE to a congested server and
hands the rest to a throttled work item, so stat() doesn't wait.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfs/inode.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/nfs/inode.c b/fs/nfs/inode.c
index 808ebe7cbc86..e9af2be271e6 100644
--- a/fs/nfs/inode.c
+++ b/fs/nfs/inode.c
@@ -1002,11 +1002,16 @@ int nfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 		goto out_no_revalidate;
 	}
 
-	/* Flush out writes to the server in order to update c/mtime/version.  */
+	/*
+	 * Flush out writes to the server in order to update c/mtime/version.
+	 * With a delegated mtime the client keeps the timestamps itself, so
+	 * the flush is only opportunistic: start it, but don't wait for it
+	 * or for write congestion.
+	 */
 	if ((request_mask & (STATX_CTIME | STATX_MTIME | STATX_CHANGE_COOKIE)) &&
 	    S_ISREG(inode->i_mode)) {
 		if (nfs_have_delegated_mtime(inode))
-			filemap_fdatawrite(inode->i_mapping);
+			nfs_flush_nowait(inode->i_mapping);
 		else
 			filemap_write_and_wait(inode->i_mapping);
 	}

-- 
2.56.1

