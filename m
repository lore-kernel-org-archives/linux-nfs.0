Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433914;
	b=4VY3n17x0LZdAd9ivj+BI7UGxPjqBJgWD9XWpHtIZKKqqECvSnMqdp/HYpdD8ebChoQu
	 0SX0SYKpLqavxswfd+tFM2OAPlFILEKKyvT2jno2lqYcPxUFHZ7ksV89Z6ers9IKslsFQ
	 2tqQgX01Dnv866zgrVPkzcSKtC6P7Pdb07ZLUh512aJjIFFs3FTg1HbbFnTEmZfdy2Fex
	 OJXjDFSHvrR487Cm0YLiDBC7jdLEcDg1vfRhrQ2hCoWjb7w9CceF1FZ45nb69dzYiRxg6
	 lONztwbzKyRH07YNtGWbDJMIXxkhUoLcj1MFqwULm1BlSyqRtiXZi8t6PuqgnHH2chA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433914;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=KH5aqhv+udzh7jyEsVLu5xHfWDIXi05sCTRkJCRDZMY=;
	b=elKS3mqDvlzffFWxfjgCS0R+QQ6BgwgevREa5k9iXY6eT9W0MBeL35t0TfDyGFnu08Yw
	 ejCcYc5XJZRTFgKEjLKo+qirXjA4OpVEsrbGHvVG1jUu5OlRCxMLsqzhO5Wgt/T8yp+Am
	 BltjmTPQFyubko/5YjqgbQHe6zVifVeH7nxjmlu9L0JVHGcrGq5yAhyQf3TN9xLb/xqrP
	 muR6ZqDA0AeG+usA1T037uujMd51fo/vCOa5Hg/krYAZ0ILkzi9Bt/rWuuMJTHuY9HppY
	 MwWprKpj/MlxBKYJtx7Ebdv7vUxoWulyztGnkCahLOu37KqjjXVLhPx00OcA9u8/Qjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=kBRRkkc8;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=bjoaRii9;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=tDZyWbDm;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="FZg/4knV";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F0D606A327;
	Wed, 16 Dec 2026 15:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8F0D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=kBRRkkc8;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=bjoaRii9;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=tDZyWbDm;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FZg/4knV
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 1B17B22BED;
	Wed, 16 Dec 2026 15:11:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797433910; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KH5aqhv+udzh7jyEsVLu5xHfWDIXi05sCTRkJCRDZMY=;
	b=kBRRkkc8m0q7wTWN0LyQ6LUh9q2bKBtIId2Q5R/Q9sJUnFvuULVI+R8tjkS9c6X1evgNFS
	XsXs8CQ8ejP7E/+Bt0C83COm8ZYnD3tqDNc34IxnLAt3GZ/jzZXNtwWRxD/tO3KLYiSsu5
	R7Vbi+7Hag1uLw+vRYPdeUxt/KVEpnU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797433910;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KH5aqhv+udzh7jyEsVLu5xHfWDIXi05sCTRkJCRDZMY=;
	b=bjoaRii98IjxddusXAS4sCO8x7hTY0qGGXtu/YiBMjSTdF3r+hhR5OVgOL+fHDp+8IuJlF
	0tlXU30kykBXiTCQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=tDZyWbDm;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b="FZg/4knV"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797433909; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KH5aqhv+udzh7jyEsVLu5xHfWDIXi05sCTRkJCRDZMY=;
	b=tDZyWbDmsw415i5lVnSRSTZfj8fafKTILmN760KhzatF/rnZSb3N2DIYq+sPR8PnzOALm2
	lgxWycgzl9C1mqXffF9IIE99LVMJ4/CHOamTU2Y+D/FxtOEJ/u/5uDdRDx3qOpCN+SWoE6
	LIR6QHSqfXfZSDqzzv7n9vRROLqRg2M=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797433909;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KH5aqhv+udzh7jyEsVLu5xHfWDIXi05sCTRkJCRDZMY=;
	b=FZg/4knV1LnwJsKK0eU/H786xuF5lTtzFeKAYxaDy2/oTsJO5NypwLsUQu3hq6aFp9/Gc/
	gjei5nth6NSPQvDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7E75813408;
	Wed, 16 Dec 2026 15:11:47 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id b23fHTOqImviUAAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 16 Dec 2026 15:11:47 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 2C3F813D9C1; Wed, 16 Dec 2026 16:11:47 +0100 (CET)
Date: Wed, 16 Dec 2026 16:11:47 +0100
From: Jan Kara <jack@suse.cz>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Christoph Hellwig <hch@lst.de>, 
	Jan Kara <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Amir Goldstein <amir73il@gmail.com>, Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, 
	linux-nfs@vger.kernel.org, linux-block@vger.kernel.org, linux-mm@kvack.org, 
	Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH 5/6] docs/vfs: document where flags of an open file go
Message-ID: <v36yubiv5jvnlddhqyh27awdl4eppiaa7eecfrohlrzhvxtvww@z2kf3etipxto>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
 <20261214-work-fmode-cleanups-v1-5-5ca8e0129dc6@kernel.org>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-work-fmode-cleanups-v1-5-5ca8e0129dc6@kernel.org>
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_COUNT_THREE(0.00)[3];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[12];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	MISSING_XM_UA(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,lst.de,suse.cz,zeniv.linux.org.uk,gmail.com,kernel.org,kvack.org,linux-foundation.org];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:dkim,suse.cz:email,suse.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 1B17B22BED
X-Spam-Flag: NO

On Mon 14-12-26 23:56:09, Christian Brauner wrote:
> We keep getting requests for new FMODE_* bits for flags that have a
> better home. Let's document where a new flag for an open file should go
> so that FOP_* flags, internal open flags, inode and mapping flags and
> private_data are considered first.
> 
> The examples are the requests we got this year: keeping the mappings
> of a file out of the reverse mapping, telling ->atomic_open() about the
> intent of an open, marking files that support dma-buf I/O, and the
> directory EOF handling that ended up as FOP_DIR_EOF.
> 
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Two formulation changes below.

> diff --git a/Documentation/filesystems/vfs.rst b/Documentation/filesystems/vfs.rst
> index 9ab182dbbd73..5c5df3e74cd6 100644
> --- a/Documentation/filesystems/vfs.rst
> +++ b/Documentation/filesystems/vfs.rst
> @@ -1201,6 +1201,54 @@ in the filesystem eventually ends up calling the device driver open()
>  method.
>  
>  
> +Flags of an open file
> +---------------------
> +
> +There are several places to keep a flag for an open file and they serve
> +different purposes.  ``f_mode`` is a single 32 bit field that the VFS
> +tests in hot paths and we're short of FMODE_* bits.  So before adding a
> +new one go through these questions in order:
> +
> +1. Is the flag the same for every file that uses a given struct
> +   file_operations?  Then it belongs in ``fop_flags`` as a FOP_* flag.
> +   For example, FOP_DIR_EOF tells the VFS that a directory can be
> +   parked at a fixed position once it was read to its end.  Whether a
> +   file supports a feature at all can also be expressed by the
> +   presence of a method, the way ``->init_dma_buf_io_ctx()`` does for
> +   dma-buf I/O.  Anything that can change after the file was opened
> +   (O_DIRECT, the layout of the file, ...) has to be checked for each
> +   I/O anyway.
> +
> +2. Is the flag only needed while the file is opened, e.g., to tell
					     ^^^ "is being opened" to
stress this means "during the time of open(2)".

> +   ``->atomic_open()`` about the intent of the open?  Then pass it down
> +   with the open as a kernel internal open flag like __O_REGULAR and
> +   don't keep it around for the lifetime of the file.  The internal
> +   open flags share their bits with the O_* flags of all architectures
> +   so we're short of them as well.
> +
> +3. Is the flag a property of the inode or of the mapping rather than of
> +   the open file?  Then it belongs in the inode flags or in the flags
> +   of the address_space.  For example, keeping the mappings of a file
> +   out of the reverse mapping is a property of the mapping no matter
> +   which file it was opened through.
> +
> +4. Is the flag private to the code that provides the file operations?
> +   Then keep it in ``private_data``.
> +
> +5. Is the flag per open file and set or tested by the VFS?  Only then
> +   does it belong in ``f_mode``.
> +
> +That leaves flags that are per open file and passed between other
> +subsystems without the VFS ever looking at them, e.g., set by a
> +filesystem and tested by io_uring.  None of the above fits those.
> +Bring them up on linux-fsdevel before taking an FMODE_* bit for them.
> +
> +Flags that aren't open flags never go into ``f_flags``.  fcntl(F_GETFL)
                     ^^^ maybe "open(2)" to stress you mean flags of that
syscall?

> +returns ``f_flags`` to userspace, the values of the O_* flags are uapi
> +and differ between architectures, and fcntl(F_SETFL) changes some of
> +the bits.
> +
> +

Otherwise this looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
