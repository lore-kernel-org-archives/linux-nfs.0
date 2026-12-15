Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322126;
	b=KEedI74aiX5byVnchrCgBgGR6U243GmtVUiC6R6vg9wgqXrjycoJLpPS2hQQ7FfEkYzx
	 izuZ7hgcqZ0sw8f6IKsHzLUkls9bbxM6ekwT0Nz2c5uNNxMUfMZ/suTILqCi3nm4vFfrj
	 119TL0CW+0kTgiL9vV3xw11Ytx8ZOoR+L2x/A0XqwsE/V87xb10lm9qMhufaP0LIpY+yl
	 IVkaNDE4DZcbuqDyfvlmd6+CCR0rxqqy2VEVnvATD5H/VaAyehueNE8xH12m374ThgQIu
	 poSSYQOA8DBi0L8ZH4GNtEgqHM2w/jqmWVJQNYmHeooqcXd9wSwaBYfcLMCrVZUXg6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322126;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=2lukJKDOFyI6/N9QtaL/5gleU6iNE4LO/TSQr5WQFao=;
	b=l5ZTXeq1GaHTrGJm/8RYiM6jnmo0t9vpF7pFyWw4p6JorFxpgBAdaxBCWuRixs7AxS9R
	 TmbjlM5klYpIZ0WqbdysxiNveupmcX/TDjqyilhxyHpmm/Loex5fBeZVD5RsTf2nLxzHq
	 yQDfcsclBqwSSWLUNklvrYC8/3mfcauJK5nwUHuNUzvkSMXpekJ1jZLFXJ8IpkEER7Zx5
	 tvlGG8SyMX2A7WNlN2NURHfihQ+evBGcTk/w/MTWbdcgD4vvPeVim4xaWBvA5p6iWFhAo
	 H6f7dLNvfD90lnkZj8sTW1otYQgXOwOs4pcbzjUmUo0aHgMUnoWKdXkCRqdCkGmBMfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7243606A31D;
	Tue, 15 Dec 2026 08:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7243606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 7089668D13; Tue, 15 Dec 2026 09:08:42 +0100 (CET)
Date: Tue, 15 Dec 2026 09:08:42 +0100
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
	Jan Kara <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>,
	Amir Goldstein <amir73il@gmail.com>,
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>,
	linux-nfs@vger.kernel.org, linux-block@vger.kernel.org,
	linux-mm@kvack.org, Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH 1/6] fs: update outdated struct file comments
Message-ID: <20261215080842.GB27604@lst.de>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org> <20261214-work-fmode-cleanups-v1-1-5ca8e0129dc6@kernel.org>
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
In-Reply-To: <20261214-work-fmode-cleanups-v1-1-5ca8e0129dc6@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 14, 2026 at 11:56:05PM +0100, Christian Brauner wrote:
>  #ifdef CONFIG_SECURITY
>  	void				*f_security;
>  #endif
> -	/* --- cacheline 2 boundary (128 bytes) --- */
>  	errseq_t			f_wb_err;
>  	errseq_t			f_sb_err;
> +	/* --- cacheline 2 boundary (128 bytes) --- */
>  #ifdef CONFIG_EPOLL
>  	struct hlist_head		*f_ep;
>  #endif
> @@ -1296,7 +1298,7 @@ struct file {
>  		freeptr_t		f_freeptr;
>  	};
>  	file_ref_t			f_ref;
> -	/* --- cacheline 3 boundary (192 bytes) --- */
> +	/* --- 176 bytes, 16 bytes left before cacheline 3 (192 bytes) --- */

I don't think these comments are useful at all.  The layout highly
depends on the kernel config.

