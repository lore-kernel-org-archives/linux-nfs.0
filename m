Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435019;
	b=vd4vDTgrlCd10qpgX+k/9WXAUfKBq5JRJMHpTDR0CYqtLt6Bfxr1gN2smP3ioT07ikIS
	 8bd37meyhIadDUWzq7CPw+FV2bqTPPxIA1D6pTooFJ9AXBOXVD4qMGMecgfy+k5fndniP
	 zFagpZ3J70q/oiEvz38dhn4BQSdb6xD0TOc2hK3O7xYju46wASw21Lx8XguWJFTS7lvir
	 LVBUG6rrDQWsDdkV/QYfdnwxLp80zD+/UhQp5VLe+a2j9Zq3cHVtweDt56+TFa81VVvx3
	 i/R/zEYyY1H+QCFqlZrLkM/fhnq061q1kSHWwTgae6OkvpPwtrbn4qrc8Hl4G3iQlUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435019;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=OAPjMpVbmmRZxVyjotaEK3CkSy9SLIBW0dPHvafM1OY=;
	b=vHg4SXnFD9LYX/Z4+dMWC/Q/nAQ+ksOV1XwKgPXVLjP6kdhaSxMQc/vqQZFiKV4to0Px
	 zqLSXxScbCQTI8qcNc2dXhhAjL+PkVZZH0A1L2V/2CuJK+aJ1Pvd2kMdkj4kNRLmk2PiH
	 Mg17DRzXgNaKSMZgCbJv+sx4/DLsTVozi8kE9LcJEuaW84dJhGaYhyTDPALBXdQJFwnMA
	 hlC54zfLeHW3i8yg1IBU+sC2AaYi6B6VaWHnyAvqWMy/Di9PNr4MW31kRMIcof9daxqIl
	 8KP0SgillXkhYD3lMiqufnmrcuEevBWfNB3OneWFndKX6KBFzUjQigiq4ZhD06C2PEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=2PiF3BZK;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9DFLM4c8;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=2PiF3BZK;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9DFLM4c8;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0FE606A327;
	Wed, 16 Dec 2026 15:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E0FE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=2PiF3BZK;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9DFLM4c8;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=2PiF3BZK;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9DFLM4c8
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 6DE6322593;
	Wed, 16 Dec 2026 15:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797435016; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OAPjMpVbmmRZxVyjotaEK3CkSy9SLIBW0dPHvafM1OY=;
	b=2PiF3BZK+toRR1KH/RPS5yLr3ttug+wY7jNda2AVP995d1XtZkKAsEyNjUAvNfMHiTdtDg
	0ut/v3uoc6uBes5KiVq0xnJkZ3mnPkijDx9yRGnFLb3HHiOD3H3h5pZRYkVAOh+1VRecAv
	wuCKNy8Ieaywn+W1qdrC7DhZRg+ksEg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797435016;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OAPjMpVbmmRZxVyjotaEK3CkSy9SLIBW0dPHvafM1OY=;
	b=9DFLM4c87zx42H9fjtK//2uGaYTkk/pce+whUywR79mB4hCLtvHuJ83cGLPyBRaO/lbZg2
	ISlr5i2xKfUTVoDw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=2PiF3BZK;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=9DFLM4c8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797435016; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OAPjMpVbmmRZxVyjotaEK3CkSy9SLIBW0dPHvafM1OY=;
	b=2PiF3BZK+toRR1KH/RPS5yLr3ttug+wY7jNda2AVP995d1XtZkKAsEyNjUAvNfMHiTdtDg
	0ut/v3uoc6uBes5KiVq0xnJkZ3mnPkijDx9yRGnFLb3HHiOD3H3h5pZRYkVAOh+1VRecAv
	wuCKNy8Ieaywn+W1qdrC7DhZRg+ksEg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797435016;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=OAPjMpVbmmRZxVyjotaEK3CkSy9SLIBW0dPHvafM1OY=;
	b=9DFLM4c87zx42H9fjtK//2uGaYTkk/pce+whUywR79mB4hCLtvHuJ83cGLPyBRaO/lbZg2
	ISlr5i2xKfUTVoDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 504AB13408;
	Wed, 16 Dec 2026 15:30:15 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 87meEoeuIms5YwAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 16 Dec 2026 15:30:15 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id EC8D513D9D0; Wed, 16 Dec 2026 16:30:14 +0100 (CET)
Date: Wed, 16 Dec 2026 16:30:14 +0100
From: Jan Kara <jack@suse.cz>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Christoph Hellwig <hch@lst.de>, 
	Jan Kara <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Amir Goldstein <amir73il@gmail.com>, Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, 
	linux-nfs@vger.kernel.org, linux-block@vger.kernel.org, linux-mm@kvack.org, 
	Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH 2/6] nfs: don't use FMODE_EXEC
Message-ID: <b6vouxlllbg3ggmqymcjtza3u73pdarj3iycdpaatuivydmf4c@22mnwq5c3rkg>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
 <20261214-work-fmode-cleanups-v1-2-5ca8e0129dc6@kernel.org>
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
In-Reply-To: <20261214-work-fmode-cleanups-v1-2-5ca8e0129dc6@kernel.org>
X-Rspamd-Queue-Id: 6DE6322593
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	ARC_NA(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	RCPT_COUNT_TWELVE(0.00)[12];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,lst.de,suse.cz,zeniv.linux.org.uk,gmail.com,kernel.org,kvack.org,linux-foundation.org];
	TO_DN_SOME(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[suse.cz:dkim];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,suse.cz:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email]
X-Spam-Level: 
X-Spam-Score: -13.01

On Mon 14-12-26 23:56:06, Christian Brauner wrote:
> FMODE_EXEC is never set in file->f_mode. The only place the bit is ever
> raised is in the open flags as __FMODE_EXEC. NFS copies it from the open
> flags into nfs_open_context->mode and tests it there. So NFS is the only
> user of FMODE_EXEC as an fmode_t value and we can't reuse the bit for
> something else as long as it does that.
> 
> Add NFS_FMODE_EXEC for nfs_open_context->mode. It uses the same value as
> FMODE_EXEC so nothing changes. That includes the trace output. The trace
> events that print nfs_open_context->mode use a new NFS specific helper
> that knows about NFS_FMODE_EXEC and the generic helper doesn't print the
> exec bit anymore as it's never set in f_mode.
> 
> No functional changes.
> 
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
...
> --- a/include/linux/nfs_fs.h
> +++ b/include/linux/nfs_fs.h
> @@ -103,6 +103,8 @@ struct nfs_open_context {
>  	struct rpc_cred __rcu *ll_cred;	/* low-level cred - use to check for expiry */
>  	struct nfs4_state *state;
>  	fmode_t mode;
> +/* Opened by execve(); private to NFS, never set in file->f_mode */
> +#define NFS_FMODE_EXEC		((__force fmode_t)(1 << 5))

What if we just used __FMODE_EXEC here? Because that's what fs/exec.c uses
and what we have to match... Otherwise the patch looks good so feel free to
add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
