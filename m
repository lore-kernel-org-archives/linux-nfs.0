Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913167;
	b=kZ+EBWDNjLTvW78TweCrsgzxM3nQ+EnrTn8iJjLs+ZdyWDiKJvxEKUEIf+8V5gd82axC
	 deRvOiGMOyKK7Cfr3JvDMCFfRgS9/lsYk5BNA2Q8628zmBjNW9B6gRqojf058iWU6XCiR
	 9T5mizsZ7as0KiRgwMB9PobdURpXvwW12+5ZVuVwwdrrc4pv+eBJp5S6fb3bAEHy/wmOP
	 g5YkxVuLYg84eUqFiaZJOt0pm35JgnldtaecSvUITnksiv7NuPMInYRBhvF94YNUJTTYQ
	 iRxw6sZaTtXWJYsD4Ovftg+D39CUaoXTRiYfUW17vDsjC7rRT9SfJitmeoksI9iZoKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913167;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=47l3sW+lqqDVAosvB+gkcXa5UMlUnMmHAwEGXerMC4g=;
	b=2RTXo3T/5sPFRiE7jYgDduu8t4GoeeqUvf9akJR8uSLcYjwQd5BGpAvlJL+jakeJPtww
	 NeImkQ5YLYqXVv5MsbNzsfAPdTY7fI+LESzcCpILzj/5eHI7h3pu5w9iBFzw9YQaLHL4o
	 4X7Y83IQvxbOm98mSuHLqgQg0b3b6IKQaOmNYt6l0wufIEvWj+5q0pQnXshpNXY7LLxK5
	 5Hf14+UyxL/fBsWlIJsZ8m2mUUYz0X5374dkkBp2ArGmG8nuaDED1JwMuORaLnE0TFZRD
	 68tkazTK5YjjQKOJnZP3QJ1EPOCdWBoeQsIR/kbX+mp1xeZOAt2scg840MXXWHsBZ0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=wxS32Cfx;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=zcp1ofH6;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b="aylX/QbZ";
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Ogzs4ZSk;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95751606A31A;
	Thu, 10 Dec 2026 14:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95751606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=wxS32Cfx;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=zcp1ofH6;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=aylX/QbZ;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Ogzs4ZSk
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id F2A251FAC0;
	Thu, 10 Dec 2026 14:32:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796913164; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=47l3sW+lqqDVAosvB+gkcXa5UMlUnMmHAwEGXerMC4g=;
	b=wxS32Cfxb++i5B5wKwyvNcmmy2lukPGmWs1HOww2Qh66MiqwqYHItGcaT71NAfX26hfi69
	Nd7ZUL5PV5fPk+ixNVX8U0LlSWOBiTcLKefGdR3OLKUVYq0291DHJsOce/3QQEJKjogG4D
	gOFcAlVG2x1uVGi5iOTL6XNAxwTo32Y=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796913164;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=47l3sW+lqqDVAosvB+gkcXa5UMlUnMmHAwEGXerMC4g=;
	b=zcp1ofH6HhMxy9VSiW+h1JUK+1HZeNXtfXAiAe0GCpEIv6ah5qG8bYxrQuMJXFj1stl85F
	JOH+kB8u4oMLtXCQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b="aylX/QbZ";
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=Ogzs4ZSk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796913163; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=47l3sW+lqqDVAosvB+gkcXa5UMlUnMmHAwEGXerMC4g=;
	b=aylX/QbZceRTGm6Md8RP586Y0tuNi2GlBjoPvfaNqTUZO919fVn1gzbS5hyrBXe8fGNO3c
	SC9CAIbrxcBGXI4cW0jZQpCuZpYOHEtbNMSgDpFc0H8knZOWTiUN7f+uXUbzD1iCOYol8e
	kDSB2zuvt64y0t0YDuXshmBRrPoNDTo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796913163;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=47l3sW+lqqDVAosvB+gkcXa5UMlUnMmHAwEGXerMC4g=;
	b=Ogzs4ZSk2KCzzsaLbllrC68nf6ZcJ3IU97wlYdBPgEH1qrwZdb1OPZQUUeLsj6TE19ZjgR
	A3z1O7xXZvLsVfAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A8DB613682;
	Thu, 10 Dec 2026 14:32:42 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id xepAHwq4GmshdgAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 10 Dec 2026 14:32:42 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 316B2CA0D8; Thu, 10 Dec 2026 15:32:42 +0100 (CET)
Date: Thu, 10 Dec 2026 15:32:42 +0100
From: Jan Kara <jack@suse.cz>
To: Mike Snitzer <snitzer@kernel.org>
Cc: Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
	linux-mm@kvack.org, Christian Brauner <brauner@kernel.org>, 
	linux-fsdevel@vger.kernel.org, Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
	Christoph Hellwig <hch@lst.de>, linux-nfs@vger.kernel.org
Subject: Re: [PATCH 4/5] fs: let a DONTCACHE writer that syncs the range
 itself skip the kick
Message-ID: <tu32a3dokqru22jiktqtpofmntb7btzq46p6pphtqgsozcmfyn@fayqaujkwuvi>
References: <20261208040551.94273-1-snitzer@kernel.org>
 <20261208040551.94273-5-snitzer@kernel.org>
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
In-Reply-To: <20261208040551.94273-5-snitzer@kernel.org>
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:dkim,suse.cz:email,suse.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	MISSING_XM_UA(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_THREE(0.00)[3];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[10];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.cz:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.01
X-Spam-Level: 
X-Rspamd-Queue-Id: F2A251FAC0
X-Spam-Flag: NO

On Mon 07-12-26 23:05:45, Mike Snitzer wrote:
> generic_write_sync() kicks DONTCACHE writeback after every
> IOCB_DONTCACHE write that is not IOCB_DSYNC.  Some callers sync once,
> after writing several segments.  NFSD does this for a WRITE that the
> client sends as FILE_SYNC or DATA_SYNC.  NFSD splits such a WRITE into a
> direct middle and buffered DONTCACHE start and end segments.  It takes
> IOCB_DSYNC off each segment and runs one vfs_fsync_range() over the
> whole WRITE.  Each buffered segment then kicks writeback for folios that
> the caller's own sync is about to write.
> 
> Add IOCB_DONTCACHE_NOKICK.  The caller sets it with IOCB_DONTCACHE when
> it writes the range back itself.  generic_write_sync() then does not
> kick DONTCACHE writeback for that write.  Nothing else changes: the
> folios are marked as before, and the caller's sync drops them.  NFSD
> sets it in a later commit.
> 
> Signed-off-by: Mike Snitzer <snitzer@kernel.org>

Looks simple enough. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  include/linux/fs.h | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/include/linux/fs.h b/include/linux/fs.h
> index 016eeea5da5bf..62a1a9859c2a1 100644
> --- a/include/linux/fs.h
> +++ b/include/linux/fs.h
> @@ -358,6 +358,8 @@ struct readahead_control;
>  /* kiocb is a read or write operation submitted by fs/aio.c. */
>  #define IOCB_AIO_RW		(1 << 22)
>  #define IOCB_HAS_METADATA	(1 << 23)
> +/* With IOCB_DONTCACHE: the caller writes the range back itself, no kick */
> +#define IOCB_DONTCACHE_NOKICK	(1 << 24)
>  
>  /* for use in trace events */
>  #define TRACE_IOCB_STRINGS \
> @@ -375,7 +377,8 @@ struct readahead_control;
>  	{ IOCB_NOIO,		"NOIO" }, \
>  	{ IOCB_ALLOC_CACHE,	"ALLOC_CACHE" }, \
>  	{ IOCB_AIO_RW,		"AIO_RW" }, \
> -	{ IOCB_HAS_METADATA,	"AIO_HAS_METADATA" }
> +	{ IOCB_HAS_METADATA,	"AIO_HAS_METADATA" }, \
> +	{ IOCB_DONTCACHE_NOKICK, "DONTCACHE_NOKICK" }
>  
>  struct kiocb {
>  	struct file		*ki_filp;
> @@ -2702,7 +2705,8 @@ static inline ssize_t generic_write_sync(struct kiocb *iocb, ssize_t count)
>  				(iocb->ki_flags & IOCB_SYNC) ? 0 : 1);
>  		if (ret)
>  			return ret;
> -	} else if (iocb->ki_flags & IOCB_DONTCACHE) {
> +	} else if ((iocb->ki_flags & (IOCB_DONTCACHE | IOCB_DONTCACHE_NOKICK)) ==
> +		   IOCB_DONTCACHE) {
>  		filemap_dontcache_kick_writeback(iocb->ki_filp->f_mapping);
>  	}
>  
> -- 
> 2.52.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
