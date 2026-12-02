Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796239553;
	b=dC64X+kCc+LA9WyE6yICQEWqZEpoF1cOZh2i9nOqHJhIf+efFLron3YKxliIZvGMGvaq
	 30+xK09iKRlzpH2EMqJykL7YXsb3HRgzLTxzHBAmlNysdnOqyJcqEHHA/uQMjbZrGdbak
	 yK/UFTIVl3LxabuXnQM6LM5Amkr+LDJwfc40O4yufaMKd/cxE0rXsuHG7v6pCli445or+
	 47FuVW1zJ7m4s0Abre9i8eg8bnRSbviPl4FL/khi/ldv6QVlcZk5xK01HEc6DLtJb6XLn
	 c3T8oZX1aqTgFw7p7kNZa/boTaPhcixed1QA01XG9w9yQXNBA7NyaAP0YxsQzgemTUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239553;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ridP9HUXEZRIOf/xNr79tXLPJ6RMgSbtyGVi2APkMiM=;
	b=CFp20/ba3lP1jwgNRcDkyZoI7DK7H7TZH7wriaU5TIiWrNObOZW2w9yk+T62qddGi14S
	 WGExH7yLAYkusSXyb/gT7zF5TONIHdkPoXA08f4jGOu9fasyiUuJv+zMiob8mCVz2o2Fm
	 npP4lY8hlxrRrIoZYdf5no+aThun7feT8LWOkay6PmlpjHHNGriqKm4yn6+zkC6XTDOY0
	 Rex6SMP7Nk8mNu6K01GoRx9U2fR2b3PNEGynm51jKdn5Tixz1AW9OWe7EM2M2Gkj4B7n4
	 i3/4NqkTUxHeafGS36VB+NkWnFd3zUkJYQZQxQUAMZ3y79twSPB6CcZNhA4b/gncWCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brwAD1+n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC97E606A32D
	for <linux-nfs@vger.kernel.org>; Wed,  2 Dec 2026 19:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brwAD1+n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED44E1F008A0;
	Wed,  2 Dec 2026 19:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796239553;
	bh=ridP9HUXEZRIOf/xNr79tXLPJ6RMgSbtyGVi2APkMiM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=brwAD1+ntVgn7Qe53w99OA/pBDCCnXW5oRR+xvqwYAR1bMSy5aQwo7QGPBdgJNlE9
	 ZCDEAuK89dz+xLTD5I9pzGzDM5NFWDzMmzNUelMTD30aq+jwS2EPCQ45r8IbWlvZ6m
	 DHeA0+SG8OfQIQNgMLYMcmwax2gbfOGpa5MdqaMBVp6vk42nxgcmX9fl+HB7B5zEqf
	 TLXqqVsgk+h+M+b6KCBKIdECGESsM+ALNtUuSwMHv3tOzkf+nxOY1my5e6I5ycDMdM
	 QlcbbAeNbxwjpEXoL5znTMPvwqYL/0i6wreblY/2JIqtb6HlAuICqNzCp47E80KhRF
	 Uh1Z+dDD8oFOg==
From: Jeff Layton <jlayton@kernel.org>
Date: Wed, 02 Dec 2026 14:25:39 -0500
Subject: [PATCH 2/5] nfsd: report vetted delegated times in GETATTR replies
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
Message-Id: <20261202-delegts-fixes-v1-2-e3b237925b24@kernel.org>
References: <20261202-delegts-fixes-v1-0-e3b237925b24@kernel.org>
In-Reply-To: <20261202-delegts-fixes-v1-0-e3b237925b24@kernel.org>
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1526; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=NFMmmTMGhVbroVRrtG9k5Jv+Ef8/PSzzU7AtSzwBFiM=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrEHC+fefFL6EoizYUpx0J3Xd7T6HNel4ac+fBp
 X4WX7vi//uJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxBwvgAKCRAADmhBGVaC
 Fc8sD/93Qq+tPvdp4vLE+TtUAtmVO8lQfm0gOycpC0AUFcRieGqBp5/FOAud/UpxXHh33z6dwIH
 8wCrrazniDR8hfieHd5n/y70qCBT9/AvIGhnOu+h1pBeJTYFNSXWxCvIrHtxzCCdTbWZRGXQd6b
 LP/2Vt/GKkAPLRN/N5I4ZVKxtQo3DRyWnpDPuuuueb0I4tDYgV87+slGx0lLxjbYpm3fO2k7uN+
 NQ+1hZXQ3qXKptxntBY5JiZTZ5dznlgt80Tl9RRc/69jDiw0UzvzyEW5ZaBCblfGzmGJfzph7aT
 3iVC5z4py5hUNM5yU4FyeLx5OMdW9KmdaPhbYBYSusJoW63o0HkKYE1eyHdJPtA77lKztIuiYVQ
 jgRY9fT6BqmDkwRL+RObNgJ/X7MzyyWnj+zYPEzmWYsyddfzpwYxtvcbEAj7t8dnTieEPLO4UsH
 7uvXhEQAtp8okznDjDQuJRfVlcb8545m8KjfyPsR30CoabTK2y/y62TmKeYVcbkIP1UVG7TkcuJ
 0kTGZwIlS6R5Syg6UrSn1C4LYaqSQg69RWHAO6cQmQgfX+ZPJGu4EBK24Kp1w/VqudMNYu1eOJr
 HoOR45XIGW5bKEDT+AsqOHoEbM/KU5LcQMKs86RlK01lTG+KxCidHC2n3RDG7FhdBmlHp/93gEn
 wFwp5vFhkRU4TCQ==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

When a CB_GETATTR reply shows the file modified, nfsd4_encode_fattr4()
reports the raw time_deleg_access and time_deleg_modify from the reply.
cb_getattr_update_times() has already vetted them per RFC 9754 section
5 and written the result to the inode, so the reply can disagree with
the inode:

- a time older than at grant, which the server ignores, is reported
- a time in the future is reported unclamped
- if the delegation was returned before the update, the finalized
  times are skipped but the raw ones are still reported

vfs_getattr() runs after the update and returns the inode's times.
Drop the override.

Fixes: 6ae30d6eb26b ("nfsd: add support for delegated timestamps")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfsd/nfs4xdr.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/fs/nfsd/nfs4xdr.c b/fs/nfsd/nfs4xdr.c
index 80760fd407aa..0e69588d7535 100644
--- a/fs/nfsd/nfs4xdr.c
+++ b/fs/nfsd/nfs4xdr.c
@@ -4109,14 +4109,8 @@ nfsd4_encode_fattr4(struct svc_rqst *rqstp, struct xdr_stream *xdr,
 		if (ncf->ncf_file_modified) {
 			++ncf->ncf_initial_cinfo;
 			args.stat.size = ncf->ncf_cur_fsize;
-			if (!timespec64_is_epoch(&ncf->ncf_cb_mtime))
-				args.stat.mtime = ncf->ncf_cb_mtime;
 		}
 		args.change_attr = ncf->ncf_initial_cinfo;
-
-		if (!timespec64_is_epoch(&ncf->ncf_cb_atime))
-			args.stat.atime = ncf->ncf_cb_atime;
-
 		nfsd4_put_leased_deleg(dp);
 	} else {
 		args.change_attr = nfsd4_change_attribute(&args.stat);

-- 
2.56.1

