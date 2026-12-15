Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331517;
	b=AYwUpvr2/EAlP5MHeJB74WBq8jpY4BNV3LFkJryKaYe//QZlhXyrT+PZFJ5Atct1MVCN
	 QhDnSaDn/pKQxvlPQBjK/3Ss9EcA0xXVVZf9ikcQhfzgzFO+2BU8WJmoxOuYpu8gNQcRT
	 X+E7WctEWO2IpBCiuRm5eX+KHXLqundwfbhKJWwIgBFkQA+XH/9LIUX7YIspqRZKxjrPs
	 j0q5h2PiYy0mraB+Tnj7nQdJgWBgKn/HIfjCN/pOeONEv8LPKSAArt7Vx47bVm9kjPjKy
	 VlntdzmvHrBB0CzSxO3pLAl7lThgR0IwLnZ6hJCUZZRrIJqTi/1jg4A8dR2aBeptzFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331517;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=Irc24tuZdeG5U59twjCxsLysav0utzROQUTpaN6wh7s=;
	b=IDBYXwnUWRZ3xe3lGea3jyRIx4aNFtpbdlgClwtLSOVqo6vlGkCHRZq/Kag7betqQTSJ
	 SaWoDh7hZFDCJNM6RZikS65RzJ6ZwhYi6HITj/RBZds1eM0nehOLlTy1Ncj4xvzL/cyhX
	 04RV5rzuGfBkscfmG6Z5wc5E3CH3/dZKFUb7UNQ1YKi+o9s/7ctoAUV8W7TfgUIF3sWNW
	 ejOecYXPcmCXbBFT1/jE9k1cz7FAUag3N9bdpxSI8VklZOmhetsh2onKQYVyP61JT92Hj
	 ac0rgI//OzfC7Y3WmLphc2zOvmu5x5P+tVkH4AFd0WXe5LouWM8FJ6xwBbblyjQu52w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3j18tDd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0176606A31F;
	Tue, 15 Dec 2026 10:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3j18tDd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 908E01F01564;
	Tue, 15 Dec 2026 10:45:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331517;
	bh=Irc24tuZdeG5U59twjCxsLysav0utzROQUTpaN6wh7s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G3j18tDdXzGyh3R0LCUVIpeoHW4RoCqWdipEjq+xBApnn88hJEfYFsA7YvOtmCsrF
	 Skjbb3b5bBeqs5YyoTNfGzZb6RqXld8+xx0UuWiwLUJhGXPr3AIRYOpCo+2h98r9Gt
	 MAYO1lvNnhL/Xiwv2vjJyK09H2SqQHixLDv1x3r/gJCwEdbQujrYK9JW2+t0A2FzGa
	 V3e+wv/90bmaP0hHUwSPPGZAgWw7Hkq/rmchoaWYiGU7UZCd+HuxJ1srJnivBpp5qV
	 YNSv1oJlDMPuquf7Eq8VokcBBlDopXKzXskgQ9fhAKqJBF9wTB/H0riS2pgAv1pNme
	 8QQPRh8hYc3tA==
From: Christian Brauner <brauner@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	Jan Kara <jack@suse.cz>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Amir Goldstein <amir73il@gmail.com>,
	Jeff Layton <jlayton@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	linux-nfs@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH 0/6] fs: free up FMODE_* bits
Date: Tue, 15 Dec 2026 11:45:08 +0100
Message-ID: <20261215-unqualifiziert-willen-aufprallen-73eabe8318d4@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215080803.GA27604@lst.de>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org> <20261215080803.GA27604@lst.de>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1836; i=brauner@kernel.org; h=from:subject:message-id; bh=cpeuXwiKR1T8wL2L+AsOrJDOUlZMEKU62IA2h70p+oU=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIRo1qRRGrCPmAHXGRa9Jq7JqvYeVim2Y0VGLC hA+6VY4NquJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayEaNQAKCRCOsFbVPuyx LYOeD/9oq/ymNKmw4yp5vw21nq2nHlwf0NH/W64bIXO1p98EhIV8sgNXFhnz0AHaBGS1z6dLRvy Vq74oLJM/LJtN9BpJk8AdOE0CUk5SMN064q9bEAbt7+WDS44x/zVX3nMgkvDJq27BWIVocmimfK E1YqeUaKZrM7MXaJLKeSu1x18xNExYZoyblQ+q0qIPQB/LJqXLCJyJvYVO6nFs36fe297Z020Jb zxydjklG7KGwXm64L0Auj9qxjr6XdBH2+TfwCKQjtYfvJQhGgD3zShyHkVP+LbAeA8UPjZBN9ju 0YtEhSKHDyUMcpEgDMqeI2CYnWiWYPq1NLsVbPIUbtcOTRZr+rchbSrq+Qra0oyhGGEo09LCf7j G8El0faeEn3MjM3ElIP0y9LE6GuGKC4ghC7Ub5JwMmQA7qlxelWO33pF/0Kq6bbRrKhSls6z9fV yg493lNA+ubXavZlJoADfAbKDRTvaHZPNpWs2DP4sjNQ//KnzBQTn7kjtLFz1A5X+fhzq6ERih6 +HDa5NT1L9Y6SvhASjDybvaGhG4G+Y1VwY/HVVoCKfT/9iEnkBJIPe5Ctj/KFcoconHdl3pgPky 0o2p5RcK75v+8cC8RgcK5C9ZAT2e39eJAOW5kuxfttkqEfEZusZHrs1qVQVHzZQL4SGwnnA/ftS D4+M1bE3ib
 acClA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Tue, Dec 15, 2026 at 09:08:03AM +0100, Christoph Hellwig wrote:
> Theres some other relatively low hanging fruit.
>
>  - FMODE_LSEEK should be able to go away now that the no_llseek
>    madness is gone

You suggested that already in 2022 and we pointed out in [1] that ->open() can
clear FMODE_LSEEK even though ->llseek is set. That hasn't changed:

* nonseekable_open() and stream_open() users that still have ->llseek:
  - 19 file_operations, mostly noop_llseek or generic_file_llseek
  - DEFINE_SIMPLE_ATTRIBUTE() with 72 users and the spufs variant
* fuse and xillybus call nonseekable_open() only for some opens
* proc_reg_open() clears FMODE_LSEEK for entries without ->proc_lseek
  and proc_reg_llseek() relies on that

The first group just needs the ->llseek lines removed. fuse, xillybus,
and procfs would need a second file_operations without ->llseek. So
it's doable but it's more than just removing the flag.

>  - FMODE_32BITHASH / FMODE_64BITHASH are a weird side-band to
>    pretend nfsd is a compat process for ext4 and now the nfs
>    client.  If nfs is switched to only look at them in readdir
>    and store the plain offset in seek only like ext4 it could
>    simply be passed in the readdir context.  If not we could
>    either shoehorn this into task_struct similar to the actual
>    compat tasks, or look into also passing flags into lseek,
>    which would be a bit ugly.

ext4 doesn't just store the offset in ->llseek() though.
ext4_dir_llseek() validates the offset against the width and nfsd
seeks before it calls iterate_dir().

So for the readdir context to work ext4_dir_llseek() would have to
accept offsets up to the 64 bit EOF unconditionally and
nfs_llseek_dir() would have to leave the cookie vs index decision to
nfs_readdir().

IOW, not cheap wins.
