Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434150;
	b=hGnPPjanDPza3CRfLemXDAqAyg8nN4WOyrAeW9McooFmu7nJWFiPpgcSmrYT3JokeR8B
	 u09AxBJ/gPzpnouJv+22tBPvwYNpXn+1z4IHz5mYDAOXrkxd7nCgglAg7FylnZY6hRAJq
	 aTh5vRPPqCp4iFwAQxaJ0AmCCbYb/x4Ge6Im6qQXfhhKNzNA2JbvtWAmOswiCex7HH1U8
	 sNhPHGY0tUzHGs96IPN5fIqeePq+AS+9OTbFiti7k8HUXQu1jJI7NwUlrCQEU20cQBlmi
	 QiHsqMdhmgLdCTmZ+bkIW88n0AQQKYeHDiUP8y78aEf9sHFt/Ogc1YzHpkdtqzmZuTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434150;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=vjrFfFbkoZfFVaMB/YUrtPCfU9ksXKynX9imxOLOdlw=;
	b=cyZSn/xrJFCCGUz+UZjeOo20VigFqLtRYI3Tz9eTdyXzZoawz6M6bsIfVX1ey1WCc7S7
	 Uj3B5jfpswB22qp3IgzWZ70UkeD5vwvbpBaMgE7lr9QSsfMRa9rasMzC4o0BFMbbHeWhB
	 UMJC7js1y95j07jCFaBN4uzX2fwOVi950Cl3dprQKPTUiJquWActd3S8twwCvhzk+ZVL/
	 Db0nXFcfMU7dXZgZMOL9ruj0c7RPIoeYiGscq4fo8svMo+X78o4MR1P2flL2fw5hiQP4g
	 V8irsLTamo6ZK5tbdiQP9qv5pbBegeaKB3Ag0ahSiYqiJooNsE0kerEW2aeZIKtl0PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=NcdIl9x4;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FpqplyWc;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=2szUzmy4;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WVaiGnQH;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47906606A320;
	Wed, 16 Dec 2026 15:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47906606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=NcdIl9x4;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FpqplyWc;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=2szUzmy4;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WVaiGnQH
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 2B05C220E1;
	Wed, 16 Dec 2026 15:15:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797434148; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vjrFfFbkoZfFVaMB/YUrtPCfU9ksXKynX9imxOLOdlw=;
	b=NcdIl9x4MXdoIheT1p9KdIoeSWQjnSzOnWgvH2iZoJ4nYuwYt3cpvQkrZ3mz1kuBL1RBhX
	TrcdhtRFdBUtAeHDN5FzQ3kxKfgqDLFPHUqlgZAdPtK2UxaGVbk0Je/Kea5+y5GLhBhq6i
	ZE+XEwj1UPUgnR7Rq2yy8iwE+pwr+8c=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797434148;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vjrFfFbkoZfFVaMB/YUrtPCfU9ksXKynX9imxOLOdlw=;
	b=FpqplyWcOqkwY9diIRmY9lqiQVqLDn3bS13v7I5H4/OJ1FuDnv54144EjfpmrPvJEr3hsn
	NYi7OzLsz+Y+24Cg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797434147; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vjrFfFbkoZfFVaMB/YUrtPCfU9ksXKynX9imxOLOdlw=;
	b=2szUzmy42yuROKgUhblvFm+J9XEOVVsK+YMD4XT2RhgH0xSLGCNWAjESYLalvV5J0NNMUG
	/KmdOpLHv0tJFmTHzOZRllhaD1mUgQ1zG7gxtjv1YDC6z7Zbt5JLII/eA0tOSX+C7ZxHPt
	Xvl73tZAFvFeHBSjGQ1aAOCb1BKMbeU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797434147;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vjrFfFbkoZfFVaMB/YUrtPCfU9ksXKynX9imxOLOdlw=;
	b=WVaiGnQH6aNfZz2Wb/ZKL7Spb+bVSdGmOD4U2CclPmgh1hidFQu2I4VG9wRa0TWp4ujPKO
	sNeMT0pkZCiPmICw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id CB80513408;
	Wed, 16 Dec 2026 15:15:46 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id plkyLyKrIms7VQAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 16 Dec 2026 15:15:46 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 7491F13D9C8; Wed, 16 Dec 2026 16:15:46 +0100 (CET)
Date: Wed, 16 Dec 2026 16:15:46 +0100
From: Jan Kara <jack@suse.cz>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Christoph Hellwig <hch@lst.de>, 
	Jan Kara <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Amir Goldstein <amir73il@gmail.com>, Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, 
	linux-nfs@vger.kernel.org, linux-block@vger.kernel.org, linux-mm@kvack.org, 
	Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH 3/6] fs: free up FMODE_EXEC
Message-ID: <5gjoischotxgtyngl52l7cgpdxhhbsgghhizobd4bs2hwegazm@p6ndk4fkibbg>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
 <20261214-work-fmode-cleanups-v1-3-5ca8e0129dc6@kernel.org>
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
In-Reply-To: <20261214-work-fmode-cleanups-v1-3-5ca8e0129dc6@kernel.org>
X-Spam-Flag: NO
X-Spam-Score: -12.80
X-Spamd-Result: default: False [-12.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.999];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MISSING_XM_UA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[12];
	RCVD_COUNT_THREE(0.00)[3];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,lst.de,suse.cz,zeniv.linux.org.uk,gmail.com,kernel.org,kvack.org,linux-foundation.org];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,imap1.dmz-prg2.suse.org:helo,suse.cz:email]
X-Spam-Level: 

On Mon 14-12-26 23:56:07, Christian Brauner wrote:
> FMODE_EXEC is never set in file->f_mode. OPEN_FMODE() only keeps the
> access mode of the open flags so the bit never makes it from the open
> flags into f_mode. execve() passes it as __FMODE_EXEC in the open flags
> and that's where the LSMs, fsnotify and NFS test for it, in
> file->f_flags.
> 
> Now that NFS doesn't use FMODE_EXEC anymore define __FMODE_EXEC as a
> kernel internal open flag next to __O_REGULAR and free up FMODE_* bit 5.
> __FMODE_EXEC keeps its value so nothing changes for the open flags and
> fcntl_init() still makes sure that it doesn't alias an open flag.
> 
> No functional changes.
> 
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/notify/fanotify/fanotify_user.c |  2 +-
>  include/linux/fcntl.h              | 11 +++++++++++
>  include/linux/fs.h                 |  7 +++----
>  include/uapi/asm-generic/fcntl.h   |  4 ++--
>  security/apparmor/lsm.c            |  2 +-
>  security/tomoyo/tomoyo.c           |  2 +-
>  6 files changed, 19 insertions(+), 9 deletions(-)
> 
> diff --git a/fs/notify/fanotify/fanotify_user.c b/fs/notify/fanotify/fanotify_user.c
> index 63c9759fc3b0..29be75b8660b 100644
> --- a/fs/notify/fanotify/fanotify_user.c
> +++ b/fs/notify/fanotify/fanotify_user.c
> @@ -200,7 +200,7 @@ static void fanotify_perm_watchdog_group_add(struct fsnotify_group *group)
>   *
>   * Internal and external open flags are stored together in field f_flags of
>   * struct file. Only external open flags shall be allowed in event_f_flags.
> - * Internal flags like FMODE_EXEC shall be excluded.
> + * Internal flags like __FMODE_EXEC shall be excluded.
>   */
>  #define	FANOTIFY_INIT_ALL_EVENT_F_BITS				( \
>  		O_ACCMODE	| O_APPEND	| O_NONBLOCK	| \
> diff --git a/include/linux/fcntl.h b/include/linux/fcntl.h
> index 204e16bbe263..ff0c3e04e1b3 100644
> --- a/include/linux/fcntl.h
> +++ b/include/linux/fcntl.h
> @@ -16,6 +16,17 @@
>  /* List of all valid flags for openat2(2)'s how->flags argument. */
>  #define VALID_OPENAT2_FLAGS	(VALID_OPEN_FLAGS | OPENAT2_REGULAR)
>  
> +/*
> + * Kernel-internal open flag for files opened for execution by execve() and
> + * execveat(), including interpreters and AT_EXECVE_CHECK. It propagates
> + * through op->open_flag into f->f_flags where LSMs and fsnotify test it. It
> + * is never set in f->f_mode.
> + *
> + * Bit 5 is not claimed by any O_* flag on any architecture. fcntl_init()
> + * enforces that it never aliases an open-flag bit.
> + */
> +#define __FMODE_EXEC		(1 << 5)
> +
>  /*
>   * Kernel-internal carrier for OPENAT2_REGULAR. The UAPI bit lives in the
>   * upper 32 bits of open_how::flags so open()/openat() cannot encode it.
> diff --git a/include/linux/fs.h b/include/linux/fs.h
> index 352fb2c31471..687c609b0086 100644
> --- a/include/linux/fs.h
> +++ b/include/linux/fs.h
> @@ -115,8 +115,9 @@ typedef int (dio_iodone_t)(struct kiocb *iocb, loff_t offset,
>  #define FMODE_PREAD		((__force fmode_t)(1 << 3))
>  /* file can be accessed using pwrite */
>  #define FMODE_PWRITE		((__force fmode_t)(1 << 4))
> -/* File is opened for execution with sys_execve / sys_uselib */
> -#define FMODE_EXEC		((__force fmode_t)(1 << 5))
> +
> +/* FMODE_* bit 5 */
> +
>  /* File writes are restricted (block device specific) */
>  #define FMODE_WRITE_RESTRICTED	((__force fmode_t)(1 << 6))
>  /* File supports atomic writes */
> @@ -3689,8 +3690,6 @@ ssize_t simple_attr_write_signed(struct file *file, const char __user *buf,
>  
>  int __init list_bdev_fs_names(char *buf, size_t size);
>  
> -#define __FMODE_EXEC		((__force int) FMODE_EXEC)
> -
>  #define ACC_MODE(x) ("\004\002\006\006"[(x)&O_ACCMODE])
>  #define OPEN_FMODE(flag) ((__force fmode_t)((flag + 1) & O_ACCMODE))
>  
> diff --git a/include/uapi/asm-generic/fcntl.h b/include/uapi/asm-generic/fcntl.h
> index 883cfd7de2ef..b716764b2914 100644
> --- a/include/uapi/asm-generic/fcntl.h
> +++ b/include/uapi/asm-generic/fcntl.h
> @@ -5,7 +5,7 @@
>  #include <linux/types.h>
>  
>  /*
> - * FMODE_EXEC is 0x20
> + * __FMODE_EXEC is 0x20
>   * These cannot be used by userspace O_* until internal and external open
>   * flags are split.
>   * -Eric Paris
> @@ -22,7 +22,7 @@
>  /* (1 << 2) must not be used -- it collides with flags on alpha, sparc */
>  /* (1 << 3) must not be used -- it collides with flags on alpha, mips, parisc, sparc */
>  /* (1 << 4) must not be used -- it collides with flags on mips */
> -/* (1 << 5) is free */
> +/* (1 << 5) must not be used -- it is the kernel-internal __FMODE_EXEC */
>  #ifndef O_CREAT
>  #define O_CREAT		(1 << 6)	/* not fcntl */
>  #endif
> diff --git a/security/apparmor/lsm.c b/security/apparmor/lsm.c
> index c5f4abc4eab8..b9c526dcd9af 100644
> --- a/security/apparmor/lsm.c
> +++ b/security/apparmor/lsm.c
> @@ -477,7 +477,7 @@ static int apparmor_file_open(struct file *file)
>  	 * implicit read and executable mmap which are required to
>  	 * actually execute the image.
>  	 *
> -	 * Illogically, FMODE_EXEC is in f_flags, not f_mode.
> +	 * Illogically, __FMODE_EXEC is in f_flags, not f_mode.
>  	 */
>  	if (file->f_flags & __FMODE_EXEC) {
>  		fctx->allow = MAY_EXEC | MAY_READ | AA_EXEC_MMAP;
> diff --git a/security/tomoyo/tomoyo.c b/security/tomoyo/tomoyo.c
> index c66e02ed8ee3..6453669bdd7e 100644
> --- a/security/tomoyo/tomoyo.c
> +++ b/security/tomoyo/tomoyo.c
> @@ -328,7 +328,7 @@ static int tomoyo_file_fcntl(struct file *file, unsigned int cmd,
>  static int tomoyo_file_open(struct file *f)
>  {
>  	/* Don't check read permission here if called from execve(). */
> -	/* Illogically, FMODE_EXEC is in f_flags, not f_mode. */
> +	/* Illogically, __FMODE_EXEC is in f_flags, not f_mode. */
>  	if (f->f_flags & __FMODE_EXEC)
>  		return 0;
>  	return tomoyo_check_open_permission(tomoyo_domain(), &f->f_path,
> 
> -- 
> 2.53.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
