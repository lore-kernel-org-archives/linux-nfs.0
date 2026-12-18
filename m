Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598706;
	b=0GrJtJibzBFbkZTbLHytSxkrZv1HjsT4jnU+xJi1b0U6uSvO4EoTpaZH3u9RKT/09QDx
	 llsOX17xXKHWUDChnb8BQIoQDZKh9BtTCbQqGGyt5bGtYN4TDFvrrc/OmRmNIFOBf6fWJ
	 8ldzx+0MP/inh0iXrEm8ueHgq1Q4lxMLY1TeublcQV5fOhHrGWtcIi0VceJgJfz4Ik1cT
	 La/rtlwZPndqc4NTbvf6IUgZRRJfOkjsMi1PCWsdR/7TtVe0e17gKtYL7i53X4hTAoW3l
	 3eHyPyre6imYk1XMCxncHY38kIm9bLTQaZVCuA2BnPIJi+Pw7ZZpnX1yt57yPZnmDZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598706;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8eVjIum7lNmpMafOAqHMLy3B8g5Zm6rYHmRlJ1yKMLA=;
	b=w1sa8OJXbkIAzFr12efeh3loPguSnedMFETqn2njoMzi3BN7epojeEh31yHzGSbQtQFP
	 G1onorUGGht0mF5z/MZe82ACtRTToo6DyfFNBzgSWLmDQqRcQWpCfIhu/M0+drbVpLWN9
	 vyi7hFeeGOO1/A+QaOaVEVMGGrb3H9Lwc5fnOm6xIPCZsfaGhJyWYNtUoCqTBmCFQUmoZ
	 NLqJG+qAB/p6SynGg5dlbQI4rfHNjRYw1NY4j3oV3QWJmTBEvw5ofHxaJejYPpzjIfDGJ
	 eN2mDNLj/zIEEP3OfZC+accntCvEgntzUXPnPjPn4Ehc+WPXkYnrcym9wPrIFvJzGJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ck8aAn/y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E008606A688;
	Fri, 18 Dec 2026 12:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ck8aAn/y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85B561F000DB;
	Fri, 18 Dec 2026 12:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598706;
	bh=8eVjIum7lNmpMafOAqHMLy3B8g5Zm6rYHmRlJ1yKMLA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Ck8aAn/y4sN1aZZi0GcS++0aEzKjBUsyoSxr4cR5Xx7RsQ/ywMrKPK0jQFgj2uzZT
	 xMst2+c4jBXWSMJihwwCQQNjk9V9bKcqLUr+poJFF9m7okBEoJwSJB8SFfDrVw8wZD
	 xSChwpPNHxgLaB85c2cJTbgZ7ovy4AzBl9w6wZO4p2jxaFM5PLEk88Oc6eGJ2ZbxDx
	 hCNyCYtibo6oV0ls8qhrbz41bZUttOwGJ8RnbPDphx9jjwm/fzelYBEqkovgfeS7Eu
	 xGj1Zd4LKMNhzp7fg1KrKQudVK21AMbUguH7oc1RWv8Ok1J1bOMcJj/MSFd+EBrBcG
	 +9esW8yMeNxyg==
From: Jeff Layton <jlayton@kernel.org>
Date: Fri, 18 Dec 2026 07:58:06 -0500
Subject: [PATCH v4 01/13] nfsd: refuse to unlock a frozen filesystem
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
Message-Id: <20261218-delegts-wt-v4-1-850eb03f1667@kernel.org>
References: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
In-Reply-To: <20261218-delegts-wt-v4-0-850eb03f1667@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-nfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3631; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=pLPnNMI6jk2VPJpQRXPJeCv1F2bSK5J5S70Znj2yduk=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrJS3tbcNg1wUyYiNOiYw590XvPxVgCK9mjDqlk
 2xkft6IUpSJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCayUt7QAKCRAADmhBGVaC
 FfXrEACf3MPVjS0RoIpO9Im+jCRZNRNPVC4BWq2w1K4orLBmSvgXVQpJzqKJTg3wrxA804zItNo
 IoPQ4pO1lhD0sLOQFGCUv/+giIV/gN/V4gEBiKZOOl02AXs/w3iKPcGoRrCA6XUvpu6DLfJ1fvB
 9Wq/R/FO9mxH4xAp5wXk7piwdug2JZsgz7RZV4LUJa8TTmZtY1BVkstT7cRsYVv85GrAJAPZ9QA
 f+rvbsmi5thBiy+3Gjs2Y2UMpg3vlhf6MdA9lXWXgP2hHca4nLYgGDUj2MbXXYaEyJ8ixlgqWt7
 5+AHYaCkocokz4BDG4WtZsT/C1PUyy/M49BqSsG5onQYMAfdcIhPeqJ4pa+Z+px8/ODcZD9eUxU
 U70oY9rkm8zQdQpnaurasGBE0SfATnoe95DTO/hhWIgj6UZgtUy1DfBYYokLLUeWzvQ4ZGuBuji
 bkqQqXuptDlvguL73kdvmmq/rxy3U+bCaEYrjp154svbuZHFkty3okal8x0DMv4RrUZvrEYcWZt
 pwKOEddNy1ALkEbFSoEhP/ANTSa8ADPYMxbQ9YkjdSzSDGLmwZBUbs/T2Ebk6skqFn3oaHFf7Lf
 m2OOMyynMkQCRpDJnIyNi60ZR4DaXMHnVb/Yh/CxBlyAoLlEUSAeFYZ0nBb6crCIhbz8rAdNxfL
 HQupWfafDd/FUYg==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

Revoking an open stateid can drop nfsd's last reference to an unlinked
file. nfsd closes files with __fput_sync(), so the final iput runs in
the revoking task, and ext4_evict_inode() waits in sb_start_intwrite()
for the filesystem to thaw. Writing a path to
/proc/fs/nfsd/unlock_filesystem while that path's filesystem is frozen
then blocks until it thaws, holding nfsd_mutex and the stateid's
st_mutex:

  ext4_evict_inode
  evict
  __fput
  nfsd_file_free
  release_all_access
  revoke_ol_stid
  revoke_one_stid
  nfsd4_revoke_states
  write_unlock_fs

NFSD_CMD_UNLOCK_FILESYSTEM blocks the same way. Before revoking
anything, both also cancel async COPYs on the filesystem and wait for
their threads, which may themselves be waiting in sb_start_write() for
the thaw.

Return -EBUSY instead if the filesystem is frozen when the unlock
starts, before touching locks, COPYs or state. This doesn't cover a
freeze that starts after the check.

That remains possible for lockd's part. nlmsvc_unlock_all_by_sb()
closes files with fput(), and in a user task the final __fput() runs on
return to userspace, so a freeze that starts after the check can still
make the task doing the unlock wait for the thaw. By then it holds
neither nfsd_mutex nor lockd's nlm_file_mutex, so only that task waits,
as any task closing an unlinked file on a frozen filesystem would.

Fixes: 39657c740644 ("nfsd: allow open state ids to be revoked and then freed")
Fixes: 327c5168eff2 ("NFSD: Add NFSD_CMD_UNLOCK_FILESYSTEM netlink command")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfsd/nfsctl.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/fs/nfsd/nfsctl.c b/fs/nfsd/nfsctl.c
index 5d17b335f2ed..4784648b6ebe 100644
--- a/fs/nfsd/nfsctl.c
+++ b/fs/nfsd/nfsctl.c
@@ -250,6 +250,20 @@ static ssize_t write_unlock_ip(struct file *file, char *buf, size_t size)
 	return nlmsvc_unlock_all_by_ip(sap);
 }
 
+/*
+ * Refuse to unlock a frozen filesystem. Cancelling an async COPY waits
+ * for its thread, which may be waiting for the thaw, and revoking state
+ * can drop the last reference to an unlinked file, whose final iput
+ * waits for the thaw too.
+ */
+static bool nfsd_unlock_sb_frozen(struct super_block *sb)
+{
+	if (!sb_start_write_trylock(sb))
+		return true;
+	sb_end_write(sb);
+	return false;
+}
+
 /*
  * write_unlock_fs - Release all locks on a local file system
  *
@@ -295,6 +309,10 @@ static ssize_t write_unlock_fs(struct file *file, char *buf, size_t size)
 	 * 2.  Is that directory a mount point, or
 	 * 3.  Is that directory the root of an exported file system?
 	 */
+	if (nfsd_unlock_sb_frozen(path.dentry->d_sb)) {
+		error = -EBUSY;
+		goto out;
+	}
 	error = nlmsvc_unlock_all_by_sb(path.dentry->d_sb);
 	nn = net_generic(netns(file), nfsd_net_id);
 	mutex_lock(&nn->nfsd_mutex);
@@ -305,7 +323,7 @@ static ssize_t write_unlock_fs(struct file *file, char *buf, size_t size)
 		error = -EINVAL;
 	}
 	mutex_unlock(&nn->nfsd_mutex);
-
+out:
 	path_put(&path);
 	return error;
 }
@@ -2884,6 +2902,10 @@ int nfsd_nl_unlock_filesystem_doit(struct sk_buff *skb,
 	if (error)
 		return error;
 
+	if (nfsd_unlock_sb_frozen(path.dentry->d_sb)) {
+		error = -EBUSY;
+		goto out;
+	}
 	error = nlmsvc_unlock_all_by_sb(path.dentry->d_sb);
 
 	mutex_lock(&nn->nfsd_mutex);
@@ -2894,7 +2916,7 @@ int nfsd_nl_unlock_filesystem_doit(struct sk_buff *skb,
 		error = -EINVAL;
 	}
 	mutex_unlock(&nn->nfsd_mutex);
-
+out:
 	path_put(&path);
 	return error;
 }

-- 
2.56.1

