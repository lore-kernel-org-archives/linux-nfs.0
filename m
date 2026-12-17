Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542974;
	b=zDCWdgEc1ZOL+vnkDeM7/EfkGiZAH0VmqSKcAS2w2zPdrp8UpoAuDKp8PZOd8tFGRIXD
	 IXANHTtPska4MsUwSKTXNGQH9ZyRMOYNJhizVh2IMITSgwHVkx7JkB3XkiTuuehdR8x9V
	 RXhsSpm593/hV5urF3txlOdWQOCbxKSRSKnEwNDGkOFlaT14y27yR6I67yxDMZigTY6Qf
	 7jNAbe8d5+dbw8bvlM11/pWnZADnh3gQ5FiusGUYDjtecz9cDUbPTDXp1+FyTN8ib5zNw
	 Dm7NulNdQ0wr6X89h8I1BmGwU3pgrt3RhYEIZuuKwFbLngcOCaDaj+2HeXKWMNhr3Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542974;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=Ci/2JKRx4n0RiC3ZufK1b3f7K0qZcly5NlcDvX67Dug=;
	b=nYeVNlwag4jNHBN5cKairIo1srdhyKUubUp1J+Oq5xsciwwOwB0T8l/+PZz3o+W560U3
	 wCyok7cmQ6viXMT9j5RTwyGjDpsGd2k24fbpWEUyhlX1VwUZ9tLbpFGDYNJXQvSMKx3EV
	 nkcQgrSskPy+qT3ky3B0m22+P/DxLbL9CTJJ96CiWKvAb12nHn+TW0V62yVYRlk83DCe0
	 yO5h555mLnx8eOA94IGXpV3iqm06XQeVar3yKh11sStNG/UPKV3FNIILpCQecyJfU/g0K
	 oWUgDnT2FTNhC5SBQWgwPyvsHqICA+HDADSLWrFFC6QWUM9awJVnrJeCzKv4T/IvX0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GypnJgSk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32154606A31D
	for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 21:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GypnJgSk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CE5F1F000DB;
	Thu, 17 Dec 2026 21:29:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797542973;
	bh=Ci/2JKRx4n0RiC3ZufK1b3f7K0qZcly5NlcDvX67Dug=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=GypnJgSkuc8IjNgyxngdVytP4utiwNzUxMNLJBJXpJFjktZDfxdX1SGk+xZIHU7F5
	 YnUglDH63w9hVb8wG0vxDRD18L8Bs53WaSGiCRGjzA3PdWeAjK7x/Od5xoEab+C7FL
	 rnhCSx0ZFdHnfh0Polp3hqxPOVYVOvEbZN6M2GIOWRPlynLk0Y63AhRWiIlWHLA2Ek
	 hUOoSUcaFlslGckm5S5nHMQoXEVAZcAPFY56l12Gb926luMXf8dqgFFc4uwHe4cKZ4
	 3RjMJ3VD4BeDFK+QKtn08r7M3T4Cy4vC+66WZthrcc5iekwppslC1M7okTna5L0koH
	 8XyNOgrVN6z3w==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id D9DE0F40069;
	Thu, 17 Dec 2026 16:29:32 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Thu, 17 Dec 2026 16:29:32 -0500
X-ME-Sender: <xms:PFQkayQBm03OnyMyDzL6POTSC5Me5tkAgLu7i8ru3LraJ_XKbNRWYA>
    <xme:PFQkaymoxG4Ba2Fmc-CSP0Lf0Uo_-eAh0IlBmo4L82idZQmVKsSCqPm4qUqd5K1me
    appG6usiomplkrbuq-1-buOG5lZxP3nBPVOtmPUc-9qUClxJwuewMl4>
X-ME-Proxy-Cause: dmFkZTGKDiriJxiHIDN+rKyNKAq7+QXbxq/vHHE/sXH3rpeODCLITenolJiNkIAT2qOX6E
    dMU5cTTK7K5CsoHwzq1mRaJHHyXmpLgniYfiD5No+ZxJzZhYWqJGUbpEVzJkndL3LDJvZj
    WWfn0UBqkkesFJTwO+V4D+cTG2HfzBh9+D+xws61ryriFgBa8i3EHMVQg/IvMg904IMrLu
    kLvSNS3Hz/txcvh8W3qSVmatwKmodZBnA0MZ673ka/9JdanzJScQuKDpkiT4v4rc6TvOBE
    xddaQ+OvhbBM6ZD4t41xOSnVKVGY3t/DJ2xIKiN7TRmWoI/RlbU7z+8r6YXBem2TMVkTjY
    Ffa5Ifniuc56fEAIslOy5rbwKGe7eQctTOEj3MZzo4ZoKz3t6X5xnlqABDySouCCXrdtws
    rmoWVv+tX5N0IvZ+hkkYEJwU6QFYjgWNIRg5s5hWcmBMR90HlcneOh72FtkIQZa6Fw1u+5
    rc027EyNdJxap9MUt7TxLGSFmVCZqVlKrFQds4uiYcnPhB4JJelmqiCok5ouYAyOWdwAJS
    iFCu4kWeb6lFGLDJwZnUIS4DK0v5kslXK5AAZpTp8GXvyD0w7scVYdvHmTlTniMq1TOyom
    +qe/pmASjVJN1qJafDuU6wakQeAyzmfQm6s3AwtWeNwOpBLqUu8SsHnCrTYA
X-ME-Proxy: <xmx:PFQka9Qim6flxF1dxPxUT4W6HrAjLd8IhVqupELN8nzI8NrJ_Byf4Q>
    <xmx:PFQkayxKgJLGUV9_zIt6Kq5wvWkgZOlwR7Q90xc3cCdhTQX6G0A9lw>
    <xmx:PFQka1Btlq5Z3jUsCF0Y4hjF60HhLFztLZ0pID4lyHkDNFzbm2aPfw>
    <xmx:PFQka2FLttTRi2SPwYgsPrHBJsy7NOCVF7kgLDbGhgdlPTDKARXbVw>
    <xmx:PFQka0MT4Xug4o99CVn7cFqi9Pzf6Tp6UmUAGbnADUJjjUgWPupKCenf>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id B060D780070; Thu, 17 Dec 2026 16:29:32 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A76Lf7sXhiFN
Date: Thu, 17 Dec 2026 16:29:12 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Mike Snitzer" <snitzer@kernel.org>, stable@vger.kernel.org
Cc: linux-nfs@vger.kernel.org, "Jeff Layton" <jlayton@kernel.org>,
 NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>
Message-Id: <0dc3f2f3-5cac-4c06-a080-1355c3ef2fd1@app.fastmail.com>
In-Reply-To: <20261217204309.93718-1-snitzer@kernel.org>
References: <20261217204309.93718-1-snitzer@kernel.org>
Subject: Re: [PATCH 6.6.y 6.12.y 6.18.y] NFSD: Fix a dentry reference leak in
 nfsd_unlink()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Thu, Dec 17, 2026, at 3:43 PM, Mike Snitzer wrote:
> nfsd_unlink() looks up the entry to be removed, then collects the
> parent directory's pre-operation attributes. When fh_fill_pre_attrs()
> fails, the error path unlocks the directory but never drops the
> reference that the lookup took on the entry.
>
> fh_fill_pre_attrs() fails when getattr on the directory fails, for
> instance with -EIO once the underlying filesystem has shut down. Each
> REMOVE of an existing name then leaks a reference to that name's
> dentry. The leaked reference pins no mount, so the exported
> filesystem can still be unmounted, and generic_shutdown_super() then
> finds the dentry in use (the last line only with
> CONFIG_BUG_ON_DATA_CORRUPTION):
>
>   BUG: Dentry ... still in use (1) [unmount of xfs dm-1]
>   VFS: Busy inodes after unmount of dm-1 (xfs)
>   kernel BUG at fs/super.c:647!
>
> Drop the reference before taking the error path.
>
> Upstream, commit bd6ede8a06e8 ("VFS/nfsd/cachefiles/ovl: introduce
> start_removing() and end_removing()") removed this leak as part of a
> larger rework that is not suitable for stable kernels.
>
> Fixes: a332018a91c4 ("nfsd: handle failure to collect pre/post-op attrs 
> more sanely")
> Cc: stable@vger.kernel.org # v6.6+

Since you are sending this patch to stable@ already, the Cc: tag
is unnecessary -- and what's more this patch will cause a double
dput() if applied to v7.3. So the three LTS kernels targeted in
the Subject: seem good enough.

Reviewed-by: Chuck Lever <cel@kernel.org>


> Signed-off-by: Mike Snitzer <snitzer@kernel.org>
> ---
> This is a stable-only fix: there is no upstream commit to backport.
> Mainline does not have the leak since v6.19, where commit bd6ede8a06e8
> ("VFS/nfsd/cachefiles/ovl: introduce start_removing() and
> end_removing()") reworked nfsd_unlink() so that its error path ends in
> end_removing(), which drops the dentry.  That rework belongs to a VFS
> directory-locking series and is not suitable for stable.
>
> The same patch applies as is to 6.6.y, 6.12.y and 6.18.y (checked with
> git apply on v6.6.165, v6.12.122 and v6.18.68), and fs/nfsd/vfs.o builds
> with W=1 and CONFIG_WERROR on all three.
>
> Reproducer: export an XFS over NFS, look up a file in it from the
> client, shut the XFS down ("xfs_io -x -c shutdown"), remove the file
> from the client (the REMOVE fails with EIO), then unmount the XFS on
> the server.  On a 6.12-based kernel without this patch, the unmount
> reported the dentry still in use and hit the BUG above.  With the
> patch, REMOVE and RMDIR both left their dentries unreferenced over
> NFSv3 and NFSv4.2, and the unmount was clean.
>
>  fs/nfsd/vfs.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/fs/nfsd/vfs.c b/fs/nfsd/vfs.c
> index 29f80b665267a..0ae9e6925037d 100644
> --- a/fs/nfsd/vfs.c
> +++ b/fs/nfsd/vfs.c
> @@ -1997,8 +1997,10 @@ nfsd_unlink(struct svc_rqst *rqstp, struct 
> svc_fh *fhp, int type,
>  	}
>  	rinode = d_inode(rdentry);
>  	err = fh_fill_pre_attrs(fhp);
> -	if (err != nfs_ok)
> +	if (err != nfs_ok) {
> +		dput(rdentry);
>  		goto out_unlock;
> +	}
> 
>  	ihold(rinode);
>  	if (!type)
> -- 
> 2.52.0

-- 
Chuck Lever
