Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797521426;
	b=HNHTT4C6Pdd+2xl/rA6bHSFn4XNc2IhKwxg35xK9Ign26VkzWPW3vGHYY/Wq4CxT3Qj6
	 BjbTSfI2YIkKFLZyKuGZ+0rj0zRant2mnwaWz9uGheU+3NNy1B/CPPuVC6678qaQ2bOqv
	 7auOAFqMxzpserv+tu9dfZ/qodK1v2It1wB6IusHH2kql82tEB8xT7WrDbnRmFc+Uj31A
	 RzrrALEa/oBMwC7elRL4jxtQ1D7FYZs+P1OXmY3Vp5P+bJ0xlbUHOMVFlnqOJCZh+iyh0
	 1OzVjH1ogTRPIPCh2NAO3lPg7QuBvHzwcdtP20UWEn154V3Mu/PUMR44Fuuh89PUHIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521426;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=VBjNJXjwpj8POEsLcP2Br9Klza+PpxIHoiVV+3e6DQE=;
	b=mArrEw8oVUmFI3gzyQqhT6o/EwEnNo8+1/nF1sirMGhvW/wSyyvuT8l1Lgxb1sLlGJOz
	 N3+sFE9kOzr4qb6Q/IQUOQbxJr21Gic/3uYO9pj0sLt+0Gn4bNLu4pswhDuSlCQbbWQrl
	 MDbNgAcOXNA9MV8KCJqBIkConK81VqV3lGw48Q74I3YBWF7gEJzBfKGqI9eRh074uyPHy
	 3Ij3AGecLZLtemmSffB8J4jD5X78LlASmxQtrMcpfNKsmVbvxXarSTOx931c3ynKIDmVR
	 Lz3a28ls7yycbXEP1j7w0/2Fzr2F1ayPOQx22ZHCdQ+er1wuKO2EII7qfFdVJelH7gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AHaXBAod;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jRYr15j9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C00606A31D
	for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 15:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69C00606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AHaXBAod;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jRYr15j9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797521425;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=VBjNJXjwpj8POEsLcP2Br9Klza+PpxIHoiVV+3e6DQE=;
	b=AHaXBAodEeJID6yMTnuC/IA99kIkF6sLKxlCkQeUe4pfnllWi/qLK/iElc6nl3QzAt3fVL
	g5rU9JACc+nYrYjTiJjpPyv5zXZuN1uohtiKUZwkOtPXJVu1E/q1pV9Momh/j8PfdSFLDR
	a4n37LnOs/70tIdK1jlf+LzcMWOA4Fo=
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com
 [74.125.224.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-523-COQ_qfgUMSKZRG8BAMvE3Q-1; Thu, 17 Dec 2026 15:30:22 +0000
X-MC-Unique: COQ_qfgUMSKZRG8BAMvE3Q-1
X-Mimecast-MFC-AGG-ID: COQ_qfgUMSKZRG8BAMvE3Q_1797521422
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-67c58f18a42so36747d50.3
        for <linux-nfs@vger.kernel.org>; Thu, 17 Dec 2026 07:30:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797521422; cv=none;
        d=google.com; s=arc-20260327;
        b=Wy6q/qs/47UdLha2JCnEHQLljAkXxosAOlk+McVhvdg7fbr8MPrVKorMDpQwEnDROe
         lnTYwlmasmjgKUBLAWsE2VAxJacAJsEstXUurh8T2uY5X4upLeo4gmqcEgr0rr4H6KiK
         /6TdJ9Dfqx7Q2pKqkk97P73BTb1vea8qWKxVBCJyFtC43rXi2H7FynVDwLg5w3ApyAhc
         3YbShXebo+7v0gN+cfv9co9T013D3OKZTs9OSIqhvWncvCg0Cy8+pm/OKjNinBpkno+P
         /kW3fTHCYvumUw1hixtboMHiOhtV5gizNfKqzdmI1enrLb5bDOcr6h6FaoTKNegk3vFI
         PAsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VBjNJXjwpj8POEsLcP2Br9Klza+PpxIHoiVV+3e6DQE=;
        fh=mc6jP/deCNDHcOgWAy++Up8A1HV8Ep4u93QgBgVkcEE=;
        b=NhR2lw+NaiIsa+MU1VRsXC7P1XF9yaVctYUVg5j0ffaGrYB3FrCwjjmSYLleIrHTvB
         vXUszMXVgtZ4P7W+/KHahCQBbX5ykyd87lDWwgjVx8IH/tbZkTm/7ZnbIUlgeeMTVofZ
         cm+m/5TNlVhycb6lVAorYpIalUPwqMx0slc6/nvEvQR4jIPe/jbH6m8U0MJM76XQNKF7
         9WkPWYbgApsYKWd1RrMk0JJr8SfGNlhIHG6f705lZtcPZ9Mi4kYYrn4sOi1qJMPxgWL4
         nXObURYXu1DWaK/kUpayscKlqOejpTPlUHzV5w9EInIsm1+WphrOt/RI736cPuz/O8aN
         dzzg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797521422; x=1798126222; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VBjNJXjwpj8POEsLcP2Br9Klza+PpxIHoiVV+3e6DQE=;
        b=jRYr15j93Jro9pvUf4A0mR1IJCtj/xvaEMNhQ5fncCkTAc+nmQPOZFhNLlwSBnHE6y
         ZLNcqS/O6oi2P5WyiLUextXTf3PqOLLOWAqLQNEy/H4nW8mIxkjZPXM9Z0C1EvFRuA5q
         TuKmciSfC3/f/LIfn/weFa+j02txol0l6QEHXlvSbxCROeSoshflJtnj0c66I2MBNe+O
         beW8BgNHyaybUV9Ekwp8PpyyauxxqMLClZGuWc2i2WLXszQ/cQUR9g9xGTVBYZSfzr6A
         knGK4/RXqOfaYeGvxU+EPuQENK0xDc6yTSd4II9qMuOzOU5JYA4rpPsEpzt394xtmJTw
         uAhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521422; x=1798126222;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VBjNJXjwpj8POEsLcP2Br9Klza+PpxIHoiVV+3e6DQE=;
        b=iLhJv8t7E5utyElFXmgz3ZpMl16r/qYKXo7Hmx/rn+Gesv4LDAeYiiZQM/NUsq2KHu
         U35wNODaQu08YeF22ipcoVwjmz2dpB3Y17GyQiPkW/asWZ3MrDoBAOOR+X83A4GtBLL+
         TyK4ETTC+0uNmSjndZcdAFLmf2vIvHYtGGDG/j3dstOHjC4kTz6XJRc3FZFgmTztEODN
         PsOCVboEFqQkssu/kRqe5ObUM+6ySJWnNK0GEtzvRoA1Z8gmfymiaNo/euuq+SPFxHYT
         ODz4oVZPQUak34sLmUgS8eFqaUdN4xZG+sj4Du6rMnjQJnc4FDx66TCPPZpPKwTAlu6/
         TELA==
X-Gm-Message-State: AB4q+uGEeEgfImW7YY/pz9zlRgW5y/PiBeupEbCJlkr84ExR9z1eaCZT
	ntr82PATSCoXKQ3ElSxHHv9O1+M2S89jYmNy8HYWCoWDthq0cnFOo1tHra5KV4fCrdxyCq2tMLB
	C4YWMueuWqLTzqYZAj17/MZ4ygII4omOxPwzOdYwcul+S7yLiFnB3E8E/5IuXTabaaVO3G0z0SF
	eNN68Sa5UKWZbCjEHzfpLGESbNsJnsHXCMrCIH
X-Gm-Gg: AZFdTZdDLI9/2Ojx+0HPKWDkCopeSanm2MJUK/7/vBWGWV4MIhfsG9PvRRKqiskz1xw
	Ei6NA15YRv9mjg6WQX867E8vf90QSmi30/glHhaEtiZDEItuCcmnvBHv3d0J89+Mtd1URMUWO0y
	hLBYHFbBvUkT35n659dU4m6amF6MGhvFe8PrgPBYgUj1DuL5bHBUvqBfQwWSEUHcBnWXTjGThha
	SYNWVdifG29hqo/7KxuEaIL+v2DpcrP6B3bu3JwH2rNHqZg+nPqWAdh7Y7VzCO/0giSObN/yqM4
	BiXr6HKi79fh8yL7
X-Received: by 2002:a05:690e:14c1:b0:67c:15e3:3eaa with SMTP id 956f58d0204a3-680bd5bf530mr697201d50.53.1797521421870;
        Thu, 17 Dec 2026 07:30:21 -0800 (PST)
X-Received: by 2002:a05:690e:14c1:b0:67c:15e3:3eaa with SMTP id
 956f58d0204a3-680bd5bf530mr697179d50.53.1797521421319; Thu, 17 Dec 2026
 07:30:21 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217113517.24892-1-zakinko@snowrabbit.org> <20261217113517.24892-2-zakinko@snowrabbit.org>
In-Reply-To: <20261217113517.24892-2-zakinko@snowrabbit.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Thu, 17 Dec 2026 16:30:10 +0100
X-Gm-Features: Aa3M54pNdd78wJSTzjWLkUsqqB5Ow4YfSbuGqG3VfdvqAAki5jXThv6PV2VCl5E
Message-ID: <CAHc6FU7mdXxkzCHKmP_PEMCRpXjSE7EZy4VHQhxPv4mpZO1HMw@mail.gmail.com>
Subject: Re: [PATCH 1/3] nfsd: leave the umask to the VFS in NFSv4 creates
To: Showta Ishizaki <zakinko@snowrabbit.org>
Cc: linux-nfs@vger.kernel.org, cel@kernel.org, jlayton@kernel.org, 
	neil@brown.name, okorniev@redhat.com, Dai.Ngo@oracle.com, tom@talpey.com, 
	brauner@kernel.org, bfields@fieldses.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 17 Dec 2026 at 12:44, Showta Ishizaki <zakinko@snowrabbit.org> wrote:
> Since commit 5aa8fd9cea2e ("fs: add a new SB_I_NOUMASK flag"), an NFSv4
> mount sets SB_I_NOUMASK instead of SB_POSIXACL, which tells the VFS to
> leave the umask to the filesystem. nfsd only looks at IS_POSIXACL(), so
> when an NFSv4.2 mount is re-exported it strips the umask before
> forwarding the create, and a default ACL on the directory underneath can
> no longer override it.
>
> nfsd does not need to strip it at all: vfs_create(), vfs_mkdir(),
> vfs_mknod() and dentry_create() go through vfs_prepare_mode(), which
> calls mode_strip_umask() with the same current_umask(), and
> nfsd_create_setattr() drops ATTR_MODE afterwards. This also lets
> S_ISGID be stripped before S_IXGRP goes, the order vfs_prepare_mode()
> wants. On tmpfs without POSIX ACLs, a caller outside the directory's
> group creating 02775 under umask 010 used to get 2765 and now gets 0765.
>
> With tmpfs exported, mounted over NFSv4.2, re-exported and mounted
> again, and "setfacl -d -m u::rwx,g::rwx,o::rwx" on the directory, umask
> 077 creates files as 0600 and directories as 0700, where 0666 and 0777
> are expected. It passes on 84d2b696236c, the parent of 5aa8fd9cea2e, and
> fails on 5aa8fd9cea2e. With this patch it passes on nfsd-testing
> 959f772d0364, and pynfs gives the same results as without it.
>
> Fixes: 5aa8fd9cea2e ("fs: add a new SB_I_NOUMASK flag")

Can you please also move mode_strip_umask() back into fs/namei.c and
make it static again?

> Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
> ---
>  fs/nfsd/nfs4proc.c | 3 ---
>  fs/nfsd/vfs.c      | 3 ---
>  2 files changed, 6 deletions(-)
>
> diff --git a/fs/nfsd/nfs4proc.c b/fs/nfsd/nfs4proc.c
> index 4b433794e6dcb..e396245b8fcce 100644
> --- a/fs/nfsd/nfs4proc.c
> +++ b/fs/nfsd/nfs4proc.c
> @@ -377,9 +377,6 @@ nfsd4_create_file(struct svc_rqst *rqstp, struct svc_fh *fhp,
>                         dput(child);
>         }
>
> -       if (!IS_POSIXACL(d_inode(parent.dentry)))
> -               iap->ia_mode &= ~current_umask();
> -
>         /*
>          * For the EXCLUSIVE modes we do our own uniqueness tests
>          * so don't want O_EXCL.
> diff --git a/fs/nfsd/vfs.c b/fs/nfsd/vfs.c
> index 37e0eda8becb1..929f3c0ec4a09 100644
> --- a/fs/nfsd/vfs.c
> +++ b/fs/nfsd/vfs.c
> @@ -2007,9 +2007,6 @@ nfsd_create_locked(struct svc_rqst *rqstp, struct svc_fh *fhp,
>                 iap->ia_mode = 0;
>         iap->ia_mode = (iap->ia_mode & S_IALLUGO) | type;
>
> -       if (!IS_POSIXACL(dirp))
> -               iap->ia_mode &= ~current_umask();
> -
>         err = 0;
>         switch (type) {
>         case S_IFREG:
> --
> 2.54.0 (Apple Git-157)

Thanks,
Andreas
