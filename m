Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179956;
	b=hnWk61kObW04/Uex8gL8jAno9mwUjwQFcmgLtAgDPKRtZxby1+oA9VwDOA4t0a7w23Vj
	 zQVXCdzPxs2jUHXOmyCB1PXOfEcd4weXii7VrCKw1JDLYVQT6sShWsghQ/nO683gN2WN9
	 vcVCdascpKS/ukrKola+Nd4Oyijfeho7Yg3D5RxkEKUEfSNEUXx9r2p9nuxzWbkp5zHQr
	 M5LQGdZJs/A1w62tePjD1G4eBLUZB8XWAnuo0Qj5nhkpkJj2zcBmXOf/ZqRpneAYIX/+w
	 o+a1JvkerZCCKffheTxC/UfBgZbrCGVDu5r88yvu9aZzGxGsfLhRIguqil+j0AhCkAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179956;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=Z5xvyg5C8AX/wfWJd/rFbICgd1fzsZTsHmn+Q/cw5bs=;
	b=ekNCl+4SVynM9jBnFVypTKDZZMnpCH1RAykuxS8DMTWSrLgYc1OYo3pDo/PpXf8aD1gO
	 GOBWo5tPlOsDMEJJruWRp15h/CsRmHKB0EUqWoXoVdg/D4B+WL0Y7NMWWjPTeTX21VFIV
	 zUYlgCGOlvttOjQ0+yWstTuhZMw/yJfdKsRE3wn44QWiUcqplsmilFflXCea9AFxCxIFA
	 8iRYv1v42b3Tdv29e6lqkc6vVnOFXy6Pdi4wOyUiLbYjj3kH7KZDzrOQSfVk00jDXxCQ0
	 o+7eviE+sGDgrXlDjt0TwMBfaMjdOi7Mf6s7fsR8SBNMVUQYL0HMDWHKvfXgSaivVRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RXH+mY9d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53154606A31D
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 16:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RXH+mY9d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9381E1F00936;
	Sun, 13 Dec 2026 16:39:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179955;
	bh=Z5xvyg5C8AX/wfWJd/rFbICgd1fzsZTsHmn+Q/cw5bs=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=RXH+mY9d1sS09kWjpyi8N9a+VXK9esjTCJ4avuLAtzLdeivf0fxGxbiF/fA27sEJn
	 zAH5LYbFG0ehlCfJ4LHJTEtHCDZoYNH0RG/IGoqFOF9P9dFEJHcgrUQrSQGixrY1TP
	 kT8fyKwZT3wMFIrwn5LPrQC2U4TBFdc3MLUasrOYgTDTvLTs2thEwJWGwFXemWg1SP
	 9HbuAeIL55fJFNBcpZxcBgOmviscJshmMellN/xjnBv6kzFdWyhUJOWE3JhQoAQnza
	 KnuAai5DG57VNqkrDAF7KBFwTszCqP1PROXv31AHnaa3LCozCWdXWqm+CHXn1hfJ7c
	 TLaFa1U+yh5Wg==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id B2113F40066;
	Sun, 13 Dec 2026 11:39:14 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Sun, 13 Dec 2026 11:39:14 -0500
X-ME-Sender: <xms:Msoea8tCIVRlTPBKScw7MG1Fsj4O0eCNqCrTtRjNEjqRrPQHpsNfiA>
    <xme:Msoea0Sm3izoXzOuv4lHoMA8K8700mvXIIG6d-mMLfz-Nn-ukMD5GgMBrMuUehBEr
    A27fi4rTaCiePBCI7BVXkMiYosRDedheFWQGy3D7Il3mecxZH1BTCOS>
X-ME-Proxy-Cause: dmFkZTF9iqTaJCmrYLJ5MaNqwnBwM5lT+vWdQvmlaTUNFkOn7RCrf4Myr8WrC/+n+odmbO
    wDxk4iH+Yof5j2jVdfyP9ucta6IbXz91BevjX+YE69XQwNhhHZpBwFkMIyIbEG1NRepYAM
    evkUP6Cgqn9y1SFSIW1RqJVXwYY2R147JDgtPlBfmEuBUJHaWeqTB5g+wzzMMmHfYrRE+V
    ZHqi2NAxdynWmY8fClTUZ0pT1867DYP1ERdNiyXp95pPtq0rUz6+qydgHS5snJeYXwdGB9
    A6MR+QF74wOfqalpAdgN4Vh5BLps8P5IcBLu+IIF/TQE7UMSLAiZOKN/GSv8lv7j/Zx2WK
    6hVv1wGV6dvjyctZvbNoTY0ytTmtUpxe4+9ZPrMYivSvAaiBVmbuQD32xnoAr5ZC9NG0UR
    AzD3gVd8e15nTDCqujjDiO63yyyNWkVZiOjE1Bg2g5vJuSaE6kEDiUq1DsH/xMhvUTl0OZ
    zjF8r9bsKniuxPOlVgOKyYInufVuMfqpMm7ynUCsOI20IF1rn6cm4sJhx/Ggvk2q7nTxTJ
    P/VHbaKeXRjhoEERNTmFbEqnHjNFcSHdzZDDRPovt8RVRLTwBGcpdj/TIE1PmyGQrDBuZ6
    KCH01EckJu/qhFfX+rxV3wPCAQ6KVvVzgtynRoKxvYNoagS5exwNBw/35HXA
X-ME-Proxy: <xmx:Msoea4OsHfScnUHnJ41hIDCwTejUmWaeVgGdSqgvFYBzNQYSV_Z4Yw>
    <xmx:Msoea68jHB0AOBHGPf3ZgDLLFtQOOOJV0kkoWeYp0JP8GKo0tGo3JQ>
    <xmx:Msoeaxe8IdcNT9r1ofeHRa62VljWaJJQghSSV_s4UUPXuEdChTMszQ>
    <xmx:MsoeaxygQXJtJuRwgGvhtrudxBHR_EuqG0-blepZvtM5KisryZ5qzQ>
    <xmx:Msoea-IouASAsrm2vw1WbUPyZm3Nuys-vCYFME0bzdQQ60BEU1O2g8ol>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 7FE01780070; Sun, 13 Dec 2026 11:39:14 -0500 (EST)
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
X-ThreadId: ARwa1BAczMSs
Date: Sun, 13 Dec 2026 11:38:54 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: "Jeff Layton" <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
 "Olga Kornievskaia" <okorniev@redhat.com>, "Dai Ngo" <Dai.Ngo@oracle.com>,
 "Tom Talpey" <tom@talpey.com>, linux-nfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <021869a5-8f5a-4a54-a68b-ea3b62334ecc@slotpi15m67>
In-Reply-To: <20261213063053.29611-1-bugs@stellman-greene.com>
References: <20261213063053.29611-1-bugs@stellman-greene.com>
Subject: Re: [PATCH] NFSD: Remove stale default ACL on NFSv4 ACL replacement
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sun, 13 Dec 2026 01:30:53 -0500, Andrew Stellman wrote:
> posix_state_to_acl() returns NULL as the default ACL when a directory's
> NFSv4 ACL has no inheritable ACEs. nfsd_setattr() skips the default ACL
> in this case, leaving the old default ACL on the directory. Return an
> empty default ACL instead, which nfsd_setattr() already treats as a
> request to remove the default ACL. From reading the code, this also
> affects CREATE with an ACL, although that case wasn't tested.

> Fixes: c0cbe70742f4 ("NFSD: add posix ACLs to struct nfsd_attrs")

nfsd_setattr() has treated an empty default ACL as a removal request
only since commit 345c4b7734e8 ("NFSD: Refactor nfsd_setattr()'s ACL
error reporting"), which went into v7.0. Before that commit,
nfsd_setattr() passes na_dpacl straight to set_posix_acl(), and
posix_acl_valid() rejects an ACL with no entries with -EINVAL.

Your Fixes: tag reaches back to v6.0. A backport to 6.1 through 6.18
without 345c4b7734e8 would make every SETATTR of an ACL without
inheritable ACEs on a directory fail with NFS4ERR_INVAL.

Either the commit message should refer to 345c4b7734e8 as a
prerequisite, or use:

  Cc: <stable@vger.kernel.org>  # depends on 345c4b7734e8


> diff --git a/fs/nfsd/nfs4acl.c b/fs/nfsd/nfs4acl.c
> index 94f6ad381ebe..548ada12bd80 100644
> --- a/fs/nfsd/nfs4acl.c
> +++ b/fs/nfsd/nfs4acl.c
> @@ -503,12 +503,15 @@ posix_state_to_acl(struct posix_acl_state *state, unsigned int flags)
>  	int i;
>
>  	/*
> -	 * ACLs with no ACEs are treated differently in the inheritable
> -	 * and effective cases: when there are no inheritable ACEs,
> -	 * calls ->set_acl with a NULL ACL structure.
> +	 * An empty default ACL removes a directory's existing default ACL.
> +	 * A regular file has no default ACL to remove.
>  	 */

NFS4_ACL_DIR is clear for every non-directory that CREATE can make,
not only regular files. The reason to return NULL there is that
nfsd_setattr() rejects any default ACL on a non-directory with
-EINVAL. Something like:

	/*
	 * An empty default ACL tells nfsd_setattr() to remove a
	 * directory's default ACL. nfsd_setattr() rejects any default
	 * ACL on a non-directory, so return NULL there.
	 */


> -	if (!state->valid && (flags & NFS4_ACL_TYPE_DEFAULT))
> -		return NULL;
> +	if (!state->valid && (flags & NFS4_ACL_TYPE_DEFAULT)) {
> +		if (!(flags & NFS4_ACL_DIR))
> +			return NULL;
> +		pacl = posix_acl_alloc(0, GFP_KERNEL);
> +		return pacl ? pacl : ERR_PTR(-ENOMEM);
> +	}

With this change, every SETATTR of an ACL without inheritable ACEs on
a directory asks the exported filesystem to remove the default ACL,
even when the directory does not have one. Most local filesystems
return 0 when the xattr is absent, but some exportable filesystems
do not.

  - overlayfs: for a directory that has not been copied up,
    ovl_set_or_remove_acl() calls vfs_get_acl() on the lower layer,
    which returns -ENODATA. nfserrno() has no mapping for -ENODATA,
    so the client sees NFS4ERR_IO and NFSD fires the "non-standard
    errno" WARN_ONCE.

  - SMB client mounted with POSIX ACLs: cifs_set_acl() returns
    -EOPNOTSUPP for any NULL ACL, so the client sees NFS4ERR_NOTSUPP.

  - FUSE, ceph, orangefs, and a re-exported NFSv3 mount hand the
    removal to a daemon or server, which decides the result.

In the failing cases nfsd_setattr() still applies the access ACL, so
the SETATTR fails after it has changed the directory. Before this
patch, these SETATTRs succeeded.

Would it work to send the empty default ACL only when the directory
has a default ACL, for instance by checking
get_inode_acl(inode, ACL_TYPE_DEFAULT) first? That check could live in
nfsd4_acl_to_attr(), or in the default ACL branch of nfsd_setattr().
In nfsd_setattr() it would also cover a zero-length posix_default_acl
SETATTR, which reaches the same removal path today.


-- 
Chuck Lever
